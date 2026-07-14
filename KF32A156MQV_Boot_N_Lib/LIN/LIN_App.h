

#ifndef __LIN_APP_H__
#define __LIN_APP_H__

extern void LIN_App_Init(void);
extern void LIN_App_Rx_Message(LIN_BUS_RECV_TYPE* Recv_Msg);
extern void LIN_App_Prepare_Respond( LIN_BUS_SEND_TYPE* Send_Msg, LIN_BUS_RECV_TYPE* Recv_Msg, LIN_BUS_ERR_TYPE Err);
extern void LIN_App_Entry_Sleep(void);
	
#endif /* __LIN_APP_H__ */

