#ifndef XSDK_CONFIG_H
#define XSDK_CONFIG_H

#include "../_Config_App_Boot/KF32A156MQT_Boot_App_Config.h"

/*
 * Flash layout (512KB total, 1KB page):
 *   Boot      : 0x00000000 - 0x0000C7FF  (50KB, page 0-49)
 *   Boot/App  : 0x00007800              (page 30, boot/app select flag)
 *   App       : 0x0000C800 - 0x0007EFFF  (partition ceiling 0x7F000)
 *   Pseudo-EEP: 0x0007F000 - 0x0007FFFF  (4KB, page 508-511)
 *
 * appEndAddr in g_imageZoneInfo is the partition ceiling address, not the
 * current application binary size.
 */

#define XSDK_FLASH_TOTAL_SIZE           (512U * 1024U)
#define XSDK_FLASH_PAGE_SIZE            1024U

#define XSDK_APP_PARTITION_END_ADDR     0x0007F000U

#define XSDK_EEP_FLASH_BASE_ADDR        0x0007F000U
#define XSDK_EEP_FLASH_SIZE             4096U
#define XSDK_EEP_FLASH_START_PAGE       (XSDK_EEP_FLASH_BASE_ADDR / XSDK_FLASH_PAGE_SIZE)

/* General EEPROM data used by UDS DID / reprogram counters (F0F1, F0F3, etc.) */
#define XSDK_EEP_DATA_SIZE              3072U

/* Crypto key NVM at the tail of pseudo-EEPROM */
#define XSDK_CRYPTO_NVM_OFFSET          0x00000C00U
#define XSDK_CRYPTO_NVM_SIZE            1024U

#define XSDK_CRYPTO_ROOT_KEY_COMP1_OFF  0x00000000U
#define XSDK_CRYPTO_ROOT_KEY_COMP2_OFF  0x00000200U

#define XSDK_FLS_DRV_START_ADDR         0x1FFFD000U
#define XSDK_FLS_DRV_END_ADDR           0x20000000U

#endif /* XSDK_CONFIG_H */
