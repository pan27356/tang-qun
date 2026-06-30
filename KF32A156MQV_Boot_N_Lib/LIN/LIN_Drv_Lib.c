
/*****************************************************************************************************************************
*
* 文件名称：LIN_Drv_Lib.c
* 文件描述：LIN实现库函数
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ： 自带
* 注意事项：无
*

	id  0x00 0x01 0x02 0x03 0x04 0x05 0x06 0x07 0x08 0x09 0x0a 0x0b 0x0c 0x0d 0x0e 0x0f
	pid 0x80 0xc1 0x42 0x03 0xc4 0x85 0x06 0x47 0x08 0x49 0xca 0x8b 0x4c 0x0d 0x8e 0xcf

	id  0x10 0x11 0x12 0x13 0x14 0x15 0x16 0x17 0x18 0x19 0x1a 0x1b 0x1c 0x1d 0x1e 0x1f
	pid 0x50 0x11 0x92 0xd3 0x14 0x55 0xd6 0x97 0xd8 0x99 0x1a 0x5b 0x9c 0xdd 0x5e 0x1f

	id  0x20 0x21 0x22 0x23 0x24 0x25 0x26 0x27 0x28 0x29 0x2a 0x2b 0x2c 0x2d 0x2e 0x2f
	pid 0x20 0x61 0xe2 0xa3 0x64 0x25 0xa6 0xe7 0xa8 0xe9 0x6a 0x2b 0xec 0xad 0x2e 0x6f

	id  0x30 0x31 0x32 0x33 0x34 0x35 0x36 0x37 0x38 0x39 0x3a 0x3b 0x3c 0x3d 0x3e 0x3f
	pid 0xf0 0xb1 0x32 0x73 0xb4 0xf5 0x76 0x37 0x78 0x39 0xba 0xfb 0x3c 0x7d 0xfe 0xbf

*****************************************************************************************************************************/

#include "include.h"

#define BIT(Data, Bit)	((Data >> Bit) & 0x01)


/*******************************************************************************
*函数名      	：Lin_Drv_Lib_Cal_Pid
*函数功能  	：计算Pid
*函数参数    	：Id - id值
*函数返回值	：Pid
*说明		：无
*******************************************************************************/
INT8U Lin_Drv_Lib_Cal_Pid(INT8U Id)
{
	// P1 P0 ID5 ID4 ID3 ID2 ID1 ID0
	// P1 =!(ID1^ID3^ID4^ID5)
	// P0 = (ID0^ID1^ID2^ID4)

	INT8U Pid = 0;
	INT8U P1 = !(BIT(Id, 1) ^BIT(Id, 3) ^BIT(Id, 4) ^BIT(Id, 5));
	INT8U P0 =   BIT(Id, 0) ^BIT(Id, 1) ^BIT(Id, 2) ^BIT(Id, 4);

    Pid  = (Id & 0x3F);
	Pid |= (P1<<7) | (P0<<6);

	return Pid;
}

/*******************************************************************************
*函数名      	：Lin_Drv_Lib_Check_Pid
*函数功能  	：校验Pid
*函数参数    	：Pid - Pid值
*函数返回值	：true-校验成功   false-校验失败
*说明		：无
*******************************************************************************/
BOOL Lin_Drv_Lib_Check_Pid(INT8U Pid)
{
	// P1 P0 ID5 ID4 ID3 ID2 ID1 ID0
	// P1 =!(ID1^ID3^ID4^ID5)
	// P0 = (ID0^ID1^ID2^ID4)

    INT8U P0, P1;

	P1 = !(BIT(Pid, 1) ^BIT(Pid, 3) ^BIT(Pid, 4) ^BIT(Pid, 5));
    P0 =   BIT(Pid, 0) ^BIT(Pid, 1) ^BIT(Pid, 2) ^BIT(Pid, 4);

	if ((P1 == BIT(Pid, 7)) && (P0 == BIT(Pid, 6)))
	{
		return TRUE;
	}

	return FALSE;
}

/*******************************************************************************
* 函数名称 : Lin_Drv_Lib_Cal_CheckSum_Classic
* 功能描述 : LIN计算校验和
* 输入参数 : Data 要计算的数据
*            Len  数据的长度
* 输出参数 : 无
* 返回值   : true-校验成功   false-校验失败
******************************************************************************/

/*******************************************************************************
*函数名      	：Lin_Drv_Lib_Cal_CheckSum_Classic
*函数功能  	：计算经典校验和
*函数参数    	：Data - 要校验的数据
*函数参数    	：Len - 要校验的数据长度
*函数返回值	：校验和
*说明		：无
*******************************************************************************/
INT8U Lin_Drv_Lib_Cal_CheckSum_Classic(INT8U* Data, INT8U Len)
{
  	INT8U  i;
  	INT16U CheckSum = 0;

	for(i=0; i<Len; i++)
	{
		CheckSum += Data[i];

		if (CheckSum >= 0x100)
		{
			CheckSum &= 0x00FF;
			CheckSum += 1;
		}
	}

	CheckSum ^= 0xFF;		// 取反

	return (INT8U)CheckSum;
}


/*******************************************************************************
*函数名      	：Lin_Drv_Lib_Cal_CheckSum_Enhance
*函数功能  	：计算增强校验和
*函数参数    	：Pid - Pid值
*函数参数    	：Data - 要校验的数据
*函数参数    	：Len - 要校验的数据长度
*函数返回值	：校验和
*说明		：无
*******************************************************************************/
INT8U Lin_Drv_Lib_Cal_CheckSum_Enhance(INT8U Pid, INT8U* Data, INT8U Len)
{
	INT8U  i;
	INT16U CheckSum = Pid;

	for(i=0; i<Len; i++)
	{
		CheckSum += Data[i];

		if (CheckSum >= 0x100)
		{
			CheckSum &= 0x00FF;
			CheckSum += 1;
		}
	}

	CheckSum ^= 0xFF;		// 取反

	return (INT8U)CheckSum;
}
