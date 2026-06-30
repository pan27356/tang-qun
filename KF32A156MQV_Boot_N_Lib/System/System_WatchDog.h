

#ifndef __SYSTEM_WATCHDOG_H__
#define __SYSTEM_WATCHDOG_H__

extern void System_WatchDog_Init(void);
extern void System_WatchDog_Enable(void);
extern void System_WatchDog_Disable(void);
extern void System_WatchDog_Free(void);
extern void System_WatchDog_StartUp(void);

#endif /* __SYSTEM_WATCHDOG_H__ */
