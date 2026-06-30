
/*****************************************************************************************************************************
*
* 文件名称：System_Check_Tout.c
* 文件描述：系统运行超时检查
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ：自带
* 注意事项：在使用循环等待时，加入超时判断，防止软件死等，也可当做软件延时使用
*
*****************************************************************************************************************************/

#include "include.h"

// 系统时钟96MHz时，花费10mS的时间所须要调用函数"System_Check_Tout_Is_Tout"的次数。
// 最大可以计到1.8小时
#define AT_96MHZ_10mS_LOOP_COUNT			6600

static INT32U System_Check_Tout_Call_Cnt;	// 调用次数，计数器
static INT32U System_Check_Tout_1mS_Cnt;	// 周期计数器


/*******************************************************************************
*函数名		: System_Check_Tout_1mS_Irq
*函数功能  	: 1mS中断处理函数
*函数参数	: 无
*函数返回值	: 无
*说明		: 在中断函数时直接调用 
*******************************************************************************/
void System_Check_Tout_1mS_Irq(void)
{
	if (System_Check_Tout_1mS_Cnt)
	{
		System_Check_Tout_1mS_Cnt--;
	}
}


/*******************************************************************************
*函数名		: System_Check_Tout_Start
*函数功能  	: 超时检测开始，
*函数参数	: Period_mS - 超时时间，为0时不使用此值
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void System_Check_Tout_Start(INT32U Period_mS)
{
	System_Check_Tout_1mS_Cnt = Period_mS;

	if (Period_mS == 0)
	{
		System_Check_Tout_Call_Cnt = 0;
	}
	else if (Period_mS < 10)
	{
		System_Check_Tout_Call_Cnt = AT_96MHZ_10mS_LOOP_COUNT;
	}
	else
	{
		System_Check_Tout_Call_Cnt = AT_96MHZ_10mS_LOOP_COUNT*Period_mS/10;
	}
}


/*******************************************************************************
*函数名		: System_Check_Tout_Is_Tout
*函数功能  	: 是否超时
*函数参数	: 无      
*函数返回值	: TRUE  - 已超时
*函数返回值	: FALSE - 未超时
*说明		: 无  
*******************************************************************************/
BOOL System_Check_Tout_Is_Tout(void)
{
	// 周期优先进行超时判断
	if (!System_Check_Tout_1mS_Cnt)
	{
		return TRUE;
	}

	// 计数次之进行超时判断
	if (System_Check_Tout_Call_Cnt)
	{
		System_Check_Tout_Call_Cnt--;
	}
	if (!System_Check_Tout_Call_Cnt)
	{
		return TRUE;
	}

	return FALSE;
}
