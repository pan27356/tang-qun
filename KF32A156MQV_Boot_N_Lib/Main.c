
/*****************************************************************************************************************************
*
* 文件名称: Main.c
* 文件描述: 程序入口
* 开发环境: KungFu32 IDE  V1.0.19.1
* 编译器  : 自带
* 注意事项: KF32A156的Sector大小为1Kbyte，共有512个Sector。
* 注意事项: 以下为Flash分区说明
*
*	Name		Sector Size		Sector Start	Sector End
* Bootloader		30K				0				29
* Boot App Flag		1K				30				30
* Valve Param 		1K				31				31
* Application		480K			32				511
*
*****************************************************************************************************************************/

#include "include.h"

#define DEBUG_APPLICATION_ENABLE	0			// 调试应用程序

#if 0
// 版本号必须为可打印的Ascii码(0x20~0x7E)，超出范围时会导致识别不了，且字符串须要以'\0'结尾。
__attribute__((section(".Version")))   INT8U Version[2][Version_Max_Size] =
{
	"KF32A156MQT_Boot_Major_V1.0_20230210\0" ,	// 主版本号
	"KF32A156MQT_Boot_Minor_V1.0_20230210\0" 	// 子版本号
};
// 默认跳转到App
__attribute__((section(".Boot_App_Flag")))   INT32U Boot_App_Flag[2] =
{
	0xF32A1651,
	0x0CD5E9AE
};
#endif

// 设置当前的运行模式  Boot/App
const BOOT_APP_MODE Run_Mode = BOOT_MODE;

//年，周，次，版本、次要，MCU，年，月、日
//const unsigned char ApiBootVer[9]={0x17,0x24,0x02,0x11,0X00,0x01,0x17,0x08,0x31};
const unsigned char ApiBootVer[9]={23,36,0x02,18,0X00,0x01,23,9,1};
//主函数
void main(void)
{
	// 须要调试应用程序时，强行跳转到Application执行
#if DEBUG_APPLICATION_ENABLE
    while(1)
    {
    	Boot_App_Jump_To_Application();
    }
#endif

	System_Init();
	//DebugPrint_Drv_Send_String("************************ Entry BootLoader ************************\r\n");


    while(1)
    {
    	System_WatchDog_Free();
    	System_Tick_Drv_Handler();
    }
}

void Main_Periodic_1mS(void)
{
	//LIN_App_Update_Periodic_1mS();
}

void Main_Periodic_10mS(void)
{
	//ADC_App_Periodic_10mS();
	//LIN_Drv_Periodic_10mS();
	//KF32A156MQT_Boot_App_Periodic_10mS();
//	LIN_FBL_TASK();
}


unsigned char tfflag=0;
INT32U WtBUF[16]={0x12345678,0x23456789,3,4,5,6,7,8,9,10,11,12,13,14,15,16};
INT32U RtBUF[16];
INT8U RtBUF1[16];
INT8U epage=47;
void Main_Periodic_100mS(void)
{
	//Led_Trigger();
	//System_Running_Periodic_100mS();
	//System_Sleep_Periodic_100mS();

	//Test only
	if(tfflag==1)
	{
		tfflag=0;
		System_Flash_Erase_Page(epage,1);
	}
	else if(tfflag==2)
	{
		tfflag=0;
		//System_Flash_Write_Page();
		System_Flash_Write_8Byte(0xB810,WtBUF);
		//Flash_WriteWord(0xB800,0x12345678);
	}
	else if(tfflag==4)
	{
		tfflag=0;
		//System_Flash_Write_Page();
		System_Flash_Write_8Byte(0xC000,WtBUF);
	}
	else  if(tfflag==3)
	{
		tfflag=0;
		System_Flash_Read_INT32U(0xB810,8,RtBUF);
	}
	else  if(tfflag==5)
	{
		tfflag=0;
		System_Flash_Read_byte(0xB800,8,RtBUF1);
	}
	else  if(tfflag==6)
	{
		tfflag=0;
		//System_Flash_Read_byte(0x8000,8,RtBUF1);
		Flash_EraseSector(0xB000);
		//FlashDrv_JustFlagClear();
	}
	else  if(tfflag==7)
	{
		tfflag=0;
		//System_Flash_Read_byte(0x8000,8,RtBUF1);
		//Flash_EraseSector(0x7800);
		Flash_WriteWord(0xB810,0x01);
	}

}

void Main_Periodic_500mS(void)
{

}


void Main_Periodic_1000mS(void)
{

}
