
/*****************************************************************************************************************************
*
* 文件名称：System_Sleep_Safety.c
* 文件描述：安全低功耗休眠
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器     ：自带
* 注意事项：在调试时防止系统休眠设置错误，再也烧录不了程序
*
*****************************************************************************************************************************/

#include "include.h"


/*******************************************************************************
*函数名      	：System_Sleep_Safety
*函数功能  	：安全低功耗休眠
*函数参数    	：无
*函数返回值	：无
*说明		：在调试时防止系统休眠设置错误，再也烧录不了程序
*说明		：开发板上的按键是PD15
*******************************************************************************/
void System_Sleep_Safety(void)
{
	#define SAFETY_CLK		PCLK_CTL0_GPIODCLKEN
	#define SAFETY_PORT		GPIOD_SFR
	#define SAFETY_PIN		GPIO_PIN_MASK_15

	INT32U Delay_Count;

	PCLK_CTL0_Peripheral_Clock_Enable(SAFETY_CLK, TRUE);	// GPIOD 时钟使能

	// 配置 Pxy作为输入模式
	GPIO_InitTypeDef GPIO_InitStructure;
	GPIO_Struct_Init(&GPIO_InitStructure);

	GPIO_InitStructure.m_Pin = SAFETY_PIN;
	GPIO_InitStructure.m_Mode = GPIO_MODE_IN;  		// 初始化 GPIO方向为输入
	GPIO_InitStructure.m_PullUp = GPIO_PULLUP;   	// 初始化 GPIO上拉
	GPIO_InitStructure.m_PullDown = GPIO_NOPULL;	// 初始化 GPIO不下拉

	GPIO_Configuration(SAFETY_PORT, &GPIO_InitStructure);	// 初始化 GPIO

	// 如果上电时，检测到此IO口为低电平时，在此处一直等待而不会进入低功耗休眠，
	// 防止MCU假死，烧录不了程序
	if (!GPIO_Read_Input_Data_Bit (SAFETY_PORT, SAFETY_PIN))
	{
		Delay_Count = 960000*8;		// 系统时钟96MHz时，大约1.5秒延时

		while(Delay_Count)
		{
			Delay_Count--;
		}
	}
}








