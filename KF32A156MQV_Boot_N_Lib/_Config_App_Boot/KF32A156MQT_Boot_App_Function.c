
#include "include.h"


#define Context_Address	 *(volatile BootApp_INT32U*)
typedef void (*pFunction) (void);


/*********************************************************************************
*函数名          ： Boot_App_SetMSP
*函数功能     ： 设置堆栈指针
*函数参数     ： Address 新的堆栈地址
*函数返回值： 无
**********************************************************************************/
void Boot_App_SetMSP(BootApp_INT32U Address)
{
	asm(" MOV SP,%0 \n": :"r"(Address): "sp");
}

/*********************************************************************************
*函数名          ： Boot_App_SetVectorTable
*函数功能     ： 设置中断向量表
*函数参数     ： VectTab 新的向量地址
*函数返回值： 无
**********************************************************************************/
void Boot_App_SetVectorTable(BootApp_INT32U VectTab)
{
	SYS_VECTOFF = VectTab;
}

/*
①因为用户程序开始位置(ApplicationAddress处)的前4个字节存放的是堆栈的地址，
堆栈地址必定是指向RAM空间的，而KF32A156的栈顶地址为0x10010000,所以要进行判断。
②关闭所有中断
③堆栈的初始化，重新设定栈顶代地址，把栈顶地址设置为用户代码指向的栈顶地址。
④(ApplicationAddress + 4)处的4个字节存放的是复位函数的入口地址，
该句的意思为获得(ApplicationAddress + 4)地址处的数据，即为获得新的复位函数入口地址,
跳转到新的复位函数。令Boot_App_Jump_To_Application这个函数指针指向复位函数入口地址。

用户程序须要以下初始化：
①设置中断向量表指
②开中断
*/

/*********************************************************************************
*函数名          ： Boot_App_Jump_To_BootLoderAddress
*函数功能     ： 跳转到BootLoder
*函数参数     ： 无
*函数返回值： 0-不存在BootLoder程序  如果跳转成功不会返回
**********************************************************************************/
BootApp_INT8U Boot_App_Jump_To_BootLoderAddress(void)
{
    if ((Context_Address BootLoderAddress) == 0x10010000)  			//--------①
    {
    	INT_All_Enable(FALSE);                     					//--------②

		// 这条语句很重要，设置为特权级模式，使用MSP指针
        Boot_App_SetMSP(Context_Address BootLoderAddress);  		//--------③
        ((pFunction) (Context_Address (BootLoderAddress + 4)))();	//--------④

        INT_All_Enable (TRUE);
    }

    return 0;
}

/*********************************************************************************
*函数名          ： Boot_App_Jump_To_Application
*函数功能     ： 跳转到应用程序
*函数参数     ： 无
*函数返回值： 0-不存在应用程序  如果跳转成功不会返回
**********************************************************************************/
BootApp_INT8U Boot_App_Jump_To_Application(void)
{
    if ((Context_Address ApplicationAddress) == 0x10010000)  		//--------①
    {
    	INT_All_Enable(FALSE);                     					//--------②

		// 这条语句很重要，设置为特权级模式，使用MSP指针
        Boot_App_SetMSP(Context_Address ApplicationAddress);  		//--------③
        ((pFunction) (Context_Address (ApplicationAddress + 4)))();	//--------④

        INT_All_Enable (TRUE);
    }

    return 0;
}

/*********************************************************************************
*函数名   	：Boot_App_Get_Version
*函数功能	：获取版本号
*函数参数	：Version_Sel BOOT_MAJOR_VERSION - Boot模式主版本号
*函数参数	：Version_Sel BOOT_MINOR_VERSION - Boot模式次版本号
*函数参数	：Version_Sel APP_MAJOR_VERSION - App模式主版本号
*函数参数	：Version_Sel APP_MINOR_VERSION - App模式次版本号
*函数参数	：Ver - 版本号缓存
*函数返回值	： 0-获取版本号失败
*函数返回值	： 1-获取版本号成功
**********************************************************************************/
BootApp_INT8U Boot_App_Get_Version(VERSION_SEL Version_Sel, INT8U* Ver)
{
	extern INT32U __vec_end__; 					// 脚本变量
	INT32U Ver_Addr = (INT32U)(&__vec_end__);	//
	INT8U Temp;
	BOOL  Success = TRUE;

	// 运行在Boot
	if (Run_Mode == BOOT_MODE)
	{
		// 计算App版本地址
		if ((APP_MAJOR_VERSION == Version_Sel) || (APP_MINOR_VERSION == Version_Sel))
		{
			Ver_Addr += ApplicationAddress;
		}
	}
	// 运行在App
	else if (Run_Mode == APP_MODE)
	{
		// 计算Boot版本地址
		if ((BOOT_MAJOR_VERSION == Version_Sel) || (BOOT_MINOR_VERSION == Version_Sel))
		{
			Ver_Addr -= ApplicationAddress;
		}
	}

	// 计算次版本地址
	if ((APP_MINOR_VERSION == Version_Sel) || (BOOT_MINOR_VERSION == Version_Sel))
	{
		Ver_Addr += Version_Max_Size;
	}


	// 读取版本号
	for (INT8U i=0; i< Version_Max_Size; i++)
	{
		Temp = *(INT8U*)(Ver_Addr + i);

		if (Temp)
		{
			if ((0x20 <= Temp) && (Temp <= 0x7E))
			{
				Ver[i] = Temp;
			}
			else
			{
				Success = FALSE;
				break;
			}
		}
		else	// 版本数据结束
		{
			if (i==0)
			{
				Success = FALSE;
			}
			break;
		}
	}

	return Success;
}




