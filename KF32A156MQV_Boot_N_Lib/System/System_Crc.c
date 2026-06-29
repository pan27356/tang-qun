
#include "include.h"


// PEC(CRC8)的多项式为 C(x) = x8+ x2 + x1 + 1 = 0x107 , 权值为 0x07
#define  CRC8_WEIGHT		0x07

/*******************************************************************************
* 函数名称: System_Crc_Calculate_crc8
* 函数介绍: 计算CRC8
* 输入参数: Data - 数据
*           Len  - 数据长度
* 返 回 值: CRC8
* 注意事项: 无
*******************************************************************************/
INT8U System_Crc_Calculate_crc8(INT8U* pData, INT16U Len, INT8U Init_Val)
{
	INT8U  Index;
	INT8U  CRC8 = Init_Val;

	while(Len--)
	{
		for(Index=0x80; Index>0; Index>>=1)
		{
			if(CRC8 & 0x80)
			{
				CRC8 = (CRC8 << 1) ^ CRC8_WEIGHT;
			}
			else
			{
				CRC8 <<= 1;
			}

			if(*pData & Index)
			{
				CRC8 = CRC8 ^ CRC8_WEIGHT;
			}
		}
		pData++;
	}

	return CRC8;
}



