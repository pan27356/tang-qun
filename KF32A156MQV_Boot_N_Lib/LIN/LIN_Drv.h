

#ifndef __LIN_DRV_H__
#define __LIN_DRV_H__

extern void LIN_Drv_Init(void);
extern void LIN_Drv_Rx_Frame_Err_Irq_Handler(void);
extern void LIN_Drv_Rx_Overflow_Err_Irq_Handler(void);
extern void LIN_Drv_Rx_Irq_Handler(BOOL IsBreak, INT8U Recv);
extern void LIN_Drv_Periodic_10mS(void);
extern INT16U LIN_Drv_Get_Bus_Inactive_Tick_10mS(void);


#endif /* __LIN_DRV_H__ */
