

#ifndef __SYSTEM_H__
#define __SYSTEM_H__

#include "System_Clock_Init.h"
#include "System_Check_Tout.h"
#include "System_Check_Failed.h"
#include "System_Usart_Calculate_Brgr.h"
#include "System_Tick/System_Tick.h"
#include "System_Sleep.h"
#include "System_Flash.h"
#include "System_Bkp.h"
#include "System_Crc.h"
#include "System_Running.h"
#include "System_WatchDog.h"
#include "System_Init.h"

#define System_Reset()	asm("reset")

extern void System_Sleep_Safety(void);


#endif /* __SYSTEM_H__ */
