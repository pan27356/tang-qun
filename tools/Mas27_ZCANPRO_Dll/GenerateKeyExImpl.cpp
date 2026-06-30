#define KEYGENALGO_EXPORTS

#include "KeyGenAlgoInterfaceEx.h"

#include <windows.h>
#include <bcrypt.h>

#pragma comment(lib, "bcrypt.lib")

/* Mas_27 keys from Mas_FL.txt / Mas_FR.txt (Base64 decoded) */
static const unsigned char KEY_2701[16] = {
    0xF4, 0x13, 0x13, 0x4B, 0x38, 0xA6, 0xC6, 0x7D,
    0x37, 0x6F, 0x3C, 0xCB, 0x23, 0xCD, 0xD7, 0x43
};

static const unsigned char KEY_2711[16] = {
    0x31, 0x03, 0xA3, 0xD8, 0x93, 0x2D, 0x45, 0xE8,
    0x93, 0x5D, 0x4C, 0x94, 0xB1, 0x2F, 0x94, 0x6A
};

static int Aes128Cmac(const unsigned char *key,
                      const unsigned char *data,
                      unsigned int dataLen,
                      unsigned char *macOut)
{
    BCRYPT_ALG_HANDLE aesAlg = NULL;
    BCRYPT_KEY_HANDLE keyHandle = NULL;
    NTSTATUS status;
    ULONG resultSize = 0;

    status = BCryptOpenAlgorithmProvider(&aesAlg, BCRYPT_AES_ALGORITHM, NULL, 0);
    if (status != 0) {
        return -1;
    }

    status = BCryptSetProperty(aesAlg,
                               BCRYPT_CHAINING_MODE,
                               (PUCHAR)BCRYPT_CHAIN_MODE_CMAC,
                               sizeof(BCRYPT_CHAIN_MODE_CMAC),
                               0);
    if (status != 0) {
        BCryptCloseAlgorithmProvider(aesAlg, 0);
        return -1;
    }

    status = BCryptGenerateSymmetricKey(aesAlg,
                                        &keyHandle,
                                        NULL,
                                        0,
                                        (PUCHAR)key,
                                        16,
                                        0);
    if (status != 0) {
        BCryptCloseAlgorithmProvider(aesAlg, 0);
        return -1;
    }

    status = BCryptSignHash(keyHandle,
                          NULL,
                          (PUCHAR)data,
                          dataLen,
                          macOut,
                          16,
                          &resultSize,
                          0);

    BCryptDestroyKey(keyHandle);
    BCryptCloseAlgorithmProvider(aesAlg, 0);

    return (status == 0 && resultSize == 16) ? 0 : -1;
}

static const unsigned char *SelectKey(unsigned int securityLevel)
{
    switch (securityLevel) {
    case 0x01U:
        return KEY_2701;
    case 0x11U:
        return KEY_2711;
    default:
        return NULL;
    }
}

KEYGENALGO_API VKeyGenResultEx GenerateKeyEx(
    const unsigned char *iSeedArray,
    unsigned int iSeedArraySize,
    const unsigned int iSecurityLevel,
    const char * /*iVariant*/,
    unsigned char *ioKeyArray,
    unsigned int iKeyArraySize,
    unsigned int &oActualKeyArraySize)
{
    const unsigned char *key;

    (void)iVariant;

    if (iSeedArray == NULL || ioKeyArray == NULL) {
        return KGRE_NOT_OK;
    }

    if (iSeedArraySize != 16U || iKeyArraySize < 16U) {
        return KGRE_NOT_OK;
    }

    key = SelectKey(iSecurityLevel);
    if (key == NULL) {
        return KGRE_NOT_OK;
    }

    if (Aes128Cmac(key, iSeedArray, iSeedArraySize, ioKeyArray) != 0) {
        return KGRE_NOT_OK;
    }

    oActualKeyArraySize = 16U;
    return KGRE_OK;
}
