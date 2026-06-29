

#ifndef __KF32A156MQT_BOOT_APP_SELECT_H__
#define __KF32A156MQT_BOOT_APP_SELECT_H__

extern void KF32A156MQT_Boot_App_Select_Init(void);
extern BOOL KF32A156MQT_Boot_App_Select_Boot(void);
extern BOOL KF32A156MQT_Boot_App_Select_App(void);
extern void KF32A156MQT_Boot_App_Periodic_10mS(void);
extern void KF32A156MQT_Boot_App_Set_Factory_Recovery_Mode(void);
extern BOOL KF32A156MQT_Boot_App_Get_Factory_Recovery_Mode(void);
extern void KF32A156MQT_Boot_App_Clr_Factory_Recovery_CountDown_Flag(void);

#endif /* __KF32A156MQT_BOOT_APP_SELECT_H__ */
