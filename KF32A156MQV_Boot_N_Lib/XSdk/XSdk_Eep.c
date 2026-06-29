#include "../../EHY26_MAS_0618_Boot/XSdk_api.h"
#include "../include.h"
#include "XSdk_Eep.h"

/*============================================================================
 * Internal helpers
 *============================================================================*/

static uint8 Eep_CheckBootRange(uint32 address, uint32 len)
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

static uint8 Eep_AddrInZone(uint32 addr, uint32 len, uint32 zoneOff, uint32 zoneSize)
{
    uint32 end;

    if (len == 0U)
    {
        return 0U;
    }

    if (addr < zoneOff)
    {
        return 0U;
    }

    if (addr >= (zoneOff + zoneSize))
    {
        return 0U;
    }

    end = addr + len;
    if ((end < addr) || (end > (zoneOff + zoneSize)))
    {
        return 0U;
    }

    return 1U;
}

static uint8 Eep_IsBootPage(uint16 page)
{
    if (page < EEP_BOOT_START_PAGE)
    {
        return 0U;
    }

    if (page >= (EEP_BOOT_START_PAGE + EEP_BOOT_PAGE_COUNT))
    {
        return 0U;
    }

    return 1U;
}

static uint8 Eep_ErasePages(uint16 startPage, uint16 pageCount)
{
    uint16 i;

    for (i = 0U; i < pageCount; i++)
    {
        if (!Eep_IsBootPage((uint16)(startPage + i)))
        {
            return EEP_RESULT_FAIL;
        }

        System_WatchDog_Free();

        if (CMD_SUCCESS != System_Flash_Erase_Page((INT16U)(startPage + i), 1U))
        {
            return EEP_RESULT_FAIL;
        }
    }

    return EEP_RESULT_OK;
}

/*
 * Write bytes to already-erased flash.
 * Length is rounded up to 8-byte alignment inside System_Flash_Write_8NByte.
 */
static uint8 Eep_ProgramBytes(INT32U physAddr, const uint8 *src, uint32 len)
{
    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Write_8NByte(physAddr, len, (INT8U *)src))
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

/*
 * Update one flash page:
 *   read page -> patch bytes -> erase page -> program full page
 */
static uint8 Eep_UpdatePage(uint16 page, uint32 pageOffset, const uint8 *src, uint32 len)
{
    uint8 pageBuf[EEP_FLASH_PAGE_SIZE];
    INT32U physAddr;
    uint32 i;

    if (!Eep_IsBootPage(page))
    {
        return EEP_RESULT_FAIL;
    }

    if ((pageOffset + len) > EEP_FLASH_PAGE_SIZE)
    {
        return EEP_RESULT_FAIL;
    }

    physAddr = (INT32U)page * EEP_FLASH_PAGE_SIZE;

    System_Flash_Read_INT8U(physAddr, EEP_FLASH_PAGE_SIZE, pageBuf);

    for (i = 0U; i < len; i++)
    {
        pageBuf[pageOffset + i] = src[i];
    }

    if (Eep_ErasePages(page, 1U) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    if (Eep_ProgramBytes(physAddr, pageBuf, EEP_FLASH_PAGE_SIZE) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

static uint8 Eep_BootWrite(uint32 logicAddr, const uint8 *src, uint32 len)
{
    uint32 remain;
    uint32 offset;
    INT32U physAddr;
    uint16 page;
    uint32 pageOffset;
    uint32 chunk;

    remain = len;
    offset = 0U;

    while (remain > 0U)
    {
        physAddr   = EEP_BOOT_PHYS_BASE + logicAddr + offset;
        page       = (uint16)(physAddr / EEP_FLASH_PAGE_SIZE);
        pageOffset = physAddr % EEP_FLASH_PAGE_SIZE;
        chunk      = EEP_FLASH_PAGE_SIZE - pageOffset;

        if (chunk > remain)
        {
            chunk = remain;
        }

        if (Eep_UpdatePage(page, pageOffset, &src[offset], chunk) != EEP_RESULT_OK)
        {
            return EEP_RESULT_FAIL;
        }

        offset += chunk;
        remain -= chunk;
    }

    return EEP_RESULT_OK;
}

/*============================================================================
 * SDK EEPROM interfaces (Boot zone only, 1:1 mapping)
 *============================================================================*/

uint8 Eep_Read(uint32 address, uint8 *destination, uint32 len)
{
    if ((destination == NULL) || (Eep_CheckBootRange(address, len) != EEP_RESULT_OK))
    {
        return EEP_RESULT_FAIL;
    }

    System_Flash_Read_INT8U(EEP_BOOT_PHYS_BASE + address, len, destination);
    return EEP_RESULT_OK;
}

uint8 Eep_Write(uint32 address, const uint8 *source, uint32 len)
{
    if ((source == NULL) || (Eep_CheckBootRange(address, len) != EEP_RESULT_OK))
    {
        return EEP_RESULT_FAIL;
    }

    return Eep_BootWrite(address, source, len);
}

/*
 * Erase Boot EEPROM range.
 * Erased bytes read as 0xFF.
 */
uint8 Eep_Erase(uint32 address, uint32 len)
{
    INT32U absStart;
    INT32U absEnd;
    uint16 startPage;
    uint16 pageCount;
    uint16 i;
    uint8 pageBuf[EEP_FLASH_PAGE_SIZE];
    uint32 pageBase;
    uint32 copyLen;

    if (Eep_CheckBootRange(address, len) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    absStart  = EEP_BOOT_PHYS_BASE + address;
    absEnd    = EEP_BOOT_PHYS_BASE + address + len - 1U;
    startPage = (uint16)(absStart / EEP_FLASH_PAGE_SIZE);
    pageCount = (uint16)((absEnd / EEP_FLASH_PAGE_SIZE) - startPage + 1U);

    for (i = 0U; i < pageCount; i++)
    {
        uint16 page = (uint16)(startPage + i);
        uint32 eraseOff;
        uint32 eraseLen;

        if (!Eep_IsBootPage(page))
        {
            return EEP_RESULT_FAIL;
        }

        pageBase = (uint32)page * EEP_FLASH_PAGE_SIZE;

        if (pageCount == 1U)
        {
            eraseOff = address % EEP_FLASH_PAGE_SIZE;
            eraseLen = len;
        }
        else if (i == 0U)
        {
            eraseOff = absStart % EEP_FLASH_PAGE_SIZE;
            eraseLen = EEP_FLASH_PAGE_SIZE - eraseOff;
        }
        else if (i == (pageCount - 1U))
        {
            eraseOff = 0U;
            eraseLen = (absEnd % EEP_FLASH_PAGE_SIZE) + 1U;
        }
        else
        {
            eraseOff = 0U;
            eraseLen = EEP_FLASH_PAGE_SIZE;
        }

        System_Flash_Read_INT8U(pageBase, EEP_FLASH_PAGE_SIZE, pageBuf);

        for (copyLen = 0U; copyLen < eraseLen; copyLen++)
        {
            pageBuf[eraseOff + copyLen] = 0xFFU;
        }

        if (Eep_ErasePages(page, 1U) != EEP_RESULT_OK)
        {
            return EEP_RESULT_FAIL;
        }

        if (Eep_ProgramBytes(pageBase, pageBuf, EEP_FLASH_PAGE_SIZE) != EEP_RESULT_OK)
        {
            return EEP_RESULT_FAIL;
        }
    }

    return EEP_RESULT_OK;
}

uint8 Eep_RecoverEccFault(uint32 errorAddress)
{
    uint32 absAddr;
    uint16 page;
    uint32 pageOffset;
    uint8 pageBuf[EEP_FLASH_PAGE_SIZE];
    INT32U physAddr;
    uint32 i;

    if (errorAddress >= EEP_BOOT_LOGIC_SIZE)
    {
        return EEP_RESULT_FAIL;
    }

    absAddr    = EEP_BOOT_PHYS_BASE + errorAddress;
    page       = (uint16)(absAddr / EEP_FLASH_PAGE_SIZE);
    pageOffset = absAddr % EEP_FLASH_PAGE_SIZE;
    physAddr   = (INT32U)page * EEP_FLASH_PAGE_SIZE;

    System_Flash_Read_INT8U(physAddr, EEP_FLASH_PAGE_SIZE, pageBuf);

    for (i = pageOffset; i < EEP_FLASH_PAGE_SIZE; i++)
    {
        pageBuf[i] = 0xFFU;
    }

    if (Eep_ErasePages(page, 1U) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    if (Eep_ProgramBytes(physAddr, pageBuf, EEP_FLASH_PAGE_SIZE) != EEP_RESULT_OK)
    {
        return EEP_RESULT_FAIL;
    }

    return EEP_RESULT_OK;
}

/*============================================================================
 * Crypto NVM (optional, stored in reserved 1KB page, page 511)
 * Boot Eep_* does not touch App EEPROM or reserved area.
 *============================================================================*/

#define EEP_CRYPTO_LOGIC_SIZE       512U

void Crypto_NVM_Init(void)
{
}

uint8 Crypto_NVM_Read(uint32 address, uint8 *destination, uint32 len)
{
    if ((destination == NULL) ||
        !Eep_AddrInZone(address, len, 0U, EEP_CRYPTO_LOGIC_SIZE))
    {
        return EEP_RESULT_FAIL;
    }

    System_Flash_Read_INT8U(EEP_RESERVED_PHYS_BASE + address, len, destination);
    return EEP_RESULT_OK;
}

uint8 Crypto_NVM_Write(uint32 address, const uint8 *source, uint32 len)
{
    /* Implement with same page RMW if Boot needs to write crypto keys. */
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
    return EEP_RESERVED_PHYS_BASE;
}

uint32 Crypto_GetRootKeyComponent2Addr(void)
{
    return EEP_RESERVED_PHYS_BASE + 256U;
}
