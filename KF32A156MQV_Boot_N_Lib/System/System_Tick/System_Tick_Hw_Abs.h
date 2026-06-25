
#ifndef __SYSTEM_TICK_HW_ABS_H__
#define __SYSTEM_TICK_HW_ABS_H__


typedef struct
{
	void(*Hw_Init)(void);			// 硬件初始化
	void(*Drv_Irq_Handler)(void);	// 中断处理

}SYSTEM_TICK_HW_ABS;


extern const SYSTEM_TICK_HW_ABS System_Tick_Abs;


#endif /* __SYSTEM_TICK_HW_ABS_H__ */
