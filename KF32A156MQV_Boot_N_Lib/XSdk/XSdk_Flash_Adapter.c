#include "../../EHY26_MAS_0618_Boot/XSdk_api.h"
#include "../include.h"
#include "XSdk_Config.h"

#define XSDK_RESULT_OK      0U
#define XSDK_RESULT_FAILED  1U

static uint8 XSdk_IsAppFlashRange(uint32 address, uint32 len)
{
    uint32 endAddr;

    if (len == 0U)
    {
        return XSDK_RESULT_FAILED;
    }

    if (address < ApplicationAddress)
    {
        return XSDK_RESULT_FAILED;
    }

    if (address >= XSDK_EEP_FLASH_BASE_ADDR)
    {
        return XSDK_RESULT_FAILED;
    }

    endAddr = address + len;
    if ((endAddr < address) || (endAddr > g_imageZoneInfo.appEndAddr))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

uint8 Fls_Read(uint32 address, uint8 *destination, uint32 len)
{
    uint32 i;

    if ((destination == NULL) || (XSdk_IsAppFlashRange(address, len) != XSDK_RESULT_OK))
    {
        return XSDK_RESULT_FAILED;
    }

    for (i = 0U; i < len; i++)
    {
        destination[i] = *(volatile uint8 *)(address + i);
    }

    return XSDK_RESULT_OK;
}

uint8 Fls_Erase(uint32 address, uint32 len)
{
    uint32 endAddr;
    uint16 startPage;
    uint16 pageCount;

    if (XSdk_IsAppFlashRange(address, len) != XSDK_RESULT_OK)
    {
        return XSDK_RESULT_FAILED;
    }

    endAddr = address + len - 1U;
    startPage = (uint16)(address / XSDK_FLASH_PAGE_SIZE);
    pageCount = (uint16)((endAddr / XSDK_FLASH_PAGE_SIZE) - startPage + 1U);

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Erase_Page(startPage, pageCount))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

uint8 Fls_Write(uint32 address, const uint8 *source, uint32 len)
{
    if ((source == NULL) || (XSdk_IsAppFlashRange(address, len) != XSDK_RESULT_OK))
    {
        return XSDK_RESULT_FAILED;
    }

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Write_8NByte(address, len, (INT8U *)source))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

uint8 Ram_Write(uint32 address, const uint8 *source, uint32 len)
{
    uint32 i;

    if ((source == NULL) || (len == 0U))
    {
        return XSDK_RESULT_FAILED;
    }

    if ((address < XSDK_FLS_DRV_START_ADDR) || ((address + len) > XSDK_FLS_DRV_END_ADDR))
    {
        return XSDK_RESULT_FAILED;
    }

    for (i = 0U; i < len; i++)
    {
        *(volatile uint8 *)(address + i) = source[i];
    }

    return XSDK_RESULT_OK;
}
