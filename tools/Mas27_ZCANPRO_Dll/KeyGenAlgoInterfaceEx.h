#ifndef KEY_GEN_ALGO_INTERFACE_EX_H
#define KEY_GEN_ALGO_INTERFACE_EX_H

#ifdef KEYGENALGO_EXPORTS
#define KEYGENALGO_API __declspec(dllexport)
#else
#define KEYGENALGO_API __declspec(dllimport)
#endif

typedef enum VKeyGenResultEx {
    KGRE_OK = 0,
    KGRE_NOT_OK = 1
} VKeyGenResultEx;

#ifdef __cplusplus
extern "C" {
#endif

KEYGENALGO_API VKeyGenResultEx GenerateKeyEx(
    const unsigned char *iSeedArray,
    unsigned int iSeedArraySize,
    const unsigned int iSecurityLevel,
    const char *iVariant,
    unsigned char *ioKeyArray,
    unsigned int iKeyArraySize,
    unsigned int &oActualKeyArraySize);

#ifdef __cplusplus
}
#endif

#endif
