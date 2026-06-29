#ifndef XSDK_EEP_H
#define XSDK_EEP_H

/*
 * Boot EEPROM: 1:1 mapping, simple read-modify-erase-write.
 *
 * Physical 0x7F000 ~ 0x7F7FF (2KB, page 508~509) -> Boot Eep_Read/Write
 * Physical 0x7F800 ~ 0x7FFFF (2KB, page 510~511) -> App EEPROM (Boot must not write)
 */

#define EEP_FLASH_PAGE_SIZE         1024U

#define EEP_BOOT_PHYS_BASE          0x0007F000U
#define EEP_BOOT_LOGIC_SIZE         2048U
#define EEP_BOOT_START_PAGE         (EEP_BOOT_PHYS_BASE / EEP_FLASH_PAGE_SIZE)

#define EEP_APP_PHYS_BASE           0x0007F800U
#define EEP_APP_PHYS_SIZE           2048U

#define EEP_RESULT_OK               0U
#define EEP_RESULT_FAIL             1U

#endif /* XSDK_EEP_H */
