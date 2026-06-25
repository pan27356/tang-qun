
#ifndef __SYSTEM_BKP_H__
#define __SYSTEM_BKP_H__


extern void System_Bkp_DeInit(void);
extern void System_Bkp_PowerUp(void);
extern void System_Bkp_Save(void);
extern void System_Bkp_Recovery(void);
extern BOOL System_Bkp_App_Running_Is_Fault(void);


#endif /* __BKP_H__ */
