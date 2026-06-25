
/*****************************************************************************************************************************
*
* 文件名称：LIN_Drv.c
* 文件描述：LIN实现
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"

#define LIN_BUS_INACTIVE_ENTRY_SLEEP_10mS_CNT		5000	// 总线不活动超时进入休眠模式

LIN_BUS_STATUS		LIN_Drv_Bus_Status;	// 总线状态
LIN_BUS_ERR_TYPE   	LIN_Drv_Bus_Err;	// 总线错误类型
LIN_BUS_RECV_TYPE 	LIN_Drv_Bus_Recv;	// 总线接收数据
LIN_BUS_SEND_TYPE   LIN_Drv_Bus_Send;	// 总线发送数据
INT16U	LIN_Drv_Bus_Inactive_Tick_10mS;	// 总线空闲(不活动)的时间

/*******************************************************************************
*函数名      	：LIN_Drv_Rx_Err_Irq_Handler
*函数功能  	：LIN接收错误处理
*函数参数    	：无
*函数返回值	：无
*说明		：发生接收错误时，将此帧数据丢弃，等待下一帧
*******************************************************************************/
void LIN_Drv_Rx_Overflow_Err_Irq_Handler(void)
{
	// 清除总线空闲时间
	LIN_Drv_Bus_Inactive_Tick_10mS = 0;

	// 当前等待接收到的是Break信号
	LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;

	LIN_Drv_Bus_Err.Bit.Rx_Overflow_Err = TRUE;
}

/*******************************************************************************
*函数名		: LIN_Drv_Rx_Frame_Err_Irq_Handler
*函数功能  	: LIN接收帧错误处理
*函数参数	: 无
*函数返回值	: 无
*说明		: 发生接收错误时，将此帧数据丢弃，等待下一帧
*******************************************************************************/
void LIN_Drv_Rx_Frame_Err_Irq_Handler(void)
{
	// 清除总线空闲时间
	LIN_Drv_Bus_Inactive_Tick_10mS = 0;

	// 不是在接收Break状态时，接收到帧错误中断，设置帧错误标志
	if (LIN_Drv_Bus_Status != LIN_BUS_WAIT_BREAK)
	{
		LIN_Drv_Bus_Err.Bit.Rx_ByteField_Framing_Err = TRUE;
	}

	// 当前等待接收到的是Break信号
	LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
}

/*******************************************************************************
*函数名		: LIN_Drv_Rx_Irq_Handler
*函数功能  	: LIN接收数据处理
*函数参数	: IsBreak - 接收到的是否为Break
*函数参数	: Recv - 接收到的数据
*函数返回值	: 无
*说明		: 无
*******************************************************************************/
void LIN_Drv_Rx_Irq_Handler(BOOL IsBreak, INT8U Recv)
{
	static INT8U Send_Rb_Data[10];	// 发送数据回读缓冲区
	static INT8U Send_Rb_Cnt;		// 发送数据回读计数器
	static INT8U Recv_Cnt = 0;		// 接收计数器
	BOOL  Send_Err_Flg;				// 发送出错标志
	INT8U id;						// 临时保存接收到的ID
	INT8U i;

	// 清除总线空闲时间
	LIN_Drv_Bus_Inactive_Tick_10mS = 0;

	// 当前正在发送数据
	if (LIN_Drv_Bus_Status == LIN_BUS_SENDING_DATA)
	{
		Send_Rb_Data[Send_Rb_Cnt++] = Recv;

		// 清除发送错误标志
		Send_Err_Flg = FALSE;

		// 发送接收完成
		if (Send_Rb_Cnt >= LIN_Drv_Bus_Send.Len)
		{
			for(i=0; i<Send_Rb_Cnt; i++)
			{
				if (Send_Rb_Data[i] != LIN_Drv_Bus_Send.Data[i])
				{
					Send_Err_Flg = TRUE;
					break;
				}
			}

			if (Send_Err_Flg)	// 发送出错
			{
				LIN_Drv_Bus_Err.Bit.Tx_ReadBack_Err = TRUE;
			}
			else				// 发送正常,清除所有错误
			{
				LIN_Drv_Bus_Err.Value = 0;
			}

			LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
		}
	}

	// 当前接收到的是Break信号
	if (IsBreak)
	{
		LIN_Drv_Bus_Status = LIN_BUS_WAIT_SYNC;
		return;
	}

	// 当前等待接收到的是Break信号
	if (LIN_Drv_Bus_Status == LIN_BUS_WAIT_BREAK)
	{
		return;
	}

	// 当前等待接收到的是Sync信号
	if (LIN_Drv_Bus_Status == LIN_BUS_WAIT_SYNC)
	{
		if(Recv == 0x55)
		{
			LIN_Drv_Bus_Status = LIN_BUS_WAIT_PID;
		}
		else
		{
			LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
			LIN_Drv_Bus_Err.Bit.Rx_Sync_Err = TRUE;
		}
		return;
	}

	// 当前等待接收到的是PID
	if (LIN_Drv_Bus_Status == LIN_BUS_WAIT_PID)
	{
		// PID校验成功
		if (Lin_Drv_Lib_Check_Pid(Recv))
		{
			id = Recv & 0x3F;

			// 检查接收到的ID是否在表中
			for(i=0; i<LIN_App_Msg_Tbl_Get_Item_Amount(); i++)
			{
				if(id == LIN_App_Msg_Tbl[i].id)
				{
					LIN_Drv_Bus_Recv.id  = id;
					LIN_Drv_Bus_Recv.CheckSumType = LIN_App_Msg_Tbl[i].ChkSumType;
					LIN_Drv_Bus_Recv.Len = LIN_App_Msg_Tbl[i].Len;

					if (LIN_App_Msg_Tbl[i].TransfDir == RECV)
					{
						LIN_Drv_Bus_Status = LIN_BUS_WAIT_DATA;
						Recv_Cnt = 0;
					}
					else
					{
						if (!LIN_Hw_Abs.Hw_Is_Sending())
						{
							// 获取数据
							LIN_App_Prepare_Respond(&LIN_Drv_Bus_Send, &LIN_Drv_Bus_Recv, LIN_Drv_Bus_Err);

							if (LIN_Drv_Bus_Send.Len)
							{
								Send_Rb_Cnt = 0;
								LIN_Drv_Bus_Status = LIN_BUS_SENDING_DATA;
								LIN_Hw_Abs.Hw_Send(LIN_Drv_Bus_Send.Data, LIN_Drv_Bus_Send.Len);
							}
							else
							{
								LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
							}
						}
					}
					break;
				}
			}

			// ID不在消息列表中，
			if (i >= LIN_App_Msg_Tbl_Get_Item_Amount())
			{
				LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
			}
		}
		// PID校验失败
		else
		{
			LIN_Drv_Bus_Err.Bit.Rx_Pid_Check_Err = TRUE;
			LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
		}
		return;
	}

	// 当前等待接收到的是数据
	if (LIN_Drv_Bus_Status == LIN_BUS_WAIT_DATA)
	{
		LIN_Drv_Bus_Recv.Data[Recv_Cnt] = Recv;
		if (++Recv_Cnt >= LIN_Drv_Bus_Recv.Len)
		{
			LIN_Drv_Bus_Status = LIN_BUS_WAIT_CHECKSUM;
		}
		return;
	}

	// 当前等待接收到的是校验
	if (LIN_Drv_Bus_Status == LIN_BUS_WAIT_CHECKSUM)
	{
		LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;

		if (LIN_Drv_Bus_Recv.CheckSumType == CLASSIC)
		{
			if (Recv == Lin_Drv_Lib_Cal_CheckSum_Classic(LIN_Drv_Bus_Recv.Data, LIN_Drv_Bus_Recv.Len))
			{
				LIN_App_Rx_Message(&LIN_Drv_Bus_Recv);
			}
			else
			{
				LIN_Drv_Bus_Err.Bit.Rx_Check_Sum_Err = TRUE;
			}
		}
		else
		{
			if (Recv == Lin_Drv_Lib_Cal_CheckSum_Enhance(Lin_Drv_Lib_Cal_Pid(LIN_Drv_Bus_Recv.id),
					                                     LIN_Drv_Bus_Recv.Data, LIN_Drv_Bus_Recv.Len))
			{
				LIN_App_Rx_Message(&LIN_Drv_Bus_Recv);
			}
			else
			{
				LIN_Drv_Bus_Err.Bit.Rx_Check_Sum_Err = TRUE;
			}
		}
		return;
	}
}

/*******************************************************************************
*函数名      	：LIN_Drv_Init
*函数功能  	：LIN初始化
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Drv_Init(void)
{
	LIN_Drv_Bus_Inactive_Tick_10mS = 0;
	LIN_Drv_Bus_Status = LIN_BUS_WAIT_BREAK;
	LIN_Drv_Bus_Err.Value = 0;
	LIN_Hw_Abs.Hw_Init();
	LIN_Hw_Abs.Hw_Transceiver_Normal();
}

/*******************************************************************************
*函数名      	：LIN_Drv_Get_Bus_Inactive_Tick_10mS
*函数功能  	：获取LIN总线空闲时间  单位：10mS
*函数参数    	：无
*函数返回值	：LIN总线空闲时间
*说明		：无
*******************************************************************************/
INT16U LIN_Drv_Get_Bus_Inactive_Tick_10mS(void)
{
	return LIN_Drv_Bus_Inactive_Tick_10mS;
}

/*******************************************************************************
*函数名      	：LIN_Drv_Periodic_10mS
*函数功能  	：周期处理函数
*函数参数    	：无
*函数返回值	：无
*说明		：无
*******************************************************************************/
void LIN_Drv_Periodic_10mS(void)
{
	if (LIN_Drv_Bus_Inactive_Tick_10mS < INT16U_MAX)
	{
		LIN_Drv_Bus_Inactive_Tick_10mS++;
	}

	if (LIN_Drv_Bus_Inactive_Tick_10mS < LIN_BUS_INACTIVE_ENTRY_SLEEP_10mS_CNT)
	{
		System_Sleep_Clear_Event(LIN_BUS_EVENT);
	}
	else
	{
		System_Sleep_Set_Event(LIN_BUS_EVENT);
	}
}

