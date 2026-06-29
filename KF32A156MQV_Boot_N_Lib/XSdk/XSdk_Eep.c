#include "../../EHY26_MAS_0618_Boot/XSdk_api.h"
#include "../include.h"
#include "XSdk_Config.h"

#define XSDK_RESULT_OK      0U
#define XSDK_RESULT_FAILED  1U

static uint8 XSdk_Eep_CheckDataRange(uint32 address, uint32 len)
{
    uint32 endAddr;

    if (len == 0U)
    {
        return XSDK_RESULT_FAILED;
    }

    if (address >= XSDK_EEP_DATA_SIZE)
    {
        return XSDK_RESULT_FAILED;
    }

    endAddr = address + len;
    if ((endAddr < address) || (endAddr > XSDK_EEP_DATA_SIZE))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

static uint8 XSdk_CryptoNvm_CheckRange(uint32 address, uint32 len)
{
    uint32 endAddr;

    if (len == 0U)
    {
        return XSDK_RESULT_FAILED;
    }

    if (address >= XSDK_CRYPTO_NVM_SIZE)
    {
        return XSDK_RESULT_FAILED;
    }

    endAddr = address + len;
    if ((endAddr < address) || (endAddr > XSDK_CRYPTO_NVM_SIZE))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

static void XSdk_PackPageBuffer(const uint8 *byteBuf, INT32U *wordBuf)
{
    uint32 i;

    for (i = 0U; i < (XSDK_FLASH_PAGE_SIZE / 4U); i++)
    {
        wordBuf[i] = (INT32U)byteBuf[(i * 4U)]
                   | ((INT32U)byteBuf[(i * 4U) + 1U] << 8)
                   | ((INT32U)byteBuf[(i * 4U) + 2U] << 16)
                   | ((INT32U)byteBuf[(i * 4U) + 3U] << 24);
    }
}

static uint8 XSdk_FlashPageUpdate(uint16 page, uint32 pageOffset, const uint8 *src, uint32 len)
{
    static INT32U pageWordBuf[XSDK_FLASH_PAGE_SIZE / 4U];
    uint8 pageByteBuf[XSDK_FLASH_PAGE_SIZE];
    uint32 i;

    if ((pageOffset + len) > XSDK_FLASH_PAGE_SIZE)
    {
        return XSDK_RESULT_FAILED;
    }

    System_Flash_Read_INT8U((INT32U)page * XSDK_FLASH_PAGE_SIZE, XSDK_FLASH_PAGE_SIZE, pageByteBuf);

    for (i = 0U; i < len; i++)
    {
        pageByteBuf[pageOffset + i] = src[i];
    }

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Erase_Page(page, 1U))
    {
        return XSDK_RESULT_FAILED;
    }

    XSdk_PackPageBuffer(pageByteBuf, pageWordBuf);

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Write_Page(page, 1U, pageWordBuf))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

static uint8 XSdk_FlashRegionWrite(uint32 flashBase, uint32 regionSize,
                                   uint32 address, const uint8 *source, uint32 len)
{
    uint32 remain;
    uint32 offset;
    uint32 absAddr;
    uint16 page;
    uint32 pageOffset;
    uint32 chunk;

    if ((source == NULL) || (len == 0U))
    {
        return XSDK_RESULT_FAILED;
    }

    if ((address >= regionSize) || ((address + len) > regionSize))
    {
        return XSDK_RESULT_FAILED;
    }

    remain = len;
    offset = 0U;

    while (remain > 0U)
    {
        absAddr = flashBase + address + offset;
        page = (uint16)(absAddr / XSDK_FLASH_PAGE_SIZE);
        pageOffset = absAddr % XSDK_FLASH_PAGE_SIZE;
        chunk = XSDK_FLASH_PAGE_SIZE - pageOffset;

        if (chunk > remain)
        {
            chunk = remain;
        }

        if (XSdk_FlashPageUpdate(page, pageOffset, &source[offset], chunk) != XSDK_RESULT_OK)
        {
            return XSDK_RESULT_FAILED;
        }

        offset += chunk;
        remain -= chunk;
    }

    return XSDK_RESULT_OK;
}

static uint8 XSdk_FlashRegionRead(uint32 flashBase, uint32 regionSize,
                                  uint32 address, uint8 *destination, uint32 len)
{
    if ((destination == NULL) || (len == 0U))
    {
        return XSDK_RESULT_FAILED;
    }

    if ((address >= regionSize) || ((address + len) > regionSize))
    {
        return XSDK_RESULT_FAILED;
    }

    System_Flash_Read_INT8U(flashBase + address, len, destination);
    return XSDK_RESULT_OK;
}

static uint8 XSdk_FlashRegionErase(uint32 flashBase, uint32 regionSize, uint32 address, uint32 len)
{
    uint32 endAddr;
    uint32 absStart;
    uint32 absEnd;
    uint16 startPage;
    uint16 pageCount;

    if (len == 0U)
    {
        return XSDK_RESULT_FAILED;
    }

    if ((address >= regionSize) || ((address + len) > regionSize))
    {
        return XSDK_RESULT_FAILED;
    }

    absStart = flashBase + address;
    endAddr = address + len;
    absEnd = flashBase + endAddr - 1U;

    startPage = (uint16)(absStart / XSDK_FLASH_PAGE_SIZE);
    pageCount = (uint16)((absEnd / XSDK_FLASH_PAGE_SIZE) - startPage + 1U);

    if ((startPage < XSDK_EEP_FLASH_START_PAGE) ||
        ((startPage + pageCount) > (XSDK_EEP_FLASH_START_PAGE + (XSDK_EEP_FLASH_SIZE / XSDK_FLASH_PAGE_SIZE))))
    {
        return XSDK_RESULT_FAILED;
    }

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Erase_Page(startPage, pageCount))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}

void Crypto_NVM_Init(void)
{
    /* Flash-emulated NVM needs no extra hardware init. */
}

uint8 Eep_Read(uint32 address, uint8 *destination, uint32 len)
{
    if (XSdk_Eep_CheckDataRange(address, len) != XSDK_RESULT_OK)
    {
        return XSDK_RESULT_FAILED;
    }

    return XSdk_FlashRegionRead(XSDK_EEP_FLASH_BASE_ADDR, XSDK_EEP_DATA_SIZE,
                                address, destination, len);
}

uint8 Eep_Write(uint32 address, const uint8 *source, uint32 len)
{
    if (XSdk_Eep_CheckDataRange(address, len) != XSDK_RESULT_OK)
    {
        return XSDK_RESULT_FAILED;
    }

    return XSdk_FlashRegionWrite(XSDK_EEP_FLASH_BASE_ADDR, XSDK_EEP_DATA_SIZE,
                                 address, source, len);
}

uint8 Crypto_NVM_Read(uint32 address, uint8 *destination, uint32 len)
{
    if (XSdk_CryptoNvm_CheckRange(address, len) != XSDK_RESULT_OK)
    {
        return XSDK_RESULT_FAILED;
    }

    return XSdk_FlashRegionRead(XSDK_EEP_FLASH_BASE_ADDR + XSDK_CRYPTO_NVM_OFFSET,
                                XSDK_CRYPTO_NVM_SIZE, address, destination, len);
}

uint8 Crypto_NVM_Write(uint32 address, const uint8 *source, uint32 len)
{
    if (XSdk_CryptoNvm_CheckRange(address, len) != XSDK_RESULT_OK)
    {
        return XSDK_RESULT_FAILED;
    }

    return XSdk_FlashRegionWrite(XSDK_EEP_FLASH_BASE_ADDR + XSDK_CRYPTO_NVM_OFFSET,
                                 XSDK_CRYPTO_NVM_SIZE, address, source, len);
}

uint8 Crypto_NVM_Erase(uint32 address, uint32 len)
{
    if (XSdk_CryptoNvm_CheckRange(address, len) != XSDK_RESULT_OK)
    {
        return XSDK_RESULT_FAILED;
    }

    return XSdk_FlashRegionErase(XSDK_EEP_FLASH_BASE_ADDR + XSDK_CRYPTO_NVM_OFFSET,
                                 XSDK_CRYPTO_NVM_SIZE, address, len);
}

uint32 Crypto_GetRootKeyComponent1Addr(void)
{
    return XSDK_EEP_FLASH_BASE_ADDR + XSDK_CRYPTO_NVM_OFFSET + XSDK_CRYPTO_ROOT_KEY_COMP1_OFF;
}

uint32 Crypto_GetRootKeyComponent2Addr(void)
{
    return XSDK_EEP_FLASH_BASE_ADDR + XSDK_CRYPTO_NVM_OFFSET + XSDK_CRYPTO_ROOT_KEY_COMP2_OFF;
}

uint8 Eep_RecoverEccFault(uint32 errorAddress)
{
    uint32 absAddr;
    uint16 page;
    uint32 pageOffset;
    static INT32U pageWordBuf[XSDK_FLASH_PAGE_SIZE / 4U];
    uint8 pageByteBuf[XSDK_FLASH_PAGE_SIZE];
    uint32 i;

    if (errorAddress >= XSDK_EEP_DATA_SIZE)
    {
        return XSDK_RESULT_FAILED;
    }

    absAddr = XSDK_EEP_FLASH_BASE_ADDR + errorAddress;
    page = (uint16)(absAddr / XSDK_FLASH_PAGE_SIZE);
    pageOffset = absAddr % XSDK_FLASH_PAGE_SIZE;

    System_Flash_Read_INT8U((INT32U)page * XSDK_FLASH_PAGE_SIZE, XSDK_FLASH_PAGE_SIZE, pageByteBuf);

    for (i = pageOffset; i < XSDK_FLASH_PAGE_SIZE; i++)
    {
        pageByteBuf[i] = 0xFFU;
    }

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Erase_Page(page, 1U))
    {
        return XSDK_RESULT_FAILED;
    }

    XSdk_PackPageBuffer(pageByteBuf, pageWordBuf);

    System_WatchDog_Free();

    if (CMD_SUCCESS != System_Flash_Write_Page(page, 1U, pageWordBuf))
    {
        return XSDK_RESULT_FAILED;
    }

    return XSDK_RESULT_OK;
}
