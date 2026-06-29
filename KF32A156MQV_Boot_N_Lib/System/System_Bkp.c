
#include "include.h"

/*
 * 说明：备份域共可以存储8个32位的数据，分别为BKP_DATA0-BKP_DATA7
 *       BKP_DATA0被系统服务占用，用户可以使用的分别为BKP_DATA1-BKP_DATA7
 *       共28字节
 */

#define SYSTEM_BKP_INIT_MASK				0xFFFF0000		// 16-32位用于保存备份域已初始化标志，区分是否第一次上电
#define SYSTEM_BKP_APP_PARAM_INIT_MASK		0x0000FF00		// 8-15位用于保存应用程序参数已初始化标志，区分备份域保存的参数是否有效
#define SYSTEM_BKP_APP_ERR_COUNT_MASK		0x000000FF		// 0-7位用于保存应用程序连续运行异常次数
#define SYSTEM_BKP_APP_ERR_MAX_NO_JUMP_CNT	200//5			// 当连续检测到APP运行错误时，不再跳转到APP，而是停留在Boot，等待升级


#define SYSTEM_BKP_INIT_DATA				0x5AA50000
#define SYSTEM_BKP_APP_PARAM_INIT_DATA		0x00009600


/*******************************************************************************
*函数名      	：System_Bkp_DeInit
*函数功能  	：反初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_DeInit(void)
{
	BKP_DATA0 = 0;
}

/*******************************************************************************
*函数名      	：System_Bkp_Is_Init
*函数功能  	：备份域是否初始化
*函数参数    	：无
*函数返回值	：TRUE  - 备份域已经初始化
*函数返回值	：FALSE - 备份域未初始化
*说明		：无
*******************************************************************************/
BOOL System_Bkp_Is_Init(void)
{
	if ((BKP_DATA0 & SYSTEM_BKP_INIT_MASK) != SYSTEM_BKP_INIT_DATA)
	{
		return FALSE;
	}
	else
	{
		return TRUE;
	}
}


/*******************************************************************************
*函数名      	：System_Bkp_App_Param_Is_Init
*函数功能  	：备份域中App的参数是否初始化
*函数参数    	：无
*函数返回值	：TRUE  - 备份域已经初始化
*函数返回值	：FALSE - 备份域未初始化
*说明		：无
*******************************************************************************/
BOOL System_Bkp_App_Param_Is_Init(void)
{
	if ((BKP_DATA0 & SYSTEM_BKP_INIT_MASK) != SYSTEM_BKP_INIT_DATA)
	{
		return FALSE;
	}
	else if ((BKP_DATA0 & SYSTEM_BKP_APP_PARAM_INIT_MASK) != SYSTEM_BKP_APP_PARAM_INIT_DATA)
	{
		return FALSE;
	}
	else
	{
		return TRUE;
	}
}


/*******************************************************************************
*函数名      	：System_Bkp_Set_AppParamFlagValid_RunningCorrected
*函数功能  	：设置备份域中App的参数已经初始化，清除App运行错误计数器
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_Set_AppParamFlagValid_Clear_RunningErrCnt(void)
{
	BKP_DATA0 = (SYSTEM_BKP_INIT_DATA | SYSTEM_BKP_APP_PARAM_INIT_DATA);
}


/*******************************************************************************
*函数名      	：System_Bkp_App_Running_Err_Cnt_Increase
*函数功能  	：设置备份域中App运行错误计数器加1
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_App_Running_Err_Cnt_Increase(void)
{
	if ((BKP_DATA0 & SYSTEM_BKP_APP_ERR_COUNT_MASK) < SYSTEM_BKP_APP_ERR_MAX_NO_JUMP_CNT)
	{
		BKP_DATA0++;
	}
}

/*******************************************************************************
*函数名      	：System_Bkp_App_Running_Is_Fault
*函数功能  	：App运行出错
*函数参数    	：无
*函数返回值	：TRUE  - 运行错误
*函数返回值	：FALSE - 运行正确
*说明		：无
*******************************************************************************/
BOOL System_Bkp_App_Running_Is_Fault(void)
{
	if ((BKP_DATA0 & SYSTEM_BKP_APP_ERR_COUNT_MASK) >= SYSTEM_BKP_APP_ERR_MAX_NO_JUMP_CNT)
	{
		return TRUE;
	}
	else
	{
		return FALSE;
	}
}

/*******************************************************************************
*函数名      	：System_Bkp_Init
*函数功能  	：备份域初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_Init(void)
{
	BKP_DATA0 = SYSTEM_BKP_INIT_DATA;
}



/*******************************************************************************
*函数名      	：System_Bkp_Save
*函数功能  	：备份域保存数据
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_Save(void)
{
	BKP_Write_And_Read_Enable(TRUE);
	System_Bkp_Set_AppParamFlagValid_Clear_RunningErrCnt();
	BKP_Write_And_Read_Enable(FALSE);
}

/*******************************************************************************
*函数名      	：System_Bkp_Recovery
*函数功能  	：备份域恢复数据
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_Recovery(void)
{
	// 如果App参数已初始化，则恢复参数
	if (!System_Bkp_App_Param_Is_Init())
	{
		return;
	}

//	Test_Data = BKP_DATA1;
}

/*******************************************************************************
*函数名      	：System_Bkp_PowerUp
*函数功能  	：备份域上电运行
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Bkp_PowerUp(void)
{
	// 备份域读写使能
//	BKP_Write_And_Read_Enable(TRUE);
	SFR_SET_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);

	if (System_Bkp_Is_Init())
	{
		if (Run_Mode == BOOT_MODE)
		{
			System_Bkp_App_Running_Err_Cnt_Increase();
		}
		else
		{
			System_Bkp_Recovery();
		}
	}
	else
	{
		System_Bkp_Init();

		if (Run_Mode == BOOT_MODE)
		{
			if (LIN_Hw_Drv_Is_Factory_Recovery_Mode())
			{
				KF32A156MQT_Boot_App_Set_Factory_Recovery_Mode();
			}
		}
	}
//    BKP_Write_And_Read_Enable(FALSE);
	SFR_CLR_BIT_ASM(OSC_CTL0, OSC_CTL0_PMWREN_POS);

}



