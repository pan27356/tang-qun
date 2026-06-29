
/*****************************************************************************************************************************
*
* 文件名称：LIN_Hw_Drv.c
* 文件描述：LIN功能(硬件层驱动)
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"

/*
LIN端口定义：
	RX --- PF12 --- AF3   USART0
	TX --- PF10 --- AF3   USART0
	EN  -- PF8  --- GPIO   (LIN收发器使能)
*/

#define  THIS_LIN_UART		USART0_SFR
#define  THIS_LIN_UART_INT	INT_USART0

#define  LIN_SLP_PORT		GPIOF_SFR
#define  LIN_SLP_PIN		GPIO_PIN_MASK_8

#define  LIN_TX_PIN			GPIO_PIN_MASK_10
#define  LIN_RX_PIN			GPIO_PIN_MASK_12

#define  THIS_LIN_UART_SEND_BUF_LEN		10

static BOOL   LIN_Hw_Drv_Send_Busy_Flg;		// 串口发送忙标志
static INT8U  LIN_Hw_Drv_Send_Pos;			// 串口发送数据位置
static INT8U  LIN_Hw_Drv_Send_Len;			// 串口发送数据长度
static INT8U  LIN_Hw_Drv_Send_Buf			// 串口发送数据缓存
			  [THIS_LIN_UART_SEND_BUF_LEN];


/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Is_Factory_Recovery_Mode
*函数功能  	：上电时检测Rx引脚的电平，如果为低电平强制进入工厂恢复模式(Boot模式)
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
BOOL LIN_Hw_Drv_Is_Factory_Recovery_Mode(void)
{
	PCLK_CTL0_Peripheral_Clock_Enable(PCLK_CTL0_GPIOFCLKEN, TRUE);	// GPIOF时钟开启

	/* 配置 Pxy作为输出模式参数 */
	GPIO_InitTypeDef GPIO_InitStructure;
	GPIO_Struct_Init(&GPIO_InitStructure);

	GPIO_InitStructure.m_PullUp   = GPIO_NOPULL;        	// 初始化 GPIO是否上拉
	GPIO_InitStructure.m_PullDown = GPIO_NOPULL;        	// 初始化 GPIO是否下拉
	GPIO_InitStructure.m_Speed    = GPIO_LOW_SPEED;   		// 初始化 GPIO输出速度
	GPIO_InitStructure.m_Mode     = GPIO_MODE_OUT;     		// 初始化 GPIO方向为输出

	GPIO_InitStructure.m_Pin = LIN_SLP_PIN;
	GPIO_Configuration(LIN_SLP_PORT, &GPIO_InitStructure);

	GPIO_InitStructure.m_Mode = GPIO_MODE_IN;           	// 初始化 GPIO方向为输入
	GPIO_InitStructure.m_Pin  = LIN_RX_PIN;				// Rx PF12
	GPIO_Configuration(GPIOF_SFR, &GPIO_InitStructure);

	// LIN收发器使能 设置为高电平
	GPIO_Set_Output_Data_Bits(LIN_SLP_PORT, LIN_SLP_PIN, Bit_SET);

	// 延时10mS
	System_Check_Tout_Start(2);
	while(!System_Check_Tout_Is_Tout());

	// 检测Rx引脚是否为高电平
	if (GPIO_Read_Input_Data_Bit(GPIOF_SFR, LIN_RX_PIN) == Bit_SET)
	{
		return FALSE;
	}

	// 延时10mS
	System_Check_Tout_Start(10);
	while(!System_Check_Tout_Is_Tout());

	// 再次检测Rx引脚是否为高电平
	if (GPIO_Read_Input_Data_Bit(GPIOF_SFR, LIN_RX_PIN) == Bit_SET)
	{
		return FALSE;
	}
	else
	{
		return TRUE;
	}
}


/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Port_Init
*函数功能  	：初始化LIN相关GPIO
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Hw_Drv_Port_Init(void)
{
	PCLK_CTL0_Peripheral_Clock_Enable(PCLK_CTL0_GPIOFCLKEN, TRUE);	// GPIOF时钟开启

	GPIO_Write_Mode_Bits(GPIOF_SFR, LIN_TX_PIN, GPIO_MODE_RMP);	// 重映射IO口功能模式
	GPIO_Pin_RMP_Config (GPIOF_SFR, GPIO_Pin_Num_10, GPIO_RMP_AF3);	// PF10 -> USART0 TX

	GPIO_Write_Mode_Bits(GPIOF_SFR, LIN_RX_PIN, GPIO_MODE_RMP);	// 重映射IO口功能模式
	GPIO_Pin_RMP_Config (GPIOF_SFR, GPIO_Pin_Num_12, GPIO_RMP_AF3);	// PF12 -> USART0 RX

	GPIO_Pull_Up_Enable(GPIOF_SFR, LIN_RX_PIN, TRUE);				// RX内部上拉，空闲为高

	/* 配置 Pxy作为输出模式参数 */
	GPIO_InitTypeDef GPIO_InitStructure;
	GPIO_Struct_Init(&GPIO_InitStructure);
	GPIO_InitStructure.m_Pin = LIN_SLP_PIN;
	GPIO_InitStructure.m_Speed = GPIO_LOW_SPEED;          	//初始化 GPIO输出速度
	GPIO_InitStructure.m_Mode  = GPIO_MODE_OUT;           	//初始化 GPIO方向为输出
	GPIO_InitStructure.m_PullUp = GPIO_NOPULL;            	//初始化 GPIO是否上拉
	GPIO_InitStructure.m_PullDown = GPIO_NOPULL;          	//初始化 GPIO是否下拉
	GPIO_Configuration(LIN_SLP_PORT, &GPIO_InitStructure);
}

/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Uart_Reg_Init
*函数功能  	：初始化LIN相关寄存器
*函数参数    	：BaudRate - 波特率设置值  单位：Hz
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Hw_Drv_Uart_Reg_Init(INT32U BaudRate)
{
	// 系统时钟作为 USART波特率发生器时钟, 系统时钟为48MHz

	INT16U Brgm  = 0;	// USART波特率整数部分z，取值为0~65535
	INT8U  Brgf1 = 0; 	// USART波特率小数分子部分x，取值为0~0xF
	INT8U  Brgf2 = 0;	// USART波特率小数分母部分y，取值为0~0xF

	USART_InitTypeDef Config;
	USART_Struct_Init(&Config);

	System_Usart_Calculate_Brgr_Val(BaudRate, SystemCoreClock, &Brgm, &Brgf1, &Brgf2);

	Config.m_Mode          = USART_MODE_FULLDUPLEXASY;		// 全双工
	Config.m_TransferDir   = USART_DIRECTION_FULL_DUPLEX;	// 传输方向
	Config.m_WordLength    = USART_WORDLENGTH_8B;      		// 8位数据
	Config.m_StopBits      = USART_STOPBITS_1;      		// 1位停止位
	Config.m_ReceiveOrder  = USART_TRANSMIT_LSB; 			// 低位在前
	Config.m_TransmitOrder = USART_TRANSMIT_LSB; 			// 低位在前
	Config.m_BaudRateBRCKS       = USART_CLK_SCLK;	// 系统时钟作为 USART波特率发生器时钟
	Config.m_BaudRateInteger     = Brgm;   			// USART波特率整数部分z，取值为0~65535
	Config.m_BaudRateNumerator   = Brgf1;			// USART波特率小数分子部分x，取值为0~0xF
	Config.m_BaudRateDenominator = Brgf2; 			// USART波特率小数分母部分y，取值为0~0xF

	USART_Reset(THIS_LIN_UART);                    		// USARTx复位
	USART_Configuration(THIS_LIN_UART, &Config);		// USARTx配置

	USART_Clear_Receive_Overflow_INT_Flag (THIS_LIN_UART);	// 清过载中断标志
	USART_Clear_Blank_INT_Flag (THIS_LIN_UART);				// 清Break中断标志
	USART_Clear_Transmit_ERROR_INT_Flag (THIS_LIN_UART);	// 清发送错误中断标志
	USART_Clear_Receive_ERROR_INT_Flag (THIS_LIN_UART);		// 清接收错误中断标志

	USART_Blank_INT_Enable(THIS_LIN_UART, TRUE);	// Break中断使能
	USART_RDR_INT_Enable(THIS_LIN_UART, TRUE);		// 接收中断使能

	// 抢占优先级4,子优先级0  最低优先级为15
	INT_Interrupt_Priority_Config(THIS_LIN_UART_INT, LIN_IRQ_PRIORITY);
	// 清中断标志
	INT_Clear_Interrupt_Flag(THIS_LIN_UART_INT);
	// 外设中断使能
	INT_Interrupt_Enable(THIS_LIN_UART_INT, TRUE);


	USART_RESHD_Enable (THIS_LIN_UART, TRUE);			// 使用USART时，在USARTEN位使能之前将该位置1
	USART_Cmd(THIS_LIN_UART, TRUE);                 	// USARTx使能
}


/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Transceiver_Normal_Mode
*函数功能  	：LIN收发器处于正常模式
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Hw_Drv_Transceiver_Normal_Mode(void)
{
	GPIO_Set_Output_Data_Bits(LIN_SLP_PORT, LIN_SLP_PIN, Bit_SET);	// 设置为高电平
}

/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Transceiver_LowPow_Mode
*函数功能  	：LIN收发器处于低功耗模式
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Hw_Drv_Transceiver_LowPow_Mode(void)
{
	GPIO_Set_Output_Data_Bits(LIN_SLP_PORT, LIN_SLP_PIN, Bit_RESET);// 设置为低电平
}


/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Init
*函数功能  	：LIN初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Hw_Drv_Init(void)
{
	LIN_Hw_Drv_Port_Init();
	LIN_Hw_Drv_Uart_Reg_Init(19200);
	LIN_Hw_Drv_Transceiver_Normal_Mode();

	LIN_Hw_Drv_Send_Len = 0;			// 串口发送数据长度
	LIN_Hw_Drv_Send_Busy_Flg = FALSE;	// 串口发送忙标志
}

/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Is_Sending
*函数功能  	：LIN当前是否正在发送数据
*函数参数    	：无
*函数返回值	：TRUE -  当前正在发送数据
*函数返回值	：FALSE - 当前牌空闲状态，可以发送数据
*说明		：无
*******************************************************************************/
BOOL LIN_Hw_Drv_Is_Sending(void)
{
	return LIN_Hw_Drv_Send_Busy_Flg;
}


/*******************************************************************************
*函数名      	：LIN_Hw_Drv_Send
*函数功能  	：LIN发送数据
*函数参数    	：Buf - 将要发送的数据
*函数参数    	：Len - 将要发送的数据长度
*函数返回值	：TRUE -  发送数据成功
*函数返回值	：FALSE - 发送数据失败
*说明		：无
*******************************************************************************/
BOOL LIN_Hw_Drv_Send(INT8U* Buf, INT8U Len)
{
	INT8U i;

	if (LIN_Hw_Drv_Send_Busy_Flg)
	{
		return FALSE;
	}

	if (!Len)
	{
		return FALSE;
	}

	LIN_Hw_Drv_Send_Pos = 0;
	LIN_Hw_Drv_Send_Len = Len;

	for(i=0; i<Len; i++)
	{
		LIN_Hw_Drv_Send_Buf[i] = Buf[i];
	}

	LIN_Hw_Drv_Send_Busy_Flg = TRUE;

	USART_TFE_INT_Enable (THIS_LIN_UART, TRUE);		// 发送中断使能

	return TRUE;
}


/*******************************************************************************
*函数名      	：_USART0_exception
*函数功能  	：LIN 中断服务函数
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void __attribute__((interrupt)) _USART0_exception (void)
{
	INT8U Recv_Temp;

	// 过载接收中断
	if(USART_Get_Receive_Overflow_Flag(THIS_LIN_UART))
	{
		USART_Clear_Receive_Overflow_INT_Flag(THIS_LIN_UART);
		LIN_Hw_Abs.Drv_Rx_Overflow_Err_Irq_Handler();
	}

	// 帧错误中断
	if(USART_Get_Frame_ERROR_Flag(THIS_LIN_UART))
	{
		USART_Clear_Frame_ERROR_INT_Flag(THIS_LIN_UART);
		LIN_Hw_Abs.Drv_Rx_Frame_Err_Irq_Handler();
	}

	// Break接收中断
	if(USART_Get_Blank_Flag(THIS_LIN_UART))
	{
		USART_Clear_Blank_INT_Flag (THIS_LIN_UART);
		// Break接收中断，必须清除RDRIF标志
		Recv_Temp = THIS_LIN_UART->RBUFR;				// 读寄存器值，清除接收中断标志
		LIN_Hw_Abs.Drv_Rx_Irq_Handler(TRUE, Recv_Temp);
	}

	// 正常接收中断
	if(THIS_LIN_UART->STR & USART_STR_RDRIF)
	{
		Recv_Temp = THIS_LIN_UART->RBUFR;				// 读寄存器值，清除接收中断标志
		LIN_Hw_Abs.Drv_Rx_Irq_Handler(FALSE, Recv_Temp);
	}

	// 正常发送中断
	if((THIS_LIN_UART->IER & USART_IER_TFEIE) && 	// 发送缓冲区空中断打开
	   (THIS_LIN_UART->STR & USART_STR_TFEIF))		// 发送缓冲区空中断标志
	{
		if(LIN_Hw_Drv_Send_Pos < LIN_Hw_Drv_Send_Len)
		{
			// 发送数据
			THIS_LIN_UART->TBUFR = LIN_Hw_Drv_Send_Buf[LIN_Hw_Drv_Send_Pos++];
		}
		else
		{
			LIN_Hw_Drv_Send_Busy_Flg = FALSE;				// 串口发送忙标志
			USART_TFE_INT_Enable (THIS_LIN_UART, FALSE);	// 发送中断关闭
		}
	}
}
