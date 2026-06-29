#ifndef XSDK_EEP_H
#define XSDK_EEP_H

/*
 * Boot-only pseudo-EEPROM (1:1 mapping)
 *
 * Physical : 0x7F000 ~ 0x7F3FF  (1KB, flash page 508)
 * Logical  : 0 ~ 1023
 *
 * App EEPROM is not managed here. App project defines its own region.
 */

#define EEP_FLASH_PAGE_SIZE         1024U

#define EEP_BOOT_PHYS_BASE          0x0007F000U
#define EEP_BOOT_LOGIC_SIZE         1024U
#define EEP_BOOT_START_PAGE         (EEP_BOOT_PHYS_BASE / EEP_FLASH_PAGE_SIZE)

#define EEP_RESULT_OK               0U
#define EEP_RESULT_FAIL             1U

#endif /* XSDK_EEP_H */
