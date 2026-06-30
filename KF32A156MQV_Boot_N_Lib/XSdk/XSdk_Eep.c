#include "../../EHY26_MAS_0618_Boot/XSdk_api.h"
#include "../include.h"
#include "XSdk_Eep.h"

/*============================================================================
 * Boot-only EEPROM: 1KB @ 0x7F000, page 508, 1:1 logical mapping
 * Flow: read page -> patch -> erase page -> Write_8NByte(full page)
 *============================================================================*/

static uint8 Eep_CheckRange(uint32 address, uint32 len)
{
    uint32 end;

    if (len == 0U)
    {
        return EEP_RESULT_FAIL;
    }

    if (address >= EEP_BOOT_LOGIC_SIZE)
    {
        return EEP_RESULT_FAIL;
    }

    end = address + len;
    if ((end < address) || (end > EEP_BOOT_LOGIC_SIZE))
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

static uint8 Eep_ErasePage508(void)
{
    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Erase_Page((INT16U)EEP_BOOT_START_PAGE, 1U))
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

static uint8 Eep_ProgramPage(const uint8 *pageBuf)
{
    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Write_8NByte(EEP_BOOT_PHYS_BASE,
                                                  EEP_FLASH_PAGE_SIZE,
                                                  (INT8U *)pageBuf))
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

static uint8 Eep_UpdateBytes(uint32 address, const uint8 *src, uint32 len)
{
    uint8 pageBuf[EEP_FLASH_PAGE_SIZE];
    uint32 i;

    if ((src == NULL) || (Eep_CheckRange(address, len) != EEP_RESULT_OK))
    {
        return EEP_RESULT_FAIL;
    }

    System_Flash_Read_INT8U(EEP_BOOT_PHYS_BASE, EEP_FLASH_PAGE_SIZE, pageBuf);

    for (i = 0U; i < len; i++)
    {
        pageBuf[address + i] = src[i];
    }

    if (Eep_ErasePage508() != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    if (Eep_ProgramPage(pageBuf) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

uint8 Eep_Read(uint32 address, uint8 *destination, uint32 len)
{
    if ((destination == NULL) || (Eep_CheckRange(address, len) != EEP_RESULT_OK))
    {
        return EEP_RESULT_FAIL;
    }

    System_Flash_Read_INT8U(EEP_BOOT_PHYS_BASE + address, len, destination);
    return EEP_RESULT_OK;
}

uint8 Eep_Write(uint32 address, const uint8 *source, uint32 len)
{
    if ((source == NULL) || (Eep_CheckRange(address, len) != EEP_RESULT_OK))
    {
        return EEP_RESULT_FAIL;
    }

    if ((address == 0U) && (len == EEP_BOOT_LOGIC_SIZE))
    {
        if (Eep_ErasePage508() != EEP_RESULT_OK)
        {
            return EEP_RESULT_FAIL;
        }

        return Eep_ProgramPage(source);
    }

    return Eep_UpdateBytes(address, source, len);
}

uint8 Eep_Erase(uint32 address, uint32 len)
{
    uint8 pageBuf[EEP_FLASH_PAGE_SIZE];
    uint32 i;

    if (Eep_CheckRange(address, len) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    System_Flash_Read_INT8U(EEP_BOOT_PHYS_BASE, EEP_FLASH_PAGE_SIZE, pageBuf);

    for (i = 0U; i < len; i++)
    {
        pageBuf[address + i] = 0xFFU;
    }

    if (Eep_ErasePage508() != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    if (Eep_ProgramPage(pageBuf) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

uint8 Eep_RecoverEccFault(uint32 errorAddress)
{
    uint8 pageBuf[EEP_FLASH_PAGE_SIZE];
    uint32 i;

    if (errorAddress >= EEP_BOOT_LOGIC_SIZE)
    {
        return EEP_RESULT_FAIL;
    }

    System_Flash_Read_INT8U(EEP_BOOT_PHYS_BASE, EEP_FLASH_PAGE_SIZE, pageBuf);

    for (i = errorAddress; i < EEP_BOOT_LOGIC_SIZE; i++)
    {
        pageBuf[i] = 0xFFU;
    }

    if (Eep_ErasePage508() != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    if (Eep_ProgramPage(pageBuf) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

/* SDK link stubs: replace if security / Crypto NVM is enabled */
void Crypto_NVM_Init(void)
{
}

uint8 Crypto_NVM_Read(uint32 address, uint8 *destination, uint32 len)
{
    (void)address;
    (void)destination;
    (void)len;
    return EEP_RESULT_FAIL;
}

uint8 Crypto_NVM_Write(uint32 address, const uint8 *source, uint32 len)
{
    (void)address;
    (void)source;
    (void)len;
    return EEP_RESULT_FAIL;
}

uint8 Crypto_NVM_Erase(uint32 address, uint32 len)
{
    (void)address;
    (void)len;
    return EEP_RESULT_FAIL;
}

uint32 Crypto_GetRootKeyComponent1Addr(void)
{
    return 0U;
}

uint32 Crypto_GetRootKeyComponent2Addr(void)
{
    return 0U;
}
