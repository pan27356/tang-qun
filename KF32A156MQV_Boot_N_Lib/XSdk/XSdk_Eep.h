#ifndef XSDK_EEP_H
#define XSDK_EEP_H

/*
 * Pseudo-EEPROM at tail of main flash (4KB total, page 508~511):
 *
 *   Boot EEPROM : 0x7F000 ~ 0x7F3FF  1KB  page 508   logical 0~1023  (1:1)
 *   App EEPROM  : 0x7F400 ~ 0x7FBFF  2KB  page 509~510 logical 0~2047 (App project)
 *   Reserved    : 0x7FC00 ~ 0x7FFFF  1KB  page 511   spare / Crypto NVM
 */

#define EEP_FLASH_PAGE_SIZE         1024U

#define EEP_BOOT_PHYS_BASE          0x0007F000U
#define EEP_BOOT_LOGIC_SIZE         1024U
#define EEP_BOOT_PHYS_SIZE          1024U
#define EEP_BOOT_START_PAGE         (EEP_BOOT_PHYS_BASE / EEP_FLASH_PAGE_SIZE)
#define EEP_BOOT_PAGE_COUNT         (EEP_BOOT_PHYS_SIZE / EEP_FLASH_PAGE_SIZE)

#define EEP_APP_PHYS_BASE           0x0007F400U
#define EEP_APP_LOGIC_SIZE          2048U
#define EEP_APP_PHYS_SIZE           2048U
#define EEP_APP_START_PAGE          (EEP_APP_PHYS_BASE / EEP_FLASH_PAGE_SIZE)
#define EEP_APP_PAGE_COUNT          (EEP_APP_PHYS_SIZE / EEP_FLASH_PAGE_SIZE)

#define EEP_RESERVED_PHYS_BASE      0x0007FC00U
#define EEP_RESERVED_PHYS_SIZE      1024U

#define EEP_PSEUDO_TOTAL_SIZE       4096U

#define EEP_RESULT_OK               0U
#define EEP_RESULT_FAIL             1U

#endif /* XSDK_EEP_H */
