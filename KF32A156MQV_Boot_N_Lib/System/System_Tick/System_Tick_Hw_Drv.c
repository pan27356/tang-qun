
/*****************************************************************************************************************************
*
* 文件名称：System_Tick_Hw_Drv.c
* 文件描述：系统滴答定时器(硬件层驱动)
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器    ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"

// 设置系统滴答定时器的周期，单位：uS，通常不须要修改
#define System_Tick_uS	(1 * 1000)


/*******************************************************************************
*函数名      	：System_Tick_Hw_Drv_Init
*函数功能  	：初始化systick
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Tick_Hw_Drv_Init(void)
{
	FP32 Temp = SystemCoreClock;
	Temp /= 1000000;
	Temp *= System_Tick_uS;

	if(Temp > 0xFFFFFF)
	{
		Check_Failed();
	}

	SYSTICK_Cmd(FALSE);
	SYSTICK_Clock_Config(SYSTICK_SYS_CLOCK_DIV_1);
	SYSTICK_Cmd(TRUE);

	SYSTICK_SFR->CV     = 0;
	SYSTICK_SFR->RELOAD = Temp;
	SYSTICK_SFR->CTL    = ST_CTL_STEN | ST_CTL_TICKINTEN;
}

/*******************************************************************************
*函数名      	：_SysTick_exception
*函数功能  	：系统滴答定中断
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void __attribute__((interrupt)) _SysTick_exception (void)
{
	if (System_Tick_Abs.Drv_Irq_Handler)
	{
		System_Tick_Abs.Drv_Irq_Handler();
	}
}






