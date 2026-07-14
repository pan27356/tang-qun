

/*****************************************************************************************************************************
*
* 文件名称：System_WatchDog.c
* 文件描述：看门狗处理
* 开发环境：KungFu8 IDE  V2.6.17.2
* 编译器  ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"

#define FEED_THE_DOG                    ((uint32_t)0x55AA55AA)


/*******************************************************************************
*
*函数名            ：System_WatchDog_Init
*函数功能       ：系统看门狗初始化
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_WatchDog_Init(void)
{
	// 备份域读写使能
//	BKP_Write_And_Read_Enable(TRUE);
	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);

	// 设置IWDT模块软件退出复位
	PM_Independent_Watchdog_Reset_Config(PERIPHERAL_OUTRST_STATUS);

	// 设置内部低频振荡器软件使能, 内部低频振荡器作为看门狗时钟源。
	PM_Internal_Low_Frequency_Enable(TRUE);

	// 32KHz/64=500Hz=2mS
	IWDT_Prescaler_Config(IWDT_PRESCALER_64);

	// 2mS * 500 = 1S
	IWDT_Overflow_Config (500);
	
//	BKP_Write_And_Read_Enable(FALSE);
	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
}

/*******************************************************************************
*
*函数名            ：System_WatchDog_Enable
*函数功能       ：系统看门狗初使能
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_WatchDog_Enable(void)
{
	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
	IWDT_Enable(TRUE);	// 使能看门狗
	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
}

/*******************************************************************************
*
*函数名            ：System_WatchDog_Disable
*函数功能       ：系统看门狗初关闭
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_WatchDog_Disable(void)
{
	BKP_Write_And_Read_Enable(TRUE);
	IWDT_Enable(FALSE);	// 关闭看门狗
	BKP_Write_And_Read_Enable(FALSE);
}

/*******************************************************************************
*
*函数名            ：System_WatchDog_Free
*函数功能       ：喂狗，清零看门狗计时器
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_WatchDog_Free(void)
{
//	BKP_Write_And_Read_Enable(TRUE); //使能BKP
//	IWDT_Feed_The_Dog();		// 清零看门狗计时器

	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
	IWDT_FD = FEED_THE_DOG;
	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
}


/*******************************************************************************
*
*函数名            ：System_WatchDog_StartUp
*函数功能       ：在系统启动时，快速启动看门狗
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_WatchDog_StartUp(void)
{
	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
	SFR_SET_BIT_ASM(PM_CTL0, PM_CTL0_BKPREGCLR_POS);
	SFR_SET_BIT_ASM(PM_CTL0, PM_CTL0_BKPWR_POS);
//	BKP_Write_And_Read_Enable(TRUE);
	// 设置IWDT模块软件退出复位
	PM_Independent_Watchdog_Reset_Config(PERIPHERAL_OUTRST_STATUS);

	// 设置内部低频振荡器软件使能, 内部低频振荡器作为看门狗时钟源。
	PM_Internal_Low_Frequency_Enable(TRUE);

	// 32KHz/64=500Hz=2mS
//	IWDT_Prescaler_Config(IWDT_PRESCALER_64);
	IWDT_CTL = 0x80005DC1;

	// 2mS * 500 = 1S
	IWDT_Overflow_Config (500);

	IWDT_Enable(TRUE);	// 使能看门狗

//	IWDT_Feed_The_Dog();		// 清零看门狗计时器
	IWDT_FD = ((uint32_t)0x55AA55AA);

//	BKP_Write_And_Read_Enable(FALSE);
	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);
	SFR_CLR_BIT_ASM(PM_CTL0, PM_CTL0_BKPREGCLR_POS);
	SFR_CLR_BIT_ASM(PM_CTL0, PM_CTL0_BKPWR_POS);
}



