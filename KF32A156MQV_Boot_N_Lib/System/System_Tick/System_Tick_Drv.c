
/*****************************************************************************************************************************
*
* 文件名称：System_Tick_Drv.c
* 文件描述：系统滴答
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"


static INT32U System_Tick_1mS_Cnt; 		// 1mS中断计数器，在中断中增加，在main函数中减少
static INT32U System_Tick_Period_Cnt;	// 周期计数器


/*******************************************************************************
*
*函数名            ：System_Tick_Drv_Init
*函数功能       ：系统时钟滴答初始化
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_Tick_Drv_Init(void)
{
	System_Tick_1mS_Cnt = 0;
	System_Tick_Period_Cnt = 0;

	System_Tick_Abs.Hw_Init();
}

/*******************************************************************************
*
*函数名            ：System_Tick_Drv_Irq_Handler
*函数功能       ：系统时钟滴答中断处理
*函数参数       ：无
*函数返回值  ：无
*说明	        ：无
*
*******************************************************************************/
void System_Tick_Drv_Irq_Handler(void)
{
	if (System_Tick_1mS_Cnt < INT32U_MAX)
	{
		System_Tick_1mS_Cnt++;
	}
}

/*******************************************************************************
*
*函数名            ：System_Tick_Drv_Handler
*函数功能       ：系统时钟滴答处理
*函数参数       ：无
*函数返回值  ：无
*说明	        ：Main函数的while中调用
*
*******************************************************************************/
void System_Tick_Drv_Handler(void)
{
	if (!System_Tick_1mS_Cnt)
	{
		return;
	}

	System_Tick_1mS_Cnt--;
	System_Tick_Period_Cnt++;

	Main_Periodic_1mS();

	if(System_Tick_Period_Cnt % 10 == 0)
	{
		Main_Periodic_10mS();
	}
	if(System_Tick_Period_Cnt % 100 == 0)
	{
		Main_Periodic_100mS();
	}
	if(System_Tick_Period_Cnt % 500 == 0)
	{
		Main_Periodic_500mS();
	}
	if(System_Tick_Period_Cnt % 1000 == 0)
	{
		Main_Periodic_1000mS();

		System_Tick_Period_Cnt = 0;
	}
}
