
#include "include.h"

#define VERSION_MAJOR				0	// 主版本号

#define VERSION_REQ_NONE			0	// 无版本请求
#define VERSION_REQ_BOOT_MAJOR		1	// Boot主版本请求
#define VERSION_REQ_BOOT_MINOR		2	// Boot次版本请求
#define VERSION_REQ_APP_MAJOR		3	// App主版本请求
#define VERSION_REQ_APP_MINOR		4	// App次版本请求

INT8U  Version_Req;						// 版本信息请求
INT8U  Version_Package_Index;			// 版本信息分包
INT8U  Boot_Major_Version[Version_Max_Size];	// Boot主版本信息
INT8U  Boot_Minor_Version[Version_Max_Size];	// Boot次版本信息
INT8U  App_Major_Version[Version_Max_Size];		// App主版本信息
INT8U  App_Minor_Version[Version_Max_Size];		// App次版本信息

INT32U	LIN_App_Update_Buf[258];				// 接收数据缓存
INT16U	LIN_App_Update_Package;  				// 当前请求的包号
INT8U	LIN_App_Update_Index;    				// 当前请求的包内偏移
BOOL    LIN_App_Update_Pk_Complete;				// 当前请求1KByte数据完成
BOOL    LIN_App_Update_Force_Jump_App;			// 强制跳转到App
BOOL    LIN_App_Update_Finish;					// 当前所有请求完成

INT32U  LIN_App_Update_Rx_Image_CheckSum;		// 接收到的升级数据累加和
INT8U   LIN_App_Update_Rx_Image_Crc8;			// 接收到的升级数据校验和




/*******************************************************************************
*函数名      	：LIN_App_Update_Init
*函数功能  	：LIN 升级初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_App_Update_Init(void)
{
	Boot_App_Get_Version(BOOT_MAJOR_VERSION, Boot_Major_Version);
	Boot_App_Get_Version(BOOT_MINOR_VERSION, Boot_Minor_Version);
	Boot_App_Get_Version(APP_MAJOR_VERSION,  App_Major_Version);
	Boot_App_Get_Version(APP_MINOR_VERSION,  App_Minor_Version);
	
	LIN_App_Update_Package     = 0;
	LIN_App_Update_Index       = 0;
	LIN_App_Update_Pk_Complete = FALSE;
	LIN_App_Update_Finish      = FALSE;
	LIN_App_Update_Force_Jump_App = FALSE;

	Version_Req = VERSION_REQ_NONE;
	Version_Package_Index = 0;
}

void LIN_App_Update_Respond_Version(LIN_BUS_SEND_TYPE* Send_Msg)
{
	INT8U* pVer = NULL;
	INT8U  Ver_Index;
	INT8U  Temp;
	INT8U  i;
	BOOL   End;

	// 获取版本信息
	 if (Version_Req == VERSION_REQ_BOOT_MAJOR)
	{
		pVer = Boot_Major_Version;
		Ver_Index = 1;
	}
	else if (Version_Req == VERSION_REQ_BOOT_MINOR)
	{
		pVer = Boot_Minor_Version;
		Ver_Index = 51;
	}
	else if (Version_Req == VERSION_REQ_APP_MAJOR)
	{
		pVer = App_Major_Version;
		Ver_Index = 101;
	}
	else if (Version_Req == VERSION_REQ_APP_MINOR)
	{
		pVer = App_Minor_Version;
		Ver_Index = 151;
	}	

	// 发送版本信息
	Send_Msg->Len = 8;
	Send_Msg->Data[0] = Run_Mode;	// Boot 模式
	Send_Msg->Data[1] = Ver_Index + Version_Package_Index;

	End = FALSE;

	for (i=0; i< 6; i++)
	{
		if (End == FALSE)
		{
			Temp = pVer[6*Version_Package_Index+i];
			End = !Temp;
		}
		else
		{
			Temp = 0;
		}
		Send_Msg->Data[2+i] = Temp;
	}
	Version_Package_Index++;

	Send_Msg->Data[8] = Lin_Drv_Lib_Cal_CheckSum_Enhance(Lin_Drv_Lib_Cal_Pid(0x3F), Send_Msg->Data, Send_Msg->Len);
	Send_Msg->Len = 9;
}


void LIN_App_Update_Respond_Update_Request(LIN_BUS_SEND_TYPE* Send_Msg)
{
	Send_Msg->Len = 8;

	Send_Msg->Data[0] = Run_Mode;					// Boot 模式
	Send_Msg->Data[1] = 0;							// 升级请求
	Send_Msg->Data[2] = LIN_App_Update_Pk_Complete;	// 是否空闲
	Send_Msg->Data[3] = LIN_App_Update_Package >> 8;// Package
	Send_Msg->Data[4] = LIN_App_Update_Package >> 0;
	Send_Msg->Data[5] = LIN_App_Update_Index;		// Index
	Send_Msg->Data[6] = 0;
	Send_Msg->Data[7] = 0;

	Send_Msg->Data[8] = Lin_Drv_Lib_Cal_CheckSum_Enhance(Lin_Drv_Lib_Cal_Pid(0x3F), Send_Msg->Data, Send_Msg->Len);

	Send_Msg->Len = 9;
}

/*******************************************************************************
*函数名      	：LIN_App_Update_Prepare_Respond
*函数功能  	：LIN 发送升级请求数据
*函数返回值	：Send_Msg - 要发送的数据
*说明		：无
*******************************************************************************/
void LIN_App_Update_Prepare_Respond(LIN_BUS_SEND_TYPE* Send_Msg)
{
	if (VERSION_REQ_NONE == Version_Req)
	{
		LIN_App_Update_Respond_Update_Request(Send_Msg);
	}
	else
	{
		LIN_App_Update_Respond_Version(Send_Msg);
	}
}


/*******************************************************************************
*函数名      	：LIN_App_Update_Recv_Message
*函数功能  	：LIN 接收数据处理
*函数参数    	：Recv_Msg - 接收到的数据帧
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_App_Update_Recv_Message(LIN_BUS_RECV_TYPE* Recv_Msg)
{
	INT8U i;
	INT8U* pData = (INT8U*)LIN_App_Update_Buf;

	// 在工厂恢复模式接收到设置指领令
	if (KF32A156MQT_Boot_App_Get_Factory_Recovery_Mode())
	{
		KF32A156MQT_Boot_App_Clr_Factory_Recovery_CountDown_Flag();
	}

	if (Recv_Msg->Data[0] == 0xFF)
	{
		// 升级完成，Boot模式收到此命令时说明升级数据发送完成，校验数据完成后跳转到App。
		if (Recv_Msg->Data[1] == 0)
		{
			// 接收的校验信息
			LIN_App_Update_Rx_Image_CheckSum   = Recv_Msg->Data[2];
			LIN_App_Update_Rx_Image_CheckSum <<= 8;
			LIN_App_Update_Rx_Image_CheckSum  |= Recv_Msg->Data[3];
			LIN_App_Update_Rx_Image_CheckSum <<= 8;
			LIN_App_Update_Rx_Image_CheckSum  |= Recv_Msg->Data[4];
			LIN_App_Update_Rx_Image_CheckSum <<= 8;
			LIN_App_Update_Rx_Image_CheckSum  |= Recv_Msg->Data[5];

			LIN_App_Update_Rx_Image_Crc8       = Recv_Msg->Data[6];

			LIN_App_Update_Finish = TRUE;
		}
		// 升级请求
		else if (Recv_Msg->Data[1] == 1)
		{
			Version_Req = VERSION_REQ_NONE;
		}
		// 获取当前模式版本信息
		else if (Recv_Msg->Data[1] == 2)
		{
			if ((Recv_Msg->Data[2] == 0x5A) &&
				(Recv_Msg->Data[3] == 0xA5) &&
				(Recv_Msg->Data[4] == 0x69) &&
				(Recv_Msg->Data[5] == 0x96) )
			{
				Version_Package_Index = 0;

				if (APP_MODE == Run_Mode)
				{
					if (Recv_Msg->Data[6] == VERSION_MAJOR)
					{
						Version_Req = VERSION_REQ_APP_MAJOR;
					}
					else 
					{
						Version_Req = VERSION_REQ_APP_MINOR;
					}
				}
				else
				{					
					if (Recv_Msg->Data[6] == VERSION_MAJOR)
					{
						Version_Req = VERSION_REQ_BOOT_MAJOR;
					}
					else 
					{
						Version_Req = VERSION_REQ_BOOT_MINOR;
					}						
				}
			}
		}
		// 获取其它模式版本信息(App时为Boot；Boot时为App)
		else if (Recv_Msg->Data[1] == 3)
		{
			if ((Recv_Msg->Data[2] == 0x5A) &&
				(Recv_Msg->Data[3] == 0xA5) &&
				(Recv_Msg->Data[4] == 0x69) &&
				(Recv_Msg->Data[5] == 0x96) )
			{
				Version_Package_Index = 0;

				if (APP_MODE == Run_Mode)
				{
					if (Recv_Msg->Data[6] == VERSION_MAJOR)
					{
						Version_Req = VERSION_REQ_BOOT_MAJOR;
					}
					else 
					{
						Version_Req = VERSION_REQ_BOOT_MINOR;
					}	
				}
				else
				{
					if (Recv_Msg->Data[6] == VERSION_MAJOR)
					{
						Version_Req = VERSION_REQ_APP_MAJOR;
					}
					else 
					{
						Version_Req = VERSION_REQ_APP_MINOR;
					}
				}
			}
		}
		// 强制跳转到App模式
		else if (Recv_Msg->Data[1] == 4)
		{
			// 此命令在Boot模式有效，Boot模式收到此命令时说明升级数据发送完成，跳转到App。
			if ((Recv_Msg->Data[2] == 0x5A) &&
				(Recv_Msg->Data[3] == 0xA5) &&
				(Recv_Msg->Data[4] == 0x69) &&
				(Recv_Msg->Data[5] == 0x96) )
			{
				LIN_App_Update_Force_Jump_App = TRUE;
			}
		}
	}
	else if (Recv_Msg->Data[0] <= 146)
	{
		for(i=0; i<7; i++)
		{
			pData[7*Recv_Msg->Data[0]+i] = Recv_Msg->Data[1+i];
		}

		if (Recv_Msg->Data[0] == 146)
		{
			LIN_App_Update_Pk_Complete = 1;
		}
	}
}

INT32U Image_CheckSum;
INT8U  Image_Crc8;

/*******************************************************************************
*函数名      	：LIN_App_Update_Periodic_1mS
*函数功能  	：在主循环中处理LIN接收到的数据包
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_App_Update_Periodic_1mS(void)
{
	INT8U  Crc8[5];
	INT16U Package;
	INT16U Index;

	INT8U* pData = (INT8U*)LIN_App_Update_Buf;

	// 强制跳转到App模式
	if (LIN_App_Update_Force_Jump_App)
	{
		// 写入成功
		if (KF32A156MQT_Boot_App_Select_App())
		{
			// 复位，复位后自动跳转App
			System_Reset();
		}
		return;
	}

	// 升级完成
	if (LIN_App_Update_Finish)
	{
		// 计算的校验信息
		Image_CheckSum = 0;	// 580661
		Image_Crc8 = 0;		// 91

        for(Package=0; Package<LIN_App_Update_Package; Package++)
        {
        	System_WatchDog_Free();

        	System_Flash_Read_INT32U(ApplicationAddress + (Package * SYSTEM_FLASH_PAGE_SIZE_BYTE), SYSTEM_FLASH_PAGE_SIZE_BYTE/4, LIN_App_Update_Buf);

            for(Index=0; Index<SYSTEM_FLASH_PAGE_SIZE_BYTE/4; Index++)
            {
            	Image_CheckSum += (LIN_App_Update_Buf[Index] >> 24) & 0x000000FF;
            	Image_CheckSum += (LIN_App_Update_Buf[Index] >> 16) & 0x000000FF;
            	Image_CheckSum += (LIN_App_Update_Buf[Index] >>  8) & 0x000000FF;
            	Image_CheckSum += (LIN_App_Update_Buf[Index] >>  0) & 0x000000FF;
            }

            Image_Crc8 = System_Crc_Calculate_crc8((INT8U*)LIN_App_Update_Buf, SYSTEM_FLASH_PAGE_SIZE_BYTE, Image_Crc8);
        }

		if ((LIN_App_Update_Rx_Image_CheckSum == Image_CheckSum) && (LIN_App_Update_Rx_Image_Crc8 == Image_Crc8))
		{
			// 写入成功
			if (KF32A156MQT_Boot_App_Select_App())
			{
				// 复位，复位后自动跳转App
				System_Reset();
			}
		}
		else
		{
			LIN_App_Update_Package = 0;
			LIN_App_Update_Index = 0;
			LIN_App_Update_Finish  = false;
			LIN_App_Update_Force_Jump_App = false;
			LIN_App_Update_Pk_Complete = false;
		}
	}


	// 接收1包数据完成
	if (LIN_App_Update_Pk_Complete)
	{
		Crc8[0] = System_Crc_Calculate_crc8(&pData[0],   256, 0);
		Crc8[1] = System_Crc_Calculate_crc8(&pData[256], 256, 0);
		Crc8[2] = System_Crc_Calculate_crc8(&pData[512], 256, 0);
		Crc8[3] = System_Crc_Calculate_crc8(&pData[768], 256, 0);
		Crc8[4] = System_Crc_Calculate_crc8(&pData[0],   1028,0);

		if ((Crc8[0] == pData[1024]) &&
			(Crc8[1] == pData[1025]) &&
			(Crc8[2] == pData[1026]) &&
			(Crc8[3] == pData[1027]) &&
			(Crc8[4] == pData[1028]) )
		{
			// 校验通过，写入数据
			if (CMD_SUCCESS == System_Flash_Write_Page((ApplicationAddress/1024) + LIN_App_Update_Package, 1, LIN_App_Update_Buf))
			{
				LIN_App_Update_Package++;
				LIN_App_Update_Index = 0;
				LIN_App_Update_Pk_Complete = false;
			}
		}
		else
		{
			// 校验错误，重新请求数据
			LIN_App_Update_Index = 0;
			LIN_App_Update_Pk_Complete = false;
		}
	}
}





