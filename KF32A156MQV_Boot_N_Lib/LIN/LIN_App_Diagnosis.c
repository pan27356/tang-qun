
#include "include.h"

unsigned char lintxmutFrameNum;
unsigned char lintxbuf[48];
DIAGNOSTIC_REQUEST Diag_Req;	// 诊断请求数据
DIAGNOSTIC_RESPOND Diag_Resp;	// 诊断响应数据
BOOL Diag_Resp_Flag = FALSE;	// 诊断响应标志，当此标志有效时诊断响应数据。

/*******************************************************************************
*函数名		: LIN_App_Diagnosis_Init
*函数功能  	: LIN 诊断初始化
*函数参数  	: 无
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void LIN_App_Diagnosis_Init(void)
{
	Diag_Resp_Flag = FALSE;
}

/*******************************************************************************
*函数名		: LIN_App_Diagnosis_Set_Respond_Flg
*函数功能  	: LIN 设置是否发送诊断响应
*函数参数  	: En - TRUE-发送响应；FALSE-不发送响应
*函数返回值	: 无
*说明		: 无
*******************************************************************************/	
void LIN_App_Diagnosis_Set_Respond_Flg(BOOL En)
{
	Diag_Resp_Flag = En;
}

/*******************************************************************************
*函数名  	: LIN_App_Diagnosis_Respond
*函数功能  	: LIN 发送诊断响应处理
*函数参数  	: Send_Msg - 发送的响应
*函数返回值	: 无
*说明		: 无
*******************************************************************************/	
unsigned char res3framflag=0;
void LIN_App_Diagnosis_Respond(LIN_BUS_SEND_TYPE* Send_Msg)
{
	INT8U i;

	if (!Diag_Resp_Flag)
	{
		Send_Msg->Len = 0;
		return;
	}

	if(lintxmutFrameNum==0)
	{
	  Diag_Resp_Flag = FALSE;

	  for (i=0; i<8; i++)
	  {
		Send_Msg->Data[i] = lintxbuf[i];//Diag_Req.Byte[i];//Diag_Resp.Byte[i];
	  }
	}
	else if(lintxmutFrameNum==3)
	{
		  for (i=0; i<8; i++)
		  {
			Send_Msg->Data[i] = lintxbuf[i];//Diag_Req.Byte[i];//Diag_Resp.Byte[i];
		  }
		  lintxmutFrameNum=2;
		  res3framflag=1;
	}
	else if(lintxmutFrameNum==2)
	{
		if(res3framflag==1)
		{
		  for (i=0; i<8; i++)
		  {
			Send_Msg->Data[i] = lintxbuf[8+i];//Diag_Req.Byte[i];//Diag_Resp.Byte[i];
		  }
		}
		else
		{
			  for (i=0; i<8; i++)
			  {
				Send_Msg->Data[i] = lintxbuf[0+i];//Diag_Req.Byte[i];//Diag_Resp.Byte[i];
			  }
		}
		  lintxmutFrameNum=1;
	}
	else if(lintxmutFrameNum==1)
	{
		if(res3framflag==1)
		{
		  for (i=0; i<8; i++)
		  {
			Send_Msg->Data[i] = lintxbuf[16+i];//Diag_Req.Byte[i];//Diag_Resp.Byte[i];
		  }
		}
		else
		{
		  for (i=0; i<8; i++)
		  {
			Send_Msg->Data[i] = lintxbuf[8+i];//Diag_Req.Byte[i];//Diag_Resp.Byte[i];
		  }
		}
		  lintxmutFrameNum=0;
		  res3framflag=0;

		  Diag_Resp_Flag = FALSE;
	}




	// 发送长度
	Send_Msg->Len = 8;
	Send_Msg->Data[8] = Lin_Drv_Lib_Cal_CheckSum_Classic(Send_Msg->Data, Send_Msg->Len);
	Send_Msg->Len = 9;
}


/*******************************************************************************
*函数名  	: LIN_App_Diagnosis_Request
*函数功能  	: LIN 接收诊断请求处理
*函数参数  	: Recv_Msg - 接收到的请求
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void LIN_App_Diagnosis_Request(LIN_BUS_RECV_TYPE* Recv_Msg)
{
	INT8U i;

	for (i=0; i<8; i++)
	{
		Diag_Req.Byte[i] = Recv_Msg->Data[i];

	}

//	API_Lin_MessageUpdate(0x3C, 8, &Diag_Req.Byte[0]);


	// 休眠指令
	if (Diag_Req.Bit.NAD == NAD_SLEEP)
	{
	//	System_Sleep_Set_Event(LIN_BUS_EVENT);
	}
	else
	{

	}	
}

/***********************************************************************/
//=========security api interface ===========================
//如果使用API解锁 需在初始化调用 Set_API_Security_Unlock(1);
//如果使用udslib库解锁需在初始化调用Set_API_Security_Unlock(0);
//默认调用Set_API_Security_Unlock(1);
//===========================================================

//#define  FrontMassageLeft  1
//#define  FrontMassageRight 1
//#define  RearMassageLeft  1
#define  RearMassageRight 1

unsigned char use_api_unlock=0;

void Set_API_Security_Unlock(unsigned char st)
{
	use_api_unlock=st;
}

unsigned char Get_API_Security_Unlock(void)
{
	return use_api_unlock;
}


/***********************************************************************/


