
#include "include.h"


/*******************************************************************************
*函数名 	: LIN_App_Init
*函数功能  	: LIN 初始化
*函数参数	: 无
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void LIN_App_Init(void)
{
	LIN_App_Msg_Tbl_Init();
	LIN_App_Update_Init();
	
	LIN_Drv_Init();
}

/*******************************************************************************
*函数名     : LIN_App_Prepare_Respond
*函数功能  	: LIN 发送数据处理
*函数参数   : Recv_Msg - 接收到的数据帧
*函数返回值	: Send_Msg - 要发送的数据帧
*说明		: 无
*******************************************************************************/
void LIN_App_Prepare_Respond(LIN_BUS_SEND_TYPE* Send_Msg, LIN_BUS_RECV_TYPE* Recv_Msg, LIN_BUS_ERR_TYPE Err)
{
	if (Recv_Msg->id == 0x3F)		// MCU发送私有协议数据
	{
		LIN_App_Update_Prepare_Respond(Send_Msg);
	}
	else if (Recv_Msg->id == 0x3D)	// MCU发送诊断数据
	{
		LIN_App_Diagnosis_Respond(Send_Msg);
	}
}

/*******************************************************************************
*函数名  	: LIN_App_Rx_Message
*函数功能  	: LIN 接收数据处理
*函数参数  	: Recv_Msg - 接收到的数据帧
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void LIN_App_Rx_Message(LIN_BUS_RECV_TYPE* Recv_Msg)
{	
	if (Recv_Msg->id == 0x3E)		// MCU接收私有协议数据 
	{
		LIN_App_Update_Recv_Message(Recv_Msg);
		LIN_App_Diagnosis_Set_Respond_Flg(FALSE);
	}
	else if (Recv_Msg->id == 0x3C)	// MCU接收诊断数据
	{
		LIN_App_Diagnosis_Request(Recv_Msg);
	}	
}


/*******************************************************************************
*函数名  	: LIN_App_Entry_Sleep
*函数功能  	: LIN 进入休眠模式
*函数参数  	: 无
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void LIN_App_Entry_Sleep(void)
{
	LIN_Hw_Abs.Hw_Transceiver_LowPow();
}
