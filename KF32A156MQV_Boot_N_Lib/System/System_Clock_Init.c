
/*****************************************************************************************************************************
*
* 文件名称：System_Clock_Init.c
* 文件描述：系统时钟初始化
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器     ：自带
* 注意事项：将系统主时钟频率设置为96Mhz。
* 		         将高频时钟频率设置为PLL/2，48MHz。
* 		         将低频时钟频率设置为INTLF/1，32KHz。
*
*****************************************************************************************************************************/

#include "include.h"

// HSI启动超时值最少200us
#define HSI_STARTUP_TIMEOUT    	((INT16U)0x0070)
// HSE快速启动超时值最少200us
#define HSE_FASTSTARTUP_TIMEOUT	((INT16U)0x0070)
// HSE启动超时值最少4000uS
#define HSE_STARTUP_TIMEOUT    	((INT16U)0x0A39)

INT32U StartUpCounter;

INT32U SystemCoreClock 	  = 0;	// 系统内核时钟频率
INT32U SystemHiFreqClock  = 0;	// 系统高频时钟频率
INT32U SystemLowFreqClock = 0;	// 系统低频时钟频率

void __attribute__((section(".indata"),optimize("-O0"))) NOP_Delay_100us(const uint32_t Delay100us, const uint32_t SCLKValue)
{
    volatile uint16_t i             = 0u;
    volatile uint32_t tmpDelay100us = Delay100us;

    if (SCLKValue == 0u)
    {
        return;
    }
    else
    {
        /* Empty */
    }
    while (tmpDelay100us != 0u) /*5 ~ 8 clk*/
    {
        tmpDelay100us -= 1u;
        i = SCLKValue;  /*5 clk*/
        while (i != 0u) /*9 ~ 12 clk*/
        {
            i -= 1u;
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
            asm("nop");
        }
    }
}


/*******************************************************************************
*
*函数名            ：System_Clock_INTHF_PPL_Init
*函数功能       ：系统时钟初始化。配置系统时钟源为内部高速时钟16MHz，PLL倍频和分频系数。
*函数参数       ：无
*函数返回值  ：无
*说明	        ：系统时钟为PLL时钟，96MHz。高频时钟为PLL/2=48MHz。低频时钟为INTLF/1=32KHz。
*
*******************************************************************************/
void System_Clock_INTHF_PPL_Init(void)
{
 	// 使能内部高速时钟。
	OSC_INTHF_Software_Enable(TRUE);

	// 使能内部低速时钟。
	OSC_INTLF_Software_Enable(TRUE);

	// FLASH 访问控制
	FLASH_CFG = 0xC7;

	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
	SFR_SET_BIT_ASM(PM_CTL0, PM_CTL0_BKPREGCLR_POS);
	SFR_SET_BIT_ASM(PM_CTL0, PM_CTL0_BKPWR_POS);
	SFR_SET_BIT_ASM(PM_CAL0, 30);

	// 主时钟(SCLK)分频选择 1分频
	OSC_SCK_Division_Config(SCLK_DIVISION_1);

	// 选择内部高频作为系统时钟(SCLK)
	OSC_SCK_Source_Config(SCLK_SOURCE_INTHF);

	// 等待超时
	StartUpCounter = HSI_STARTUP_TIMEOUT;
	while (--StartUpCounter);

	// 等待内部高频时钟准备就绪
	while (OSC_Get_INTHF_INT_Flag() != SET);

	// PLL输入时钟源选择，选择INTHF作为PLL输入时钟
	OSC_PLL_Input_Source_Config(PLL_INPUT_INTHF);

	// 配置PLL倍频数=PLLmultiple_M/(PLLmultiple_N*PLLmultiple_NO)
	// PLL输出频率= 配置PLL倍频数*输入时钟 = 6 * 16 = 96Mhz
	OSC_PLL_Multiple_Value_Select(48,	// PLLmultiple_M 0X04-0X3FFF范围(M要大于等于4, 并且满足200MHZ<（M*输入参考频率/N）<400MHZ)
								   2,	// PLLmultiple_N 0X01-0XF范围,并且满足1MHZ<（输入参考频率/N）<50MHZ
								   4);	// PLLmultiple_NO 取值，1/2/4/8选其中1个。

	// 配置PLL启动延迟控制。
	OSC_PLL_Start_Delay_Config(PLL_START_DELAY_8192);

	// 使能PLL
	OSC_PLL_Software_Enable(TRUE);
	// 复位PLL
	OSC_PLL_RST();
	// 等待PLL锁定
	while (OSC_Get_PLL_INT_Flag() != SET);

	/*
	FLASH 访问控制
	FLASH_CFG = 0xC2; 系统内核时钟频率 <= 48
	FLASH_CFG = 0xC4; 系统内核时钟频率 <= 96
	FLASH_CFG = 0xC5; 系统内核时钟频率 <= 120
	*/
	FLASH_CFG = 0xC4;

	// 系统时钟2分频
	OSC_SCK_Division_Config(SCLK_DIVISION_2);

	// 系统时钟源为PLL
	OSC_SCK_Source_Config(SCLK_SOURCE_PLL);

	NOP_Delay_100us(2U, 96 / 2U);
	// 系统时钟1分频
	OSC_SCK_Division_Config(SCLK_DIVISION_1);
	NOP_Delay_100us(2U, 96);

	// 使能高频时钟，且设置高频时钟为PPL/2
	OSC_HFCK_Division_Config(HFCK_DIVISION_2);
	OSC_HFCK_Source_Config(HFCK_SOURCE_PLL);
	OSC_HFCK_Enable(TRUE);

	// 使能低频时钟，且设置低频时钟为内部LSI/1
	OSC_LFCK_Division_Config(LFCK_DIVISION_1);
	OSC_LFCK_Source_Config(LFCK_INPUT_INTLF);
	OSC_LFCK_Enable(TRUE);
}

/*******************************************************************************
*
*函数名            ：System_Clock_EXTHF_PPL_Init
*函数功能       ：系统时钟初始化。配置系统时钟源为外部高速时钟8MHz，PLL倍频和分频系数。
*函数参数       ：无
*函数返回值  ：无
*说明	        ：系统时钟为PLL时钟，96MHz。高频时钟为PLL/2=48MHz。低频时钟为INTLF/1=32KHz。
*
*******************************************************************************/
void System_Clock_EXTHF_PPL_Init(void)
{
 	// 使能内部高速时钟。
	OSC_INTHF_Software_Enable(TRUE);

	// 使能内部低速时钟。
	OSC_INTLF_Software_Enable(TRUE);

	// FLASH 访问控制
	FLASH_CFG = 0xC7;

	// 主时钟(SCLK)分频选择 1分频
	OSC_SCK_Division_Config(SCLK_DIVISION_1);

	// 选择内部高频作为系统时钟(SCLK)
	OSC_SCK_Source_Config(SCLK_SOURCE_INTHF);

	// 等待超时
	StartUpCounter = HSI_STARTUP_TIMEOUT;
	while (--StartUpCounter);

	// 等待内部高频时钟准备就绪
	while (OSC_Get_INTHF_INT_Flag() != SET);


	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);		// 1 = 备份区可读写
	SFR_SET_BIT_ASM(PM_CTL0, PM_CTL0_BKPREGCLR_POS);	// 1 = 备份区寄存器模块退出复位
	SFR_SET_BIT_ASM(PM_CTL0, PM_CTL0_BKPWR_POS);		// 1 = 允许CPU 对备份区内寄存器进行读写操作
	SFR_CLR_BIT_ASM(PM_CAL1, PM_CAL1_HSE_SEL_POS);		//

	// If an external clock frequency is more than 20M, should be set the HSFSEN bit
	//  in OSC_HFOSCCAL1 register
	SFR_SET_BIT_ASM(OSC_HFOSCCAL1, OSC_HFOSCCAL1_HLSW_POS);

	// External oscillator default working  in fast startup mode
	GPIO_Write_Mode_Bits(GPIOH_SFR, GPIO_PIN_MASK_11, GPIO_MODE_OUT);
	GPIO_Set_Output_Data_Bits(GPIOH_SFR, GPIO_PIN_MASK_11, Bit_RESET);
	StartUpCounter = HSE_FASTSTARTUP_TIMEOUT;
	while (--StartUpCounter);
	GPIO_Write_Mode_Bits(GPIOH_SFR, GPIO_PIN_MASK_2,  GPIO_MODE_AN);
	GPIO_Write_Mode_Bits(GPIOH_SFR, GPIO_PIN_MASK_11, GPIO_MODE_AN);
	// Must be wait till EXTHF is ready and if Time out is reached exit
	OSC_EXTHF_Software_Enable(TRUE);
	OSC_EXTHF_Start_Delay_Config(EXT_START_DELAY_256);
	StartUpCounter = HSE_STARTUP_TIMEOUT;
	while (StartUpCounter--);
	while(OSC_Get_EXTHF_INT_Flag() != SET);

	// 选择外部高频作为系统时钟(SCLK)
	OSC_SCK_Source_Config(SCLK_SOURCE_EXTHF);
	// PLL输入时钟源选择，选择EXTHF作为PLL输入时钟
	OSC_PLL_Input_Source_Config(PLL_INPUT_EXTHF);


	// 配置PLL倍频数=PLLmultiple_M/(PLLmultiple_N*PLLmultiple_NO)
	// PLL输出频率= 配置PLL倍频数*输入时钟 = 12 * 8 = 96Mhz
	OSC_PLL_Multiple_Value_Select(48,	// PLLmultiple_M 0X04-0X3FFF范围(M要大于等于4, 并且满足200MHZ<（M*输入参考频率/N）<400MHZ)
								   2,	// PLLmultiple_N 0X01-0XF范围,并且满足1MHZ<（输入参考频率/N）<50MHZ
								   2);	// PLLmultiple_NO 取值，1/2/4/8选其中1个。
	
	/*
	配置PLL启动延迟控制。	
	PLL_START_DELAY_4096  HSE <= 8MHz
	PLL_START_DELAY_8192  HSE <= 16MHz
	PLL_START_DELAY_16384
	*/
	OSC_PLL_Start_Delay_Config(PLL_START_DELAY_8192);

	// 使能PLL
	OSC_PLL_Software_Enable(TRUE);
	// 复位PLL
	OSC_PLL_RST();
	// 等待PLL锁定
	while (OSC_Get_PLL_INT_Flag() != SET);

	/*
	FLASH 访问控制
	FLASH_CFG = 0xC2; 系统内核时钟频率 <= 48
	FLASH_CFG = 0xC4; 系统内核时钟频率 <= 96
	FLASH_CFG = 0xC5; 系统内核时钟频率 <= 120
	*/
	FLASH_CFG = 0xC4;

	// 系统时钟2分频
	OSC_SCK_Division_Config(SCLK_DIVISION_2);

	// 系统时钟源为PLL
	OSC_SCK_Source_Config(SCLK_SOURCE_PLL);

	NOP_Delay_100us(2U, 96 / 2U);
	// 系统时钟1分频
	OSC_SCK_Division_Config(SCLK_DIVISION_1);
	NOP_Delay_100us(2U, 96);

	// 使能高频时钟，且设置高频时钟为PPL/2
	OSC_HFCK_Division_Config(HFCK_DIVISION_2);
	OSC_HFCK_Source_Config(HFCK_SOURCE_PLL);
	OSC_HFCK_Enable(TRUE);

	// 使能低频时钟，且设置低频时钟为内部LSI/1
	OSC_LFCK_Division_Config(LFCK_DIVISION_1);
	OSC_LFCK_Source_Config(LFCK_INPUT_INTLF);
	OSC_LFCK_Enable(TRUE);
}


/*******************************************************************************
*
*函数名            ：System_Clock_Init
*函数功能       ：系统时钟初始化。
*函数参数       ：无
*函数返回值  ：无
*说明	        ：系统时钟为PLL时钟，96MHz。高频时钟为PLL/2=48MHz。低频时钟为INTLF/1=32KHz。
*
*******************************************************************************/
void System_Clock_Init(void)
{
//	System_Clock_INTHF_PPL_Init();
	System_Clock_EXTHF_PPL_Init();

	// 保存时钟频率
	SystemCoreClock    = 96000000;
	SystemHiFreqClock  = 48000000;
	SystemLowFreqClock = 32000;
}


