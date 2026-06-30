
/*****************************************************************************************************************************
*
* 文件名称：System_Usart_Calculate_Brgr.c
* 文件描述：计算给定时钟频率和波特率时的USART的波特率设置寄存器的值
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"

/*******************************************************************************
*
*函数名          ：System_Usart_Calculate_Brgr_Val
*函数功能      ：计算USART的波特率设置
*函数参数      ：BaudRate - 要设置的波特率
*函数参数      ：PeripheraClockFreq - 外设时钟频率
*函数返回值  ：Brgm  - 波特率整数部分
*函数返回值  ：Brgf1 - 波特率小数分子部分
*函数返回值  ：Brgf2 - 波特率小数分母部分
*说明	     ：无
*
*******************************************************************************/
void System_Usart_Calculate_Brgr_Val(INT32U BaudRate, INT32U PeripheraClockFreq, INT16U* Brgm, INT8U* Brgf1, INT8U* Brgf2)
{
    // 波特率 = Fck/(16*BRGM*(1+BRGF1/BRGF2))
	// (16*BRGM*(1+BRGF1/BRGF2)) = Fck/BaudRate
	// BRGM*(1+BRGF1/BRGF2) = Fck/BaudRate/16
	// BRGM 为波特率整数部分，BRGF1 和BRGF2 组成波特率分数部分
	FP32   Temp;
	FP32   Err_Dec;			// 当前分母值计算出的小数误差
	FP32   Err_Dec_Min;		// 计算的小数误差的最小值
	INT8U  Downstairs;		// 小数误差的最小值对就的分母值
	INT8U  i;

	INT32U TempBrgm  = 0;	// USART波特率整数部分"BRGM"，取值为0~65535
	INT8U  TempBrgf1 = 0; 	// USART波特率小数分子部分"BRGF1"，取值为0~0xF
	INT8U  TempBrgf2 = 0;	// USART波特率小数分母部分"BRGF2"，取值为0~0xF

	Temp  = PeripheraClockFreq;
	Temp /= BaudRate;
	Temp /= 16;

	TempBrgm = 1;
	if(Temp/TempBrgm < 1)
	{
		Check_Failed();
	}

	while(1)
	{
		if(Temp/TempBrgm < 2)
		{
			if (Temp/(TempBrgm+1) < 1)
			{
				break;
			}
		}
		TempBrgm++;
	}

	if(TempBrgm > 65535)
	{
		Check_Failed();
	}

	Temp /= TempBrgm;
	Temp -= 1;			// 小数部分

	if ((Temp < 0) || (Temp > 1))
	{
		Check_Failed();
	}

	if(Temp)
	{
		if (Temp >= 0.001)	// 1/15 > 1/1000
		{
			// 计算小数误差最小值时的分母值
			for(i=2; i<16; i++)
			{
				if (i==2)
				{
					Err_Dec_Min  = Temp*i;
					Err_Dec_Min -= (INT32U)Err_Dec_Min;

					if (Err_Dec_Min > 0.5)
					{
						Err_Dec_Min  = 1 - Err_Dec_Min;
					}

					Downstairs  = i;
				}
				else
				{
					Err_Dec = Temp*i;
					Err_Dec -= (INT32U)Err_Dec;
					if (Err_Dec > 0.5)
					{
						Err_Dec  = 1 - Err_Dec;
					}

					if (Err_Dec_Min > Err_Dec)
					{
						Err_Dec_Min = Err_Dec;
						Downstairs = i;
					}
				}
			}
		}
		else
		{
			Downstairs = 0;
		}

		// 根据分母值设置分子值
		if (Downstairs)
		{
			TempBrgf1 = Temp*Downstairs + (0.5/Downstairs);
		}

		// 设置分母的值
		if (TempBrgf1)
		{
			TempBrgf2 = Downstairs;
		}
		else
		{
			TempBrgf2 = 1;
		}
	}

	if ((TempBrgf1 > 15) || (TempBrgf2 > 15))
	{
		Check_Failed();
	}

	*Brgm  = TempBrgm;
	*Brgf1 = TempBrgf1;
	*Brgf2 = TempBrgf2;
}



