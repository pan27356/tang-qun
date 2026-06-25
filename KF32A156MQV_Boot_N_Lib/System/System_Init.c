
#include "include.h"


/*******************************************************************************
*函数名      	：System_Init_User_A02_Property
*函数功能  	：打开A02特性
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Init_User_A02_Property(void)
{
	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
	SFR_SET_BIT_ASM(PM_CAL0, PM_CTL0_VDDPORON_POS);
	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
}

/*******************************************************************************
*函数名      	：System_Init_PB3_PullUp_Disable
*函数功能  	：关闭PB3上拉功能
*函数参数    	：无
*函数返回值	：无
*说明		：PB3为ISP模式下的使能脚，上电后默认开启内部上拉，可以手动关闭。
*******************************************************************************/
void System_Init_PB3_PullUp_Disable(void)
{
	GPIO_Pull_Up_Enable (GPIOB_SFR, GPIO_PIN_MASK_3, FALSE);
}



/*******************************************************************************
*函数名      	：System_Init
*函数功能  	：系统初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Init(void)
{
	// 使用A02特性
	System_Init_User_A02_Property();

	// 系统看门狗初始化
	System_WatchDog_Init();
	System_WatchDog_Enable();
	
	// 备份域读写使能
	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);

	// 设置IO口状态锁存关闭
	PM_IO_Latch_Enable(FALSE);

	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);

	// 全局可屏蔽中断关闭
	INT_All_Enable(FALSE);

	// 备份域初始化
	System_Bkp_PowerUp();

	// 选择运行Boot或App。
	// 如果选择运行APP时，此函数执行后将不再返回。
	// 如果选择运行Boot时，此函数执行后返回，并执行后面的代码。
	KF32A156MQT_Boot_App_Select_Init();

	// 重映射中断向量表
    #if 0
		if (Run_Mode == APP_MODE)
		{
			Boot_App_SetVectorTable(ApplicationAddress);
		}
		else
		{
			Boot_App_SetVectorTable(BootLoderAddress);
		}
    #else
	    Boot_App_SetVectorTable(BootLoderAddress);
    #endif

	// 系统时钟96M,外设高频时钟48M,外设低频时钟32KHz。
	System_Clock_Init();

	// 打印调试信息初始化。
#if DEBUG_PRINT_ENABLE
	//DebugPrint_Drv_Init();
#endif
	// 初始化PB3,取消其上拉
//	System_Init_PB3_PullUp_Disable();

	// 系统安全休眠初始化，在调试时防止系统休眠设置错误，再也烧录不了程序
	// 开发完成时应该屏蔽此函数
//	System_Sleep_Safety();

	// 系统休眠初始化
	System_Sleep_Init();

	// 系统运行初始化，在到达设置的时间前不会休眠
	System_Running_Init();

	// 初始化System Tick Timer
	System_Tick_Drv_Init();
	// 初始化LIN
	LIN_App_Init();

	// 备份域初始化
//	System_Bkp_PowerUp();

	// 中断自动堆栈使用单字对齐
	INT_Stack_Align_Config(INT_STACK_SINGLE_ALIGN);

	// 配置中断优先级分组类型
	INT_Priority_Group_Config(INT_PRIORITY_GROUP_TYPE);

	// 全局可屏蔽中断使能,该中断使能控制不包含复位/NMI/硬件错误中断
	INT_All_Enable (TRUE);

}





