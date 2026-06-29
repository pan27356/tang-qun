
#ifndef __LIN_H__
#define __LIN_H__

#define LIN_BUS_IDLE  LIN_BUS_WAIT_BREAK


typedef enum
{
	CLASSIC,				// 经典校验
	ENHANCE					// 增强校验
}LIN_CHECKSUM_TYPE;

typedef enum
{
	RECV,					// 接收
	SEND					// 发送
}LIN_TRANSFER_TYPE;

typedef enum
{
	LIN_BUS_WAIT_BREAK,		// 等待Break信号
	LIN_BUS_WAIT_SYNC,		// 等待接收同步信号
	LIN_BUS_WAIT_PID,		// 等待接收PID
	LIN_BUS_WAIT_DATA,		// 等待接收数据
	LIN_BUS_WAIT_CHECKSUM,	// 等待接收校验和
	LIN_BUS_SENDING_DATA,	// 正在发送数据

}LIN_BUS_STATUS;

typedef union
{
	INT8U Value;

	struct
	{
		INT8U Reset						:	1;	// 重置 ------------ 优先级最低
		INT8U Rx_Overflow_Err     		:	1;	// 接收过载错误
		INT8U Rx_Sync_Err				:	1;	// 接收同步段错误
		INT8U Tx_ReadBack_Err			:	1;	// 发送时读回值错误
		INT8U Rx_Check_Sum_Err			:	1;	// 接收校验和错误
		INT8U Rx_ByteField_Framing_Err	:	1;	// 字节字段帧错误
		INT8U Rx_Pid_Check_Err			:	1;	// 接收PID校验错误 -- 优先级最高
	}Bit;

}LIN_BUS_ERR_TYPE;

typedef struct
{
	INT8U Data[8];						// 接收到的数据
	INT8U id;							// ID
	INT8U Len;							// 数据长度
	LIN_CHECKSUM_TYPE CheckSumType;		// 校验类型

}LIN_BUS_RECV_TYPE;

typedef struct
{
	INT8U Data[10];		// 发送数据缓冲区
	INT8U Len;			// 发送数据长度

}LIN_BUS_SEND_TYPE;

typedef struct
{
	INT8U id;						// ID
	INT8U Len;						// 数据长度
	LIN_TRANSFER_TYPE TransfDir;	// 传输方向
	LIN_CHECKSUM_TYPE ChkSumType;	// 校验类型

}LIN_MESSAGE_TYPE;

#include "LIN_App_Diagnosis.h"
#include "LIN_App.h"
#include "LIN_App_Msg_Tbl.h"
#include "LIN_App_Update.h"
#include "LIN_Drv.h"
#include "LIN_Drv_Lib.h"
#include "LIN_Hw_Abs.h"
#include "LIN_Hw_Drv.h"

#endif /* __LIN_H__ */
