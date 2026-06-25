
#ifndef __SYSTEM_CLOCL_INIT_H__
#define __SYSTEM_CLOCL_INIT_H__

extern INT32U SystemCoreClock 	 ;	// 系统内核时钟频率
extern INT32U SystemHiFreqClock  ;	// 系统高频时钟频率
extern INT32U SystemLowFreqClock ;	// 系统低频时钟频率


extern void System_Clock_Init(void);


#endif /* __SYSTEM_CLOCL_INIT_H__ */
