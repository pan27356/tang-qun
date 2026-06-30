
#ifndef __LIN_APP_UPDATE_H__
#define __LIN_APP_UPDATE_H__

extern void LIN_App_Update_Init(void);
extern void LIN_App_Update_Recv_Message(LIN_BUS_RECV_TYPE* Recv_Msg);
extern void LIN_App_Update_Prepare_Respond(LIN_BUS_SEND_TYPE* Send_Msg);
extern void LIN_App_Update_Periodic_1mS(void);

#endif /* __LIN_APP_UPDATE_H__ */
