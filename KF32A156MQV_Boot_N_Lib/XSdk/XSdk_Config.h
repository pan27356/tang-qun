#ifndef XSDK_CONFIG_H
#define XSDK_CONFIG_H

#include "../_Config_App_Boot/KF32A156MQT_Boot_App_Config.h"
#include "XSdk_Eep.h"

/*
 * Flash layout (512KB total, 1KB page):
 *   Boot code     : 0x00000000 - 0x0000C7FF  (50KB)
 *   App code      : 0x0000C800 - 0x0007EFFF  (ceiling 0x7F000)
 *   Boot EEPROM   : 0x0007F000 - 0x0007F3FF  (1KB, page 508)
 *   App EEPROM    : 0x0007F400 - 0x0007FBFF  (2KB, page 509~510)
 *   Reserved      : 0x0007FC00 - 0x0007FFFF  (1KB, page 511)
 */

#define XSDK_FLASH_TOTAL_SIZE           (512U * 1024U)
#define XSDK_FLASH_PAGE_SIZE            EEP_FLASH_PAGE_SIZE

#define XSDK_APP_PARTITION_END_ADDR     0x0007F000U

#define XSDK_EEP_FLASH_BASE_ADDR        EEP_BOOT_PHYS_BASE
#define XSDK_EEP_FLASH_SIZE             EEP_PSEUDO_TOTAL_SIZE
#define XSDK_EEP_FLASH_START_PAGE       EEP_BOOT_START_PAGE
#define XSDK_EEP_DATA_SIZE              EEP_BOOT_LOGIC_SIZE

#define XSDK_FLS_DRV_START_ADDR         0x1FFFD000U
#define XSDK_FLS_DRV_END_ADDR           0x20000000U

#endif /* XSDK_CONFIG_H */
