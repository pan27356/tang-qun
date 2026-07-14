
#ifndef __SYSTEM_SLEEP_H__
#define __SYSTEM_SLEEP_H__

typedef enum
{
	RUNNING_TOUT_EVENT = 0,		// 正常运行时间超时休眠事件，未超时前不能休眠
	LIN_BUS_EVENT,				// LIN 总线事件
	VALVE_PUMP_CTRL_EVENT,		// 腰托的按摩休眠事件


}SYSTEM_SLEEP_EVENT;


extern void System_Sleep_Init(void);
extern void System_Sleep_Periodic_100mS(void);
extern void System_Sleep_Set_Event(SYSTEM_SLEEP_EVENT Event);
extern void System_Sleep_Clear_Event(SYSTEM_SLEEP_EVENT Event);


#endif /* __SYSTEM_SLEEP_H__ */
