
#include "include.h"

#define KF32A156MQT_BOOT_APP_SELECT_INFO_SAVE_PAGE		30			// Boot/App功能选择保存页地址
#define KF32A156MQT_BOOT_APP_SELECT_BOOT_FLAG			0xF32A1650	// 选择运行BOOT程序，须要升级APP程序。
#define KF32A156MQT_BOOT_APP_SELECT_APP_FLAG			0xF32A1651	// 选择运行APP程序。

INT32U Boot_App_Sel_Write_Buf[SYSTEM_FLASH_PAGE_SIZE_BYTE/4];		// 写缓冲区
INT32U Boot_App_Sel_Read_Buf[10];									// 读缓冲区

#define	KF32A156MQT_BOOT_APP_WAIT_CMD_10MS_CNT	1500	// 15秒
BOOL   Factory_Recovery_Mode_Flag = FALSE;				// 进入工厂恢复模式(Boot模式)标志
BOOL   Factory_Recovery_Mode_CountDown_Flag;			// 进入工厂恢复模式
INT32U Factory_Recovery_Mode_10mS_Count;				// 计数器


/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Set_Factory_Recovery_Mode
*函数功能     ：设置是否进入工厂恢复模式标志
*函数参数     ：TRUE  - 进入工厂恢复模式
*函数参数     ：FALSE - 非工厂恢复模式
*函数返回值：无
**********************************************************************************/
void KF32A156MQT_Boot_App_Set_Factory_Recovery_Mode(void)
{
	Factory_Recovery_Mode_Flag = TRUE;
	Factory_Recovery_Mode_CountDown_Flag = TRUE;

	Factory_Recovery_Mode_10mS_Count = KF32A156MQT_BOOT_APP_WAIT_CMD_10MS_CNT;
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Get_Factory_Recovery_Mode
*函数功能     ：获取是否进入工厂恢复模式
*函数参数     ：无
*函数返回值： TRUE  - 工厂恢复模式
*函数返回值：FALSE - 非工厂恢复模式
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Get_Factory_Recovery_Mode(void)
{
	return Factory_Recovery_Mode_Flag;
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Clr_Factory_Recovery_CountDown_Flag
*函数功能     ：工厂恢复模式停止倒计时，收到LIN总线命令时执行
*函数参数     ：无
*函数返回值：无
**********************************************************************************/
void KF32A156MQT_Boot_App_Clr_Factory_Recovery_CountDown_Flag(void)
{
	Factory_Recovery_Mode_CountDown_Flag = FALSE;
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Periodic_10mS
*函数功能     ：工厂恢复模式周期任务
*函数参数     ：无
*函数返回值：无
**********************************************************************************/
void KF32A156MQT_Boot_App_Periodic_10mS(void)
{
	if (Factory_Recovery_Mode_CountDown_Flag)
	{
		if (Factory_Recovery_Mode_10mS_Count)
		{
			Factory_Recovery_Mode_10mS_Count--;
		}
		else
		{
			// 写入成功
			if (KF32A156MQT_Boot_App_Select_App())
			{
				Boot_App_Jump_To_Application();
			}
		}
	}
}


/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Is_Select
*函数功能     ：是否选择和输入参数一致的模式
*函数参数     ：KF32A156MQT_BOOT_APP_SELECT_BOOT_FLAG - Boot模式选择
*函数参数     ：KF32A156MQT_BOOT_APP_SELECT_APP_FLAG  - App模式选择
*函数返回值：TRUE -  是选择对应的模式
*函数返回值：FALSE - 非选择对应的模式
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Is_Select(INT32U Select)
{
	System_Flash_Read_INT32U(KF32A156MQT_BOOT_APP_SELECT_INFO_SAVE_PAGE*SYSTEM_FLASH_PAGE_SIZE_BYTE,
							2, Boot_App_Sel_Read_Buf);

	if ((Boot_App_Sel_Read_Buf[0] ==  Select) &&
		(Boot_App_Sel_Read_Buf[1] == ~Select) )
	{
		return TRUE;
	}
	else
	{
		return FALSE;
	}
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Set_Select
*函数功能     ：设置模式(输入参数的模式)
*函数参数     ：KF32A156MQT_BOOT_APP_SELECT_BOOT_FLAG - Boot模式选择
*函数参数     ：KF32A156MQT_BOOT_APP_SELECT_APP_FLAG  - App模式选择
*函数返回值：TRUE -  设置模式成功
*函数返回值：FALSE - 设置模式失败
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Set_Select(INT32U Select)
{
	Boot_App_Sel_Write_Buf[0] =  Select;
	Boot_App_Sel_Write_Buf[1] = ~Select;
	System_Flash_Write_Page(KF32A156MQT_BOOT_APP_SELECT_INFO_SAVE_PAGE, 1, Boot_App_Sel_Write_Buf);

	return KF32A156MQT_Boot_App_Is_Select(Select);
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Is_Select_Boot
*函数功能     ：是否选择Boot模式
*函数参数     ：无
*函数返回值：TRUE -  是选择Boot模式
*函数返回值：FALSE - 非选择Boot模式
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Is_Select_Boot(void)
{
	return KF32A156MQT_Boot_App_Is_Select(KF32A156MQT_BOOT_APP_SELECT_BOOT_FLAG);
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Is_Select_App
*函数功能     ：是否选择App模式
*函数参数     ：无
*函数返回值：TRUE -  是选择App模式
*函数返回值：FALSE - 非选择App模式
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Is_Select_App(void)
{
	return KF32A156MQT_Boot_App_Is_Select(KF32A156MQT_BOOT_APP_SELECT_APP_FLAG);
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Select_Boot
*函数功能     ：设置Boot模式
*函数参数     ：无
*函数返回值：TRUE -  设置Boot模式成功
*函数返回值：FALSE - 设置Boot模式失败
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Select_Boot(void)
{
	BOOL Ret = KF32A156MQT_Boot_App_Set_Select(KF32A156MQT_BOOT_APP_SELECT_BOOT_FLAG);
/*
	if (Ret)
	{
		System_Bkp_DeInit();
	}
*/
	return Ret;
}

/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Select_App
*函数功能     ：设置App模式
*函数参数     ：无
*函数返回值：TRUE -  设置App模式成功
*函数返回值：FALSE - 设置App模式失败
**********************************************************************************/
BOOL KF32A156MQT_Boot_App_Select_App(void)
{
	BOOL Ret = KF32A156MQT_Boot_App_Set_Select(KF32A156MQT_BOOT_APP_SELECT_APP_FLAG);
/*
	if (Ret)
	{
		System_Bkp_DeInit();
	}
*/
	return Ret;
}


/*********************************************************************************
*函数名          ： KF32A156MQT_Boot_App_Select_Init
*函数功能     ：模式选择初始化
*函数参数     ：无
*函数返回值：无
**********************************************************************************/
void KF32A156MQT_Boot_App_Select_Init(void)
{
	// 备份域读写使能
	BKP_Write_And_Read_Enable(TRUE);

	if (KF32A156MQT_Boot_App_Get_Factory_Recovery_Mode())
	{
		goto Run_Boot_Mode;
	}

#if 0
	// 执行App
	if (KF32A156MQT_Boot_App_Is_Select_App())
	{
		// 判断App运行是否错误
		if (!System_Bkp_App_Running_Is_Fault())
		{
			Boot_App_Jump_To_Application();
		}
	}
#endif

Run_Boot_Mode:
	// 执行Boot
	//if (!KF32A156MQT_Boot_App_Is_Select_Boot())
	{
		KF32A156MQT_Boot_App_Select_Boot();
	}
}

