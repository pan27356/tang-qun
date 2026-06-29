#ifndef XSDK_CONFIG_H
#define XSDK_CONFIG_H

#include "../_Config_App_Boot/KF32A156MQT_Boot_App_Config.h"
#include "XSdk_Eep.h"

/*
 * Flash layout (512KB total, 1KB page):
 *   Boot        : 0x00000000 - 0x0000C7FF  (50KB)
 *   App         : 0x0000C800 - 0x0007EFFF  (ceiling 0x7F000)
 *   Boot EEPROM : 0x0007F000 - 0x0007F7FF  (2KB, 1:1 logical 0~2047)
 *   App EEPROM  : 0x0007F800 - 0x0007FFFF  (2KB, App project owns)
 */

#define XSDK_FLASH_TOTAL_SIZE           (512U * 1024U)
#define XSDK_FLASH_PAGE_SIZE            EEP_FLASH_PAGE_SIZE

#define XSDK_APP_PARTITION_END_ADDR     0x0007F000U

#define XSDK_EEP_FLASH_BASE_ADDR        EEP_BOOT_PHYS_BASE
#define XSDK_EEP_FLASH_SIZE             (EEP_BOOT_LOGIC_SIZE + EEP_APP_PHYS_SIZE)
#define XSDK_EEP_FLASH_START_PAGE       EEP_BOOT_START_PAGE
#define XSDK_EEP_DATA_SIZE              EEP_BOOT_LOGIC_SIZE

#define XSDK_FLS_DRV_START_ADDR         0x1FFFD000U
#define XSDK_FLS_DRV_END_ADDR           0x20000000U

#endif /* XSDK_CONFIG_H */
