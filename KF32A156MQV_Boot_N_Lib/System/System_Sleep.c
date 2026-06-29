
/*****************************************************************************************************************************
*
* 文件名称：System_Sleep.c
* 文件描述：系统休眠
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器     ：自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"


/*
	系统使用如下唤醒引脚：
	Wake2  PC0	IGN  下降沿
	Wake4  PG12	LIN  下降沿
	Wake5  PG13	KEY  上升沿
*/

#define WAKEUP1_EN			0		// PC6
#define WAKEUP2_EN			1		// PC0
#define WAKEUP3_EN			0		// PD4
#define WAKEUP4_EN			1		// PG12
#define WAKEUP5_EN			1		// PG13


static volatile INT32U UnSleep_Flag;	// 系统休眠标志  当UnSleep_Flag为0时，系统进入休眠

/*******************************************************************************
*函数名      	：System_Sleep_PMC_Error_Init
*函数功能  	：PMC中断错误初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_PMC_Error_Init(void)
{
	// 外部中断(EINT)配置信息结构体
	EINT_InitTypeDef EINT_31To20;
	BKP_Write_And_Read_Enable(TRUE);
	INT_External_Struct_Init(&EINT_31To20);
	//********外部中断(EINT)配置信息结构体
	EINT_31To20.m_Mask = TRUE; 	//对应外部中断使能
	EINT_31To20.m_Rise = TRUE; 	//上升沿触发
	EINT_31To20.m_Line = INT_EXTERNAL_INTERRUPT_21; // 外部中断线选择
	EINT_31To20.m_Fall = FALSE;    //下降沿触发
	INT_External_Configuration (&EINT_31To20);

	INT_External_Clear_Flag(INT_EXTERNAL_INTERRUPT_21);

	PM_CTL2  |= (1 << 19);  					// PMC错误中断使能
	INT_Clear_Interrupt_Flag(INT_EINT31TO20);  	// 清中断标志
	INT_Interrupt_Enable(INT_EINT31TO20,TRUE); 	// 使能外部中断

	// 设置中断优先级
	INT_Priority_Group_Config(INT_PRIORITY_GROUP_3VS1);
	INT_Interrupt_Priority_Config(INT_EINT31TO20, 1, 0);
}

/*******************************************************************************
*函数名      	：System_Sleep_WakeUp_Port_Init
*函数功能  	：系统唤醒引脚初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_WakeUp_Port_Init(void)
{
	PCLK_CTL0_Peripheral_Clock_Enable(PCLK_CTL0_GPIOCCLKEN, TRUE);	// GPIOC 时钟使能
	PCLK_CTL0_Peripheral_Clock_Enable(PCLK_CTL0_GPIODCLKEN, TRUE);	// GPIOD 时钟使能
	PCLK_CTL0_Peripheral_Clock_Enable(PCLK_CTL0_GPIOGCLKEN, TRUE);	// GPIOG 时钟使能

	// 配置 Pxy作为输入模式
	GPIO_InitTypeDef GPIO_InitStructure;
	GPIO_Struct_Init(&GPIO_InitStructure);
	GPIO_InitStructure.m_Mode = GPIO_MODE_IN;                      //初始化 GPIO方向为输入
	GPIO_InitStructure.m_PullUp = GPIO_NOPULL;                     //初始化 GPIO是否上拉
	GPIO_InitStructure.m_PullDown = GPIO_NOPULL;


#if WAKEUP1_EN
	// 初始化PC6
	GPIO_InitStructure.m_Pin = GPIO_PIN_MASK_6;
	GPIO_Configuration(GPIOC_SFR, &GPIO_InitStructure);
#endif

#if WAKEUP2_EN
	// 初始化PC0
	GPIO_InitStructure.m_Pin = GPIO_PIN_MASK_0;
	GPIO_Configuration(GPIOC_SFR, &GPIO_InitStructure);
#endif

#if WAKEUP3_EN
	// 初始化PD4
	GPIO_InitStructure.m_Pin = GPIO_PIN_MASK_4;
	GPIO_Configuration(GPIOD_SFR, &GPIO_InitStructure);
#endif

#if WAKEUP4_EN
	// 初始化PG12
	GPIO_InitStructure.m_Pin = GPIO_PIN_MASK_12;
	GPIO_Configuration(GPIOG_SFR, &GPIO_InitStructure);
#endif

#if WAKEUP5_EN
	// 初始化PG13
	GPIO_InitStructure.m_Pin = GPIO_PIN_MASK_13;
	GPIO_Configuration(GPIOG_SFR, &GPIO_InitStructure);
#endif

}

/*******************************************************************************
*函数名      	：System_Sleep_Entry_ShutDown
*函数功能  	：系统进入判断模式
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_Entry_ShutDown(void)
{
	// 备份域读写使能
	BKP_Write_And_Read_Enable(TRUE);

	// IO口状态锁存
	PM_IO_Latch_Enable(TRUE);

	// 配置低功耗模式下 DEBUG 调试使能。
//	PM_LP_DEBUG_Enable(TRUE);

#if WAKEUP1_EN
	// 休眠前清除标志位，中间如果检测到Wakup有上升沿会导致再次置位标志位，然后导致直接进入普通Sleep模式
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP1);
	// 使能WakeUp1引脚
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP1, TRUE);
	// 上升沿触发
	PM_External_Wakeup_Edge_Config(PM_PIN_WKP1, PM_TRIGGER_FALL_EDGE);
#endif

#if WAKEUP2_EN
	// 休眠前清除标志位，中间如果检测到Wakup有上升沿会导致再次置位标志位，然后导致直接进入普通Sleep模式
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP2);
	// 使能WakeUp2引脚
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP2, TRUE);
	// 上升沿触发
	PM_External_Wakeup_Edge_Config(PM_PIN_WKP2, PM_TRIGGER_FALL_EDGE);
#endif

#if WAKEUP3_EN
	// 休眠前清除标志位，中间如果检测到Wakup有上升沿会导致再次置位标志位，然后导致直接进入普通Sleep模式
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP3);
	// 使能WakeUp3引脚
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP3, TRUE);
	// 上升沿触发
	PM_External_Wakeup_Edge_Config(PM_PIN_WKP3, PM_TRIGGER_FALL_EDGE);
#endif

#if WAKEUP4_EN
	// 休眠前清除标志位，中间如果检测到Wakup有上升沿会导致再次置位标志位，然后导致直接进入普通Sleep模式
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP4);
	// 使能WakeUp4引脚
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP4, TRUE);
	// 上升沿触发
	PM_External_Wakeup_Edge_Config(PM_PIN_WKP4, PM_TRIGGER_FALL_EDGE);
#endif

#if WAKEUP5_EN
	// 休眠前清除标志位，中间如果检测到Wakup有上升沿会导致再次置位标志位，然后导致直接进入普通Sleep模式
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP5);
	// 使能WakeUp5引脚
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP5, TRUE);
	// 上升沿触发，但该脚需要配置为模拟通道
	PM_External_Wakeup_Edge_Config(PM_PIN_WKP5, PM_TRIGGER_RISE_EDGE);
#endif

	// 设置低功耗模式
//	PM_Low_Power_Mode_Config(PM_LOW_POWER_MODE_SHUTDOWN);

	// 设置低功耗模式
    PM_Low_Power_Mode_Config(PM_LOW_POWER_MODE_STANDBY);
    PM_CAL2 |= (1 << 7);
    PM_CTL0 |= (1 << 11);

	System_WatchDog_Disable();

	// 如果产生了pmc错误将会从这里运行，否则复位运行
	BKP_Write_And_Read_Enable(TRUE);

	asm("NOP" );
	asm("SLEEP");	// 休眠之前，先执行以下空指令
	asm("NOP" );
	asm("NOP" );
	asm("NOP" );


	PM_IO_Latch_Enable(FALSE);
}

/*******************************************************************************
*函数名      	：PMC错误中断
*函数功能  	：系统休眠初始化
*函数参数    	：无
*函数返回值	：无
*说明		：在执行asm("SLEEP");之前如果wakeup被置位则会进入此中断，恢复后程序从asm("SLEEP")
*说明		: 语句后面继续执行  中断号为21
*******************************************************************************/
void __attribute__((interrupt)) _EINT31TO20_exception (void)
{
	BKP_Write_And_Read_Enable(TRUE);					// 使能备份域
	PM_STAC  |= ((INT32U)1 << 26);						// PMC错误中断清零
	INT_External_Clear_Flag(INT_EXTERNAL_INTERRUPT_21);	// 清二级外部中断
	INT_Clear_Interrupt_Flag(INT_EINT31TO20);			// 清一级中断
	PM_STAC  &=~((INT32U)1 << 26); 						// PMC错误中断不清零

	// 清除所有唤醒标志位
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP1);
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP2);
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP3);
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP4);
	PM_Clear_External_Wakeup_Pin_Flag(PM_WAKEUP_EXTERNAL_PIN_WKP5);

	// 设置普通低功耗模式
	PM_Low_Power_Mode_Config(0);

	// 关闭所有WakeUp引脚
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP1, FALSE);
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP2, FALSE);
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP3, FALSE);
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP4, FALSE);
	PM_External_Wakeup_Pin_Enable(PM_PIN_WKP5, FALSE);
}


/*******************************************************************************
*函数名      	：System_Sleep_Init
*函数功能  	：系统休眠初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_Init(void)
{
	System_Sleep_PMC_Error_Init();
	System_Sleep_WakeUp_Port_Init();
}


/*******************************************************************************
*函数名      	：System_Sleep_Set_Event
*函数功能  	：设置休眠事件
*函数参数    	：Event - 当前能休眠的事件
*函数返回值	：无
*说明		：当所有事件都能休眠时，系统进入休眠模式
*******************************************************************************/
void System_Sleep_Set_Event(SYSTEM_SLEEP_EVENT Event)
{
	UnSleep_Flag &=~ ((INT32U)1 << Event);
}

/*******************************************************************************
*函数名      	：System_Sleep_Clear_Event
*函数功能  	：清除休眠事件
*函数参数    	：Event - 当前不能休眠的事件
*函数返回值	：无
*说明		：当有事件不能休眠时，系统退出休眠模式
*******************************************************************************/
void System_Sleep_Clear_Event(SYSTEM_SLEEP_EVENT Event)
{
	UnSleep_Flag |= (INT32U)1 << Event;
}


/*******************************************************************************
*函数名      	：System_Sleep_Prepare
*函数功能  	：进入休眠前的处理
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_Prepare(void)
{
//	System_Bkp_Save();

//	Led_Off();
	LIN_App_Entry_Sleep();
}


/*******************************************************************************
*函数名      	：System_Sleep_Exit
*函数功能  	：退出休眠时的处理
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_Exit(void)
{
//	System_Bkp_Recovery();
	System_Init();
}


/*******************************************************************************
*函数名      	：System_Sleep_Real
*函数功能  	：进入休眠
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_Real(void)
{
	System_Sleep_Entry_ShutDown();
}


/*******************************************************************************
*函数名      	：System_Sleep_Periodic_100mS
*函数功能  	：休眠入口
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Sleep_Periodic_100mS(void)
{
	if (!UnSleep_Flag)
	{
		System_Sleep_Prepare();
		System_Sleep_Real();
		System_Sleep_Exit();
	}
}





