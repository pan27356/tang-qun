
#ifndef __LIN_HW_DRV_H__
#define __LIN_HW_DRV_H__

extern void LIN_Hw_Drv_Init(void);
extern BOOL LIN_Hw_Drv_Send(INT8U* Buf, INT8U Len);
extern BOOL LIN_Hw_Drv_Is_Sending(void);
extern BOOL LIN_Hw_Drv_Is_Factory_Recovery_Mode(void);

extern void LIN_Hw_Drv_Transceiver_Normal_Mode(void);
extern void LIN_Hw_Drv_Transceiver_LowPow_Mode(void);

#endif /* __LIN_HW_DRV_H__ */
