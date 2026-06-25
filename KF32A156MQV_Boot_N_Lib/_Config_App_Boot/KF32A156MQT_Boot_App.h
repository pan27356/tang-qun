
#ifndef __KF32A156MQT_BOOT_APP_H__
#define __KF32A156MQT_BOOT_APP_H__

typedef enum
{
	BOOT_MODE = 0,			// Boot模式
	APP_MODE  = 1,			// App模式

}BOOT_APP_MODE;
	
typedef enum
{
	BOOT_MAJOR_VERSION = 0,	// Boot模式主版本号
	BOOT_MINOR_VERSION    ,	// Boot模式次版本号
	APP_MAJOR_VERSION     ,	// App模式主版本号
	APP_MINOR_VERSION		// App模式次版本号
	
}VERSION_SEL;

#include "KF32A156MQT_Boot_App_Config.h"
#include "KF32A156MQT_Boot_App_Function.h"
#include "KF32A156MQT_Boot_App_Select.h"


#endif /* __KF32A156MQT_BOOT_APP_H__ */
