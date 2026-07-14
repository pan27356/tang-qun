/* ******************************************************************************************
 *
 *  Copyright (c) Shenzhen Yinwang Intelligent Technologies Co., Ltd. 2024. All rights reserved.
 *
 *  This document contains proprietary information belonging to Shenzhen Yinwang Intelligent
 *  Technologies. Passing on and copying of this document, and communication
 *  of its contents is not permitted without prior written authorization.
 *
 *******************************************************************************************/

#ifndef XSDK_API_H
#define XSDK_API_H

typedef unsigned char uint8;
typedef unsigned short uint16;
typedef unsigned long uint32;

/* Maximum times of tried programming, which is used to compare with F0F1. */
/* The value 0 indicates that the Maximum times of tried programming is not limited. */
/* If the Maximum times of tried programming is set, the value of DID F0F1 needs to be initialized to 0. */
#define TRIED_PROGRAM_MAXCOUNT 0U

/* Maximum tried programming times variable, Need defined by boot system */
extern const uint32 g_triedProgramMaxCount;

/* Maximum times of allowed programming, which is used to compare with F0F3. */
/* The value 0 indicates that the Maximum times of allowed programming is not limited. */
/* If the Maximum times of allowed programming is set, the value of DID F0F3 needs to be initialized to 0. */
#define ALLOW_PROGRAM_MAXCOUNT 0U

/* Maximum allowable programming times variable, Need defined by boot system */
extern const uint32 g_allowProgramMaxCount;

/* Flash Section define */
#define SECTION_FLS_DRV_TEXT __attribute__((section(".fls_drv_text")))
#define SECTION_FLS_DRV_RODATA __attribute__((section(".fls_drv_rodata")))
#define SECTION_FLS_DRV_DATA __attribute__((section(".fls_drv_data")))
#define SECTION_FLS_DRV_HEADER __attribute__((section(".FlsDrvHeader")))
#define SECTION_FLS_DRV_RAM_CODE __attribute__((section(".FLSLOADERRAMCODE")))

/* DID used in Reflash Process and distributed in EEPROM */
#define DID_FINGER_DATA_LEN         19  /*2E F1 84*/
#define DID_DFX_DATA_LEN            100 /*22 F1 23*/

#ifndef IMAGE_ZONE
#define IMAGE_ZONE

/* IMAGE Zone defined
*  The start address and length of each module must be aligned with the erase sector size of the flash driver
*  to ensure that no unexpected flash area is erased.
*/
#define BOOT_START_ADDR (0x00000000U)
#define BOOT_MAX_LENGTH (0x20000U)
#define BOOT_END_ADDR (BOOT_START_ADDR + BOOT_MAX_LENGTH)

/*
 * The value of APP_START_ADDR
 * MUST EQUAL to the actual skip address.
 */
#define APP_START_ADDR (BOOT_END_ADDR)
#define APP_MAX_LENGTH (0x20000U)
#define APP_END_ADDR (APP_START_ADDR + APP_MAX_LENGTH)

/*
 * The value of CAL_START_ADDR
 * MUST EQUAL to the actual skip address.
 */
#define CAL_START_ADDR (APP_END_ADDR + 0x1000U)
#define CAL_MAX_LENGTH (0x20000U)
#define CAL_END_ADDR (CAL_START_ADDR + CAL_MAX_LENGTH)

/*
 * The value of FLS_DRIVER_START_ADDR
 * MUST EQUAL to the actual skip address.
 */
#define FLS_DRIVER_START_ADDR (0x1FFFD000U)
#define FLS_DRIVER_LENGTH (0x3000U)
#define FLS_DRIVER_END_ADDR (FLS_DRIVER_START_ADDR + FLS_DRIVER_LENGTH)
#endif

typedef struct {
    uint32 appStartAddr;      /* Application A start address */
    uint32 appEndAddr;        /* Application A end address, start address + app size(no need to Minus one) */
    uint32 calStartAddr;      /* Calibration A start address */
    uint32 calEndAddr;        /* Calibration A end address, If no calibration file,it equal to start address */
    uint32 flsDrvStartAddr;   /* Flash driver start address */
    uint32 flsDrvEndAddr;     /* Flash driver end address, start address + app size(no need to Minus one) */
    uint32 appBStartAddr;     /* Application B start address */
    uint32 appBEndAddr;       /* Application B end address, start address + app size(no need to Minus one) */
    uint32 calBStartAddr;     /* Calibration B start address */
    uint32 calBEndAddr;       /* Calibration B end address, If no calibration file,it equal to start address */
} IMAGE_ZoneInfo;

/* Image zone information, need defined by boot system */
extern const IMAGE_ZoneInfo g_imageZoneInfo;

#ifndef LIN_FRAME_CS_MODEL_TYPE
#define LIN_FRAME_CS_MODEL_TYPE
typedef enum
{
    LIN_CLASSIC_CS,      /* Classic checksum model.*/
    LIN_ENHANCED_CS      /* Enhanced checksum model.*/
} Lin_FrameCsModelType;
#endif

#ifndef LIN_FRAME_RESPONSE_TYPE
#define LIN_FRAME_RESPONSE_TYPE
typedef enum
{
    LIN_FRAMERESPONSE_TX = 0,
    LIN_FRAMERESPONSE_RX,
    LIN_FRAMERESPONSE_IGNORE
} Lin_FrameResponseType;
#endif

#ifndef LIN_PDUTYPE
#define LIN_PDUTYPE
typedef struct
{
    uint8                   Pid;     /* LIN frame identifier.*/
    Lin_FrameCsModelType    Cs;      /* Checksum model type.*/
    Lin_FrameResponseType   Drc;     /* Response type.*/
    uint8                   Dl;      /* Data length.*/
    uint8                   *SduPtr;  /* Pointer to Sdu.*/
} Lin_PduType;
#endif

#ifndef PDUINFOTYPE
#define PDUINFOTYPE
typedef struct {
    uint8 *SduDataPtr;  /* The packets data pointer */
    uint8 *MetaDataPtr; /* This parameter is not used currently. Assign NULL directly. */
    uint16 SduLength;   /* The data of packets length. */
} PduInfoType;
#endif

#ifndef CAN_PDUTYPE
#define CAN_PDUTYPE
typedef struct {
    uint16 swPduHandle;     /* Ignore it */
    uint8 length;           /* The data of packets length. */
    uint32 id;              /* The Id of Can/Canfd message in 0-29bit and CAN type in 30bit. */
    uint8 *sdu;             /* Pointer to can data. */
} Can_PduType;
#endif

#ifndef CAN_HWTYPE
#define CAN_HWTYPE
typedef struct {
    uint32 CanId;           /* Standard/Extended CAN ID of CAN L-PDU, bit30 is for type of CAN or CANFD */
    uint16 Hoh;             /* ID of the corresponding Hardware Object.*/
    uint8 ControllerId;     /* ControllerId provided by CanIf identify the corresponding controller.Set this parameter to 0. */
} Can_HwType;
#endif

#ifndef IICIF_PDUTYPE
#define IICIF_PDUTYPE
typedef struct {
    uint8 *dataPtr;         /* The packets data pointer */
    uint16 dataLength;      /* The length of data packets. */
} IICIfPduType;
#endif

#ifndef CANPROTOCOLTYPE
#define CANPROTOCOLTYPE
typedef enum {
    CANIF_ADAPTIVE_CAN_8,       /* Standard CAN type */
    CANIF_ADAPTIVE_CANFD_64,    /* CAN with Flexible Data-rate type*/
    CANIF_ADAPTIVE_INDEX_UNAVIALABLE
} CanProtocolType;
#endif

/********************** Interface that must be implemented *************************************
* * Class：CAN          COUNT：1                            Class：FLASH         COUNT：5      **
* * Class：Security     COUNT：3                            Class：UDS CallBack  COUNT：5      **
* * Class：UDS DID      COUNT：8                                                               **
***********************************************************************************************/
/******************** Class：CAN ********************/
/**
 * @brief Can transmission implementation.
 *
 * @par Description:
 * Can transmission implementation.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param Hth       [IN] Type #uint16           If the channel is confirmed, ignore it.
 * @param PduInfo   [IN] Type #Can_PduType *    CAN information transferred from the CanIf layer.
 *
 * @retval #uint8   The result of Can_Write, 0:success 1:failed 2:busy.
 * @see
 * @since 2023
 */
extern uint8 Can_Write(uint16 Hth, const Can_PduType *PduInfo);

/******************** Class：FLASH ********************/
/**
 * @brief Flash write.
 *
 * @par Description:
 * Implementation of flash write.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32   Flash write destination address.
 * @param source    [IN] Type #uint8 *  Flash write source buffer.
 * @param len       [IN] Type #uint32   Flash write length.
 *
 * @retval #uint8   The result of Fls_Write, 0:success 1:failed.
 * @see
 * @since 2023
 */
extern uint8 Fls_Write(uint32 address, const uint8 *source, uint32 len);

/**
 * @brief Flash erase.
 *
 * @par Description:
 * Implementation of flash erase.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32   Flash erase destination address.
 * @param len       [IN] Type #uint32   Flash erase length.
 *
 * @retval #uint8   The result of Fls_Erase, 0:success 1:failed.
 * @see
 * @since 2023
 */
extern uint8 Fls_Erase(uint32 address, uint32 len);

/**
 * @brief Flash read.
 *
 * @par Description:
 * Implementation of flash read.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param address       [IN] Type #uint32       Flash read source address.
 * @param destination   [OUT] Type #uint8 *     Flash read destination buffer.
 * @param len           [IN] Type #uint32       Flash read length.
 *
 * @retval #uint8   The result of Fls_Read, 0:success 1:failed.
 * @see
 * @since 2023
 */
extern uint8 Fls_Read(uint32 address, uint8 *destination, uint32 len);

/**
 * @brief EEPROM write.
 *
 * @par Description:
 * Implementation of EEPROM write.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32       EEPROM write destination address.
 * @param source    [OUT] Type #uint8 *     EEPROM write source buffer.
 * @param len       [IN] Type #uint32       EEPROM write length.
 *
 * @retval #uint8   The result of Eep_Write, 0:success 1:failed.
 * @see
 * @since 2023
 */
extern uint8 Eep_Write(uint32 address, const uint8 *source, uint32 len);

/**
 * @brief EEPROM read.
 *
 * @par Description:
 * Implementation of EEPROM read.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param address       [IN] Type #uint32       EEPROM read source address.
 * @param destination   [OUT] Type #uint8 *     EEPROM read destination buffer.
 * @param len           [IN] Type #uint32       EEPROM read length.
 *
 * @retval #uint8   The result of Eep_Read, 0:success 1:failed.
 * @see
 * @since 2023
 */
extern uint8 Eep_Read(uint32 address, uint8 *destination, uint32 len);


/**
 * @brief RAM write.
 *
 * @par Description:
 * Implementation of RAM write.
 *
 * @attention
 * <ul>
 * <li>User defined RAM write implementation for UDS 36 Download Flash Driver</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32   RAM write destination address.
 * @param source    [IN] Type #uint8 *  RAM write source buffer.
 * @param len       [IN] Type #uint32   RAM write length.
 *
 * @retval #uint8   The result of Ram_Write, 0:success 1:failed.
 * @see
 * @since 2025
 */
extern uint8 Ram_Write(uint32 address, const uint8 *source, uint32 len);

/******************** Class：Security ********************/
#ifndef CRYPTO_OPERATION_MODE_TYPE
#define CRYPTO_OPERATION_MODE_TYPE
typedef enum {
    /* Operation Mode is "Start". The job's state shall be reset,
     * i.e. previous input data and intermediate results shall be deleted. */
    CRYPTO_OPERATIONMODE_START           = 0x01U,

    /* Operation Mode is "Update". Used to calculate intermediate results. */
    CRYPTO_OPERATIONMODE_UPDATE          = 0x02U,

    /* Operation Mode is "Stream Start". Mixture of "Start" and "Update".
     * Used for streaming. */
    CRYPTO_OPERATIONMODE_STREAMSTART     = 0x03U,

    /* Operation Mode is "Finish". The calculations shall be finalized. */
    CRYPTO_OPERATIONMODE_FINISH          = 0x04U,

    /* Operation Mode is "Single Call". Mixture of "Start", "Update" and "Finish". */
    CRYPTO_OPERATIONMODE_SINGLECALL      = 0x07U
} Crypto_OperationModeType;
#endif /* CRYPTO_OPERATION_MODE_TYPE */

typedef enum {
    /* The result of the verification is "true", i.e. the two compared elements are identical.
     * This return code shall be given as value "0". */
    CRYPTO_E_VER_OK          = 0x00U,

    /* The result of the verification is "false", i.e. the two compared elements are not identical.
     * This return code shall be given as value "1". */
    CRYPTO_E_VER_NOT_OK      = 0x01U
} Crypto_VerifyResultType;

typedef enum {
    APP_A_IMAGE = 0x00U,
    APP_B_IMAGE,
} SecureBoot_AppImageType;

typedef enum {
    CRYPTO_SECURITY_ACCESS_KEY              = 0x00U,
    CRYPTO_SIGNATURE_VERIFY_RSA3072_PUB_KEY = 0x01U,
    CRYPTO_SIGNATURE_VERIFY_ECC256_PUB_KEY  = 0x02U,
    CRYPTO_SIGNATURE_VERIFY_AES128_CMAC_KEY = 0x03U,
    CRYPTO_SECURE_BOOT_RSA3072_PUB_KEY      = 0x04U,
    CRYPTO_SECURE_BOOT_ECC256_PUB_KEY       = 0x05U,
    CRYPTO_SECURE_BOOT_AES128_CMAC_KEY      = 0x06U,
    CRYPTO_WHITE_BOX_ROOT_BIN_KEY           = 0x07U,
    CRYPTO_SECURITY_ACCESS_CIPHERTEXT_KEY   = 0x08U,
    CRYPTO_SIGNATURE_VERIFY_CIPHERTEXT_KEY  = 0x09U,
} CryptoKeyInfo;

 /**
 * @brief Random Generate function which could be used in Security-Access.
 *
 * @par Description:
 * Preprogrammed callback function for Random Generate (27 11), the default implementation is NULL, return False.
 * If not implemented, ERROR will be reported.
 * The SDK supports the Csm_RandomGenerate function but does not support active invoking.
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param
 *  jobId:             Default is 0
 *  resultPtr:         The address of result buffer which be used to store random number.
 *  resultLengthPtr:   The length of result buffer.
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 Csm_RandomGenerate(uint32 jobId, uint8 *resultPtr, uint32 *resultLengthPtr);

 /**
 * @brief CMAC Verify function.
 *
 * @par Description:
 * Preprogrammed callback function for CMAC Verify (27 12), the default implementation is NULL, return False.
 * If not implemented, ERROR will be reported.
 * The SDK supports the Csm_MacVerify function but does not support active invoking.
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param
 *   jobId:             Default is 0
 *   mode:              The operation mode.
 *   dataPtr:           The address of data buffer which shall be used to generate 128-bits CMAC.
 *   dataLength:        The length of data buffer.
 *   macPtr:            The address of MAC which shall be verified.
 *   macLength:         The length of MAC.
 *   verifyPtr:         The result of the verification.
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 Csm_MacVerify(uint32 jobId,
                           Crypto_OperationModeType mode,
                           const uint8 *dataPtr,
                           uint32 dataLength,
                           const uint8 *macPtr,
                           const uint32 macLength,
                           Crypto_VerifyResultType *verifyPtr);

 /**
 * @brief Signature Verify function.
 *
 * @par Description:
 * Preprogrammed callback function for Signature check(31 01 DD02), the default implementation is NULL, return 0.
 * If not implemented, ERROR will be reported.
 * The SDK supports the Csm_SignatureVerify function but does not support active invoking.
 * @attention
 * <ul>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param
 *   jobId:             Default is 0
 *   mode:              The operation mode.
 *   dataPtr:           The address of data buffer which shall be used to generate Signature (For example, RSA's Signature).
 *   dataLength:        The length of data buffer.
 *   signaturePtr:      The address of signature which shall be verified.
 *   signatureLength:   The length of signature.
 *   verifyPtr:         The result of the verification.
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 Csm_SignatureVerify(uint32 jobId,
                                 Crypto_OperationModeType mode,
                                 const uint8 *dataPtr,
                                 uint32 dataLength,
                                 const uint8 *signaturePtr,
                                 uint32 signatureLength,
                                 Crypto_VerifyResultType *verifyPtr);

/**
 * @brief Implementation of obtaining Crypto Key.
 * @par Description:
 * The SDK algorithm must support the obtained key service.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li> CryptoKeyInfo:CRYPTO_SECURITY_ACCESS_KEY
 *      Obtaining the AES128-CMAC Symmetric Key Used by Service 27 </li>
 * <li> CryptoKeyInfo:CRYPTO_SIGNATURE_VERIFY_RSA3072_PUB_KEY
 *      Obtain the RSA3072 asymmetric key of the 31DD02 service </li>
 * <li> CryptoKeyInfo:CRYPTO_SIGNATURE_VERIFY_AES128_CMAC_KEY
 *      Obtaining the AES128-CMAC Symmetric Key of the 31DD02 Service </li>
 * <li> CryptoKeyInfo:CRYPTO_SECURE_BOOT_RSA3072_PUB_KEY
 *      Obtaining the RSA3072 Asymmetric Key for the Secure Boot Function </li>
 * <li> CryptoKeyInfo:CRYPTO_SECURE_BOOT_AES128_CMAC_KEY
 *      Obtaining the AES128-CMAC Symmetric Key for Secure Boot </li>
 * <li> CryptoKeyInfo:CRYPTO_WHITE_BOX_ROOT_BIN_KEY
 *      Obtaining a White-Box Root Key </li>
 * <li> CryptoKeyInfo:CRYPTO_SECURITY_ACCESS_CIPHERTEXT_KEY
 *      Obtain the ciphertext of key 27 </li>
 * <li> CryptoKeyInfo:CRYPTO_SECURITY_ACCESS_CIPHERTEXT_KEY
 *      Obtaining the 31DD02 Key Ciphertext </li>
 * </ul>
 * @param keyInfo   [IN] Type #CryptoKeyInfo Key information.
 * @param keyLen    [IN/OUT] Type #uint32 *  You can write the length of the encryption key or the length of the key.
 * @param key       [OUT] Type #uint8 *      Key Storage Address.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2024
 */
extern uint8 CryptoGetKey(CryptoKeyInfo keyInfo, uint8 *key, uint32 *keyLen);

/**
 * @brief Obtains the true entropy source of the hardware.
 * @par Description:
 * The SDK needs to use the hardware entropy source service.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li>NA.</li>
 * </ul>
 * @param entropyPtr     [OUT] Type #uint8 *  Entropy source storage address.
 * @param entropyLen     [IN]  Type #uint32   Length of the obtained entropy source.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 CryptoGetEntropySource(uint8 *entropyPtr, uint32 entropyLen);

/**
 * @brief Obtaining the Real Random Number of Hardware.
 * @par Description:
 * The SDK needs to use the hardware random number service.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li>NA.</li>
 * </ul>
 * @param resultPtr    [OUT] Type #uint8 * Address for storing random numbers.
 * @param resultLength [IN]  Type #uint16  Length of the random number to be obtained.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 CryptoRandomGenerate(uint8 *resultPtr, uint16 resultLength);

/**
 * @brief Hardware-implemented AES128Ecb mode encryption.
 * @par Description:
 * The AES128 algorithm implemented by hardware is used, and the Ecb mode is used.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li>NA.</li>
 * </ul>
 * @param key     [IN] Type  #const uint8 *     Entered key(128-bit).
 * @param plain   [IN] Type  #const uint8 *     Enter the plaintext to be encrypted(128-bit).
 * @param cipher  [OUT] Type #uint8 *           Output the encrypted ciphertext(128-bit).
 *
 * @retval NA.
 * @see
 * @since 2024
 */
extern void CryptoAes128EncryptEcb(const uint8 *key, const uint8 *plain, uint8 *cipher);

/**
 * @brief Hardware-implemented AES128-CMAC Algorithm .
 * @par Description:
 * The SDK uses the AES128-CMAC algorithm implemented by hardware.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li>NA.</li>
 * </ul>
 * @param dataPtr    [IN] Type #const uint8 * Data for which MACneed to be generated.
 * @param dataLength [IN] Type #uint32        Indicates the length of the data for which the MAC needs to be generated.
 * @param keyPtr     [IN] Type #const uint8 * Key used during MAC data generation(128-bit).
 * @param macPtr     [OUT] Type #uint8 *      MAC data storage address(128-bit).
 *
 * @retval NA.
 * @see
 * @since 2025
 */
extern void CryptoAes128CMacGenerate(const uint8 *dataPtr, uint32 dataLength, const uint8 *keyPtr, uint8 *macPtr);

/**
 * @brief Hardware-implemented Sha256 generation hash value.
 * @par Description:
 * The SDK uses the hardware SHA256 module to generate hash values.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li>NA.</li>
 * </ul>
 * @param mode       [IN]  Type  #Crypto_OperationModeType  The operation mode.
 * @param dataPtr    [IN]  Type  #const uint8 *             Enter the data to be processed.
 * @param dataLength [IN]  Type  #const uint8 *             Enter the length of data.
 * @param hashPtr    [OUT] Type  #uint8 *                   Output the hash value of data(256-bit).
 *
 * @retval NA.
 * @see
 * @since 2025
 */
extern void CryptoSha256GenerateHash(Crypto_OperationModeType mode,
                                     const uint8 *dataPtr,
                                     uint32 dataLength,
                                     uint8 *hashPtr);

/**
 * @brief Signature Verification Algorithm Implemented by Hardware.
 * @par Description:
 * The SDK uses the signature verification algorithm implemented by the hardware. Currently, only RSA3072 is supported.
 * The default implementation is null, and FALSE is returned. If no, an error is reported.
 * @attention
 * <ul>
 * <li>
 *  Parameters of the RSA3072 signature verification algorithm
 *      1. The parameter <signaturePtr> is the address that points to the signed data.
 *      2. The signature data must contain 3072 bit.
 *      3. The parameter <pubKeyPtr> is the public key data.
 *      4. The length of the public key data is 3104 bits. The first 3072 bits are N and the last 32 bits are E.
 * </li>
 * </ul>
 * @param signaturePtr    [IN] Type #const uint8 * Signature value of the data.
 * @param signatureLength [IN] Type #uint32        Signature value of the data length.
 * @param pubKeyPtr       [IN] Type #const uint8 * Public key used during signature verification.
 * @param pubKeyLength    [IN] Type #uint32        Length of the public key used for signature verification.
 * @param digestPtr       [IN] Type #const uint8 * Hash value of data(256-bit).
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 CryptoSignatureVerify(const uint8 *signaturePtr,
                                   uint32 signatureLength,
                                   const uint8 *pubKeyPtr,
                                   uint32 pubKeyLength,
                                   const uint8 *digestPtr);

/**
 * @brief Securely boot the app.
 * @par Description:
 * After the SDK internal security algorithm is used, secure boot is supported.
 *
 * @attention
 * <ul>
 * <li>After the SDK internal security algorithm is used, the space is large enough.
       Secure boot can be enabled if function security is required.
 * </li>
 * </ul>
 * @param appImageId   [IN] Type #SecureBoot_AppImageType  ID of an application image that is
                                                           securely booted from different partitions.
 *
 * @retval #uint8  The getting result, 0:success, 1:failed.
 * @see
 * @since 2025
 */
extern uint8 CheckSystemSecureBoot(SecureBoot_AppImageType appImageId);

/**
 * @brief Crypto NVM Initialize.
 *
 * @par Description:
 * Initializes the key storage security module.
 *
 * @attention
 * <ul>
 * <li>The DFlash or EEPROM (recommended) can be used to implement the NVM.
 *     The initialization interface of the Eep or Fls can be called in this interface. More particularly,
 *     if the driver integrates the MPU or other storage area protection features,
 *     related settings can be performed here.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval NA
 * @see
 * @since 2025
 */
extern void Crypto_NVM_Init(void);

/**
 * @brief Crypto NVM Write.
 *
 * @par Description:
 * Writes data to the NVM.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented,
 *     The NVM zone can be protected by the MPU or other storage zone security features.</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32   Start offset address of the region to be written.
 * @param source    [IN] Type #uint8 *  Point to the source data buffer.
 * @param len       [IN] Type #uint32   Length (in bytes) of the data to be written.
 *
 * @retval #uint8   The result of Crypto_NVM_Write, 0:success 1:failed.
 * @see
 * @since 2025
 */
extern uint8 Crypto_NVM_Write(uint32 address, const uint8 *source, uint32 len);

/**
 * @brief Crypto NVM Read.
 *
 * @par Description:
 * Read data from the NVM.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented,
 *     The NVM zone can be protected by the MPU or other storage zone security features.</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32   Start offset address of the region to be read.
 * @param source    [IN] Type #uint8 *  Point to the destination data buffer.
 * @param len       [IN] Type #uint32   Length (in bytes) of the data to be read.
 *
 * @retval #uint8   The result of Crypto_NVM_Read, 0:success 1:failed.
 * @see
 * @since 2025
 */
extern uint8 Crypto_NVM_Read(uint32 address, uint8 *destination, uint32 len);

/**
 * @brief Crypto NVM Erase.
 *
 * @par Description:
 * Erasing the NVM storage area.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented,
 *     The NVM zone can be protected by the MPU or other storage zone security features.</li>
 * </ul>
 *
 * @param address   [IN] Type #uint32   Start offset address of the erased region.
 * @param len       [IN] Type #uint32   Length (in bytes) of the data to be erased.
 *
 * @retval #uint8   The result of Crypto_NVM_Read, 0:success 1:failed.
 * @see
 * @since 2025
 */
extern uint8 Crypto_NVM_Erase(uint32 address, uint32 len);

/**
 * @brief Crypto GetRootKeyComponent1Addr.
 *
 * @par Description:
 * Obtaining the Address of Root Key Component 1.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented, If this interface is not implemented, all pre-keys fail to be written.
 *     If the addresses of component 1 and component 2 are too close, the root key may be exposed.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval #uint32   The storage address of root key component 1.
 * @see
 * @since 2025
 */
extern uint32 Crypto_GetRootKeyComponent1Addr(void);

/**
 * @brief Crypto GetRootKeyComponent2Addr.
 *
 * @par Description:
 * Obtaining the Address of Root Key Component 2.
 *
 * @attention
 * <ul>
 * <li>Interface that must be implemented, If this interface is not implemented, all pre-keys fail to be written.
 *     If the addresses of component 1 and component 2 are too close, the root key may be exposed.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval #uint32   The storage address of root key component 2.
 * @see
 * @since 2025
 */
extern uint32 Crypto_GetRootKeyComponent2Addr(void);

/******************** Class：UDS CallBack ********************/
/**
 * @brief Reprogram PreCheck.
 *
 * @par Description:
 * Preprogrammed callback function for condition check(31 01 0203), the default implementation is NULL, return 0.
 * If not implemented, ERROR will be reported.
 * @attention
 * <ul>
 * <li>When entering the BootLoader, the ECU needs to respond to the routine status = 00h.</li>
 * <li>Pre-programmed condition check to ensure normal flashing.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 ReProgramPreCheck(void);

/**
 * @brief PreEraseMemory Callback.
 *
 * @par Description:
 * The callback before erasing the APP area(31 01 FF00).
 * If not implemented, ERROR will be reported.
 * @attention
 * <ul>
 * <li>Usually used to clear the APP valied flag which system defined.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 PreEraseMemoryCallback(void);

/**
 * @brief clear file valid flag used for multiply file upgrade.
 *
 * @par Description:
 * The callback before erasing the APP area(31 01 FF00).
 * If not implemented, ERROR will be reported.
 * @param address [IN] Type  #uint32      the address of file to erase.
 * @attention
 * <ul>
 * <li>Usually used to clear the APP valied flag which system defined.</li>
 * <li>Interface that must be implemented when upgrade with multiply files.</li>
 * <li>the third party used to set whether the app is invalid.</li>
 * <li>when the address is driver address or an external address, do not set app invalid.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 ClearMultiFileValidFlag(uint32 address);

/**
 * @brief clear app valid flag used for dual partiton upgrade.
 *
 * @par Description:
 * The callback before erasing the APP area(31 01 FF00).
 * If not implemented, ERROR will be reported.
 * @param address [IN] Type  #uint32      the address of app valid flag to erase.
 * @attention
 * <ul>
 * <li>Usually used to clear the APP valied flag which system defined.</li>
 * <li>Interface that must be implemented when upgrade with dual partiton.</li>
 * <li>the third party used to set whether the app is invalid.</li>
 * <li>when the address is driver address or an external address, do not set app invalid.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 ClearDualPartitionAppValidFlag(uint32 address);

/**
 * @brief Compatibility Check Callback.
 *
 * @par Description:
 * The callback for Programmable dependency check(31 01 FF01).
 * If not implemented, ERROR will be reported.
 * @attention
 * <ul>
 * <li>If programmable dependency check logic is successed, need set app valid flag at last.</li>
 * <li>The App valid flag defined by boot system.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 CompatibilityCheck(void);

/**
 * @brief Set file valid flag used for multiply file upgrade.
 *
 * @par Description:
 * Preprogrammed callback function for Signature check(31 01 DD02).
 * If not implemented, ERROR will be reported.
 * @param address [IN] Type  #uint32      the address of file to vertify signature.
 * @attention
 * <ul>
 * <li>If programmable dependency check logic is successed, need set app valid flag at 31 01 DD02.</li>
 * <li>The App valid flag defined by boot system.</li>
 * <li>Interface that must be implemented when upgrade with multiply files.</li>
 * <li>the third party used to set whether the app is valid.</li>
 * <li>when the address is driver address or an external address, do not set app valid.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2024
 */
extern uint8 SetMultiFileValidFlag(uint32 address);

/**
 * @brief Set file valid flag used for dual partition upgrade.
 *
 * @par Description:
 * Preprogrammed callback function for compatibility check(31 01 FF01).
 * If not implemented, ERROR will be reported.
 * @param address [IN] Type  #uint32      the address of app valid flag.
 * @attention
 * <ul>
 * <li>If programmable dependency check logic is successed, need set app valid flag at 31 01 FF01.</li>
 * <li>The App valid flag defined by boot system.</li>
 * <li>Interface that must be implemented when upgrade with dual partition.</li>
 * <li>the third party used to set whether the app is valid.</li>
 * <li>when the address is driver address or an external address, do not set app valid.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2024
 */
extern uint8 SetDualPartitionAppValidFlag(uint32 address);

/**
 * @brief Implementation of System Software Reset.
 *
 * @par Description:
 * Implementation of System Software Reset.
 * If not implemented, ERROR will be reported.
 * @attention
 * <ul>
 * <li>It is usually used for session mode(10) switchover service and the reset(11) service.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void SystemSoftwareReset(void);

/**
 * @brief Implementation of obtaining the software verification number.
 *
 * @par Description:
 * Implementation of obtaining the software verification number.
 * @attention
 * <ul>
 * <li>This interface is used to calculate the software verification number.</li>
 * <li>Optional implementation interfaces.</li>
 * </ul>
 *
 * @param svnRecordPtr  [OUT] Type #uint8 *  Software verification number.
 * @param svnRecordLen  [IN]  Type #uint8 *  Length of the software verification number, which is 6 bytes.
 * @param svnStoreFlag  [IN]  Type #uint8    Whether to update the verification domain information flag.
 *                                           - 0: Do not update the verification domain information.
 *                                           - 1: Updating the verification domain information.
 *
 * @retval #uint8  The check result, 0:success, !0:failed.
 * @see
 * @since 2026
 */
extern uint8 CalculateSoftwareVerificationNum(uint8 *svnRecordPtr, uint8 *svnRecordLen, uint8 svnStoreFlag);

/******************** Class：UDS DID ********************/
/**
 * @brief Implementation of obtaining ECU name.
 *
 * @par Description:
 * Implementation of obtaining ECU name, used for DID F197.
 * @attention
 * <ul>
 * <li>The total length is 10 bytes. If less than 10 bytes, add 0x20 on the right side.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length        [IN] Type #uint32 *     Length of the ECU name that can be written.
 * @param ecuName       [OUT] Type #uint8 *     ECU Name.
 * @param length        [OUT] Type #uint32 *    Actual length of the ECU name to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetEcuName(uint8 *ecuName, uint32 *length);
/**
 * @brief Implementation of obtaining part number.
 *
 * @par Description:
 * Implementation of obtaining part number, used for DID F187.
 * @attention
 * <ul>
 * <li>The total length is 16 bytes. If less than 16 bytes, add 0x20 on the right side.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length        [IN] Type #uint32 *     Length of the part number that can be written.
 * @param partNumber    [OUT] Type #uint8 *     Part number, for example, 3750020X8W0100.
 * @param length        [OUT] Type #uint32 *    Actual length of the part number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetPartNumber(uint8 *partNumber, uint32 *length);

/**
 * @brief Implementation of obtaining vendor code.
 *
 * @par Description:
 * Implementation of obtaining vendor code, used for DID F18A.
 * @attention
 * <ul>
 * <li>The total length is 10 bytes. If less than 10 bytes, add 0x20 on the right side.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length        [IN] Type #uint32 *     Length of the vendor code that can be written.
 * @param vendorCode    [OUT] Type #uint8 *     Vendor code.
 * @param length        [OUT] Type #uint32 *    Actual length of the vendor code to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetVendorCode(uint8 *vendorCode, uint32 *length);

/**
 * @brief Implementation of obtaining hardware version number.
 * @par Description:
 * Implementation of obtaining hardware version number, used for DID F089.
 *
 * @attention
 * <ul>
 * <li>The total length is 5 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length               [IN] Type #uint32 *      Length of the hard version number that can be written.
 * @param hardVersionNumber    [OUT] Type #uint8 *      Hard version number, for example, V1.05.
 * @param length               [OUT] Type #uint32 *     Actual length of the hard version number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetHardVersionNumber(uint8 *hardVersionNumber, uint32 *length);

/**
 * @brief Implementation of obtaining ECU serial number.
 * @par Description:
 * Implementation of obtaining ECU serial number, used for DID F18C.
 *
 * @attention
 * <ul>
 * <li>The total length is 53 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length    [IN] Type #uint32 *         Length of the ECU serial number that can be written.
 * @param serialNumber    [OUT] Type #uint8 *   ECU serial number.
 * @param length    [OUT] Type #uint32 *        Actual length of the ECU serial number to be written.
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetEcuSerialNumber(uint8 *serialNumber, uint32 *length);

/**
 * @brief Implementation of obtaining soft ID.
 * @par Description:
 * Implementation of obtaining soft ID, used for DID F0FA.
 *
 * @attention
 * <ul>
 * <li>The total length is 9 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 * @param length    [IN] Type #uint32 *     Length of the soft ID that can be written.
 * @param softId    [OUT] Type #uint8 *     Soft ID, for example, CHS01A001.
 * @param length    [OUT] Type #uint32 *    Actual length of the Soft ID to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetSoftId(uint8 *softId, uint32 *length);

/**
 * @brief Implementation of obtaining ecu Voltage Range Check Result.
 * @par Description:
 * Implementation of obtaining ecu Voltage Range Check Result, used for UDS Service 36.
 *
 * @retval #uint8  The getting result, and the result values are defined as follows:
 * @retval 0  :  Voltage is within normal range
 * @retval 1  :  Voltage is too high
 * @retval 2  :  Voltage is too low
 * @see
 * @since 2025
 */
extern uint8 GetEcuVoltageRangeCheckResult(void);

/**
 * @brief Implementation of obtaining application software version number.
 *
 * @par Description:
 * Implementation of obtaining application software version number, used for DID F189.
 * @attention
 * <ul>
 * <li>The total length is 15 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the version number that can be written.
 * @param versionNumber    [OUT] Type #uint8 *      Application software version number, for example, 01.01.01_240301.
 * @param length           [OUT] Type #uint32 *     Actual length of the version number to be written.
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetAppVersionNumber(uint8 *versionNumber, uint32 *length);

/**
 * @brief Implementation of obtaining signature public key status.
 *
 * @par Description:
 * Implementation of obtaining signature public key status, used for DID F160.
 * @attention
 * <ul>
 * <li>The total length is 1 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param signaturePublicKeyStatus  [OUT] Type #uint8 *      Signature public key status.
 * @param length                    [OUT] Type #uint32 *     Actual length of the signature public key status.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetSignaturePublicKeyStatus(uint8 *signaturePublicKeyStatus, uint32 *length);

/**
 * @brief Implementation of obtaining software Part Number.
 *
 * @par Description:
 * Implementation of obtaining software Part Number, used for DID F013.
 * @attention
 * <ul>
 * <li>The total length is 16 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param softwarePartNumber        [OUT] Type #uint8 *      software Part Number.
 * @param length                    [OUT] Type #uint32 *     Actual length of the software Part Number.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetSoftwarePartNumber(uint8 *softwarePartNumber, uint32 *length);

/**
 * @brief Implementation of obtaining bootloader version number.
 *
 * @par Description:
 * Implementation of obtaining bootloader version number, used for DID F180.
 * @attention
 * <ul>
 * <li>The total length is 12 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the version number that can be written.
 * @param versionNumber    [OUT] Type #uint8 *      Bootloader software version number, for example, 01.01_240301.
 * @param length           [OUT] Type #uint32 *     Actual length of the version number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2023
 */
extern uint8 GetBootVersionNumber(uint8 *versionNumber, uint32 *length);

/**
 * @brief Implementation of obtaining hash code.
 *
 * @par Description:
 * Implementation of obtaining hash code, used for DID F17F.
 * @attention
 * <ul>
 * <li>The total length is 32 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length      [IN] Type #uint32 *      Length of the hash code that can be written.
 * @param hashCode    [OUT] Type #uint8 *      Hash code, for example, 000102030405060709...1C1D1E1F.
 * @param length      [OUT] Type #uint32 *     Actual length of the hash code to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetHashCode(uint8 *hashCode, uint32 *length);

/**
 * @brief Implementation of obtaining bootloader function version.
 *
 * @par Description:
 * Implementation of obtaining bootloader function version, used for DID F171.
 * @attention
 * <ul>
 * <li>The total length is 2 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length             [IN] Type #uint32 *      Length of the function version that can be written.
 * @param functionVersion    [OUT] Type #uint8 *      function version, for example, 0001.
 * @param length             [OUT] Type #uint32 *     Actual length of the function version to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetFunctionVersion(uint8 *functionVersion, uint32 *length);

/**
 * @brief Implementation of obtaining application area status.
 *
 * @par Description:
 * Implementation for obtaining the application area status, used for AVATR Diagnosis Enterprise Standard DID F010.
 * @attention
 * <ul>
 * <li>The total length is 34 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length             [IN] Type #uint32 *      Length of the application area status that can be written.
 * @param appAreaSts         [OUT] Type #uint8 *      Application area status, for example, 00010203...21.
 * @param length             [OUT] Type #uint32 *     Actual length of the application area status to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetAppAreaStatus(uint8 *appAreaSts, uint32 *length);

/**
 * @brief Implementation of obtaining Supplier_ECU Hardware Version Number Data Identifier.
 *
 * @par Description:
 * Implementation of obtaining Supplier_ECU Hardware Version Number Data Identifier, 
 * used for AVATR Diagnosis Enterprise Standard DID F193.
 * @attention
 * <ul>
 * <li>The total length is 16 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length             [IN] Type #uint32 *      Length of the S-ECU Hardware Version Number that can be written.
 * @param ecuHardVersion     [OUT] Type #uint8 *      S-ECU Hardware Version Number, for example, 00010203...1E1F.
 * @param length             [OUT] Type #uint32 *     Actual length of the S-ECU Hardware Version Number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetSupplierEcuHardVersion(uint8 *ecuHardVersion, uint32 *length);

/**
 * @brief Implementation of obtaining Supplier_ECU Software Version Number Data Identifier.
 *
 * @par Description:
 * Implementation of obtaining Supplier_ECU Software Version Number Data Identifier, 
 * used for AVATR Diagnosis Enterprise Standard DID F195.
 * @attention
 * <ul>
 * <li>The total length is 16 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length             [IN] Type #uint32 *      Length of the S-ECU Software Version Number that can be written.
 * @param ecuSoftVersion     [OUT] Type #uint8 *      S-ECU Software Version Number, for example, 00010203...1E1F.
 * @param length             [OUT] Type #uint32 *     Actual length of the S-ECU Software Version Number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetSupplierEcuSoftVersion(uint8 *ecuSoftVersion, uint32 *length);

/**
 * @brief Implementation of obtaining key filling status.
 *
 * @par Description:
 * Implementation of obtaining key filling status, used for DID F15C.
 * @attention
 * <ul>
 * <li>The total length is 1 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the version number that can be written.
 * @param fillingStatus    [OUT] Type #uint8 *      key filling status.
 * @param length           [OUT] Type #uint32 *     Actual length of the version number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetKeyFillingStatus(uint8 *fillingStatus, uint32 *length);

/**
 * @brief Implementation of obtaining ecu key filling status.
 *
 * @par Description:
 * Implementation of obtaining ecu key filling status, used for DID F162.
 * @attention
 * <ul>
 * <li>The total length is 1 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length                 [IN] Type #uint32 *      Length of the version number that can be written.
 * @param ecuKeyFillingStatus    [OUT] Type #uint8 *      key filling status.
 * @param length                 [OUT] Type #uint32 *     Actual length of the version number to be written.
 *
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetEcuKeyFillingStatus(uint8 *ecuKeyFillingStatus, uint32 *length);

/**
 * @brief Implementation of obtaining application software version number.
 *
 * @par Description:
 * Implementation of obtaining application software version number, used for DID 0x0216.
 * @attention
 * <ul>
 * <li>The total length is 21 bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the software version which driver get.
 * @param softVersion      [OUT] Type #uint8 *      Application software version, for example, 01.01.01_240301.
 * @param length           [OUT] Type #uint32 *     Actual Length of the software version.
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2024
 */
extern uint8 GetSoftVersion(uint8 *softVersion, uint32 *length);

/**
 * @brief Implementation of read current running partition information.
 *
 * @par Description:
 * Implementation of read current running partition information, used for DID 0xF0F0 in CAN/LIN Protocol or
 * used for DID 0xF100 in IIC Protocol.
 * @attention
 * <ul>
 * <li>The total length is 1  bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the partition information.
 * @param partition        [OUT] Type #uint8 *      Current running partition information, for example, 0x41/0x42.
 * @param length           [OUT] Type #uint32 *     Actual Length of the partition information.
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2025
 */
extern uint8 GetCurrentPartition(uint8 *partition, uint32 *length);

/**
 * @brief Implementation of read backup software version number.
 *
 * @par Description:
 * Implementation of read backup software version number, used for DID 0xF090 in CAN/LIN Protocol.
 * @attention
 * <ul>
 * <li>The total length is 1  bytes.</li>
 * <li>Interface that must be implemented.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the backup software version number.
 * @param partition        [OUT] Type #uint8 *      backup software version number.
 * @param length           [OUT] Type #uint32 *     Actual Length of the backup software version number.
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2026
 */
extern uint8 GetBackupSoftwareVersion(uint8 *backupSoftwareVersion, uint32 *length);

/**
 * @brief Implementation of read Software Verification Number.
 *
 * @par Description:
 * Implementation of read Software Verification Number, used for DID 0xF1A2 in CAN/LIN Protocol.
 * @attention
 * <ul>
 * <li>The total length is 6 bytes.</li>
 * <li>Optional implementation interfaces.</li>
 * </ul>
 *
 * @param length           [IN] Type #uint32 *      Length of the Software Verification Number.
 * @param verificationNumber [OUT] Type #uint8 *    Software Verification Number.
 * @param length           [OUT] Type #uint32 *     Actual Length of the Software Verification Number length.
 * @retval #uint8  The getting result, 0:success, !0:failed.
 * @see
 * @since 2026
 */
extern uint8 GetSoftwareVerificationNumber(uint8 *verificationNumber, uint32 *length);

/****************************** Interface that SDK support ************************************
* * Class：CAN          COUNT：3                              Class：NVM           COUNT：4   **
* * Class：SDK System   COUNT：6                              Class: LIN           COUNT：4   **
***********************************************************************************************/
/******************** Class: LIN ********************/
/**
 * @brief Lin slave node address(nad) Config by user
 *
 * @par Description:
 * Set diag frame address of Lin Slave Node.
 *
 * @attention
 * <ul>
 * <li> only  node address in Range [0x01,0x7D] is valid </li>
 * <li> users need to call this function before LinIf's Initialization </li>
 * </ul>
 *
 * @param nad        [IN] Type #uint8   set Id of Lin Slave Node.
 *
 *
 * @retval uint8 The result of Setting node address, 0:success 1:failed.
 * @see
 * @since 2024
 */
extern uint8 LinNadConfig(uint8 nad);

/**
 * @brief Lin slave node recieve  0x3C/0x3D's Frame header.
 *
 * @par Description:
 * indicate LinIf module if diag request frame's header  is recieved or  response frame's header is recieved.
 *
 * @attention
 * <ul>
 * <li> input parameter Channel only with value 0u is accepted.
 * <li> odd/even parity check for pid should be done before this function is invoked.
 * </ul>
 *
 * @param Channel        [IN] Type #uint8   channel Id in LinIf module, allways '0u' is accepted.
 * @param PduPtr         [IN] Type #(Lin_PduType*)  every member variable describes follwing.
 * @param PduPtr->Pid    [IN] Type #(uint8) diag frame's Pid, only 0x3C/0x7C or 0x3D/0x7D with parity check is accepted.
 * @param PduPtr->Cs     [IN] Type #(enum type Lin_FrameCsModelType) diag frame's checksum model.
 * @param PduPtr->Drc    [IN] Type #(enum type Lin_FrameResponseType) returned to LinDrv by LinIf_HeaderIndication.
 * @param PduPtr->Dl     [IN] Type #(uint8) Set by LiNIF. If Pid is 0x3C/0x7C, Dl will be set to 8.
                                                          If Pid is 0x3D/0x7D, Dl will be set to 8 if we have Data to send, 0 if not.
 * @param PduPtr->SduPtr [IN] Type #(uint8*) If Pid is 0x3C/0x7C, sduPtr will be ignored.
                                             If Pid is 0x3D/0x7D, sduPtr should point to an 8-length uint8 array.
                                             There will be "Out-of-bounds copy risk" if this pointer had not assigned properly!!!
 *
 * @retval uint8 The result of recieving Lin frame header, 0:success 1:failed.
 * @see
 * @since 2024
 */
extern uint8 LinIf_HeaderIndication(uint8 Channel, Lin_PduType *PduPtr);

/**
 * @brief Lin slave node recieve FuncFrame 0x3C's Data field.
 *
 * @par Description:
 * indicate the 8 bytes' data field of physic request frame after 0x3C's header accepted.
 *
 * @attention
 * <ul>
 * <li> input parameter Channel only with value 0u is accepted.
 * <li> should only be invoked after LinIf_HeaderIndication returns E_OK(0).
 * </ul>
 *
 * @param Channel        [IN] Type #uint8   channel Id in LinIf module, allways '0u' is accepted.
 * @param Lin_SduPtr     [IN] Type #(uint8*) the address point to the 8 bytes length's Data for 0x3C frame.
 *
 * @retval void
 * @see
 * @since 2024
 */
extern void LinIf_RxIndication(uint8 Channel, uint8 *Lin_SduPtr);

/**
 * @brief confirm the UpModule after 0x3D’s Data Field is transmitted physically.
 *
 * @par Description:
 * indicate UpModule the message has been sent successfully.
 *
 * @attention
 * <ul>
 * <li> input parameter Channel only with value 0u is accepted.
 * </ul>
 *
 * @param Channel       [IN] Type #uint8   channel Id in LinIf module, allways '0u' is accepted.
 *
 *
 * @retval void.
 * @see
 * @since 2024
 */
extern void LinIf_TxConfirmation(uint8 Channel);

/******************** Class：CAN ********************/
/* users need to call this function before CanIf's Initialization */
/**
 * @brief Can information config.
 *
 * @par Description:
 * Config for can type, physical request Id, physical response Id, function request Id.
 *
 * @attention
 * <ul>
 * <li>Called during system initialization.</li>
 * </ul>
 *
 * @param protoType     [IN] Type #CanProtocolType  Can type, CANIF_ADAPTIVE_CAN_8 or CANIF_ADAPTIVE_CANFD_64.
 * @param phyReqCanId   [IN] Type #uint32     Physical request Id,for example, 0x771.
 * @param phyRespCanId  [IN] Type #uint32     Physical response Id,for example, 0x779.
 * @param funReqCanId   [IN] Type #uint32     Function request Id,Usually set to 0x7DF.
 *
 * @retval #uint8   The result of Can_Write, 0:success 1:failed 2:busy.
 * @see
 * @since 2023
 */
extern void CanAdaptConfig(CanProtocolType protoType, uint32 phyReqCanId, uint32 phyRespCanId,
    uint32 funReqCanId);

/**
 * @brief CanIf transmitted confirmation.
 *
 * @par Description:
 * After packets are transmitted, the CAN driver invokes this interface to send confirmation to the CanIf layer.
 *
 * @attention
 * <ul>
 * <li>At the end of hardware transmission is completed, need to call CanIf_TxConfirmation.</li>
 * <li>In the non-interrupt case, this API needs to be called after the CAN Write is complete.</li>
 * <li>In the interrupt case, this API needs to be called in the CAN transmission interruption function.</li>
 * </ul>
 *
 * @param CanTxPduId     [IN] Type #uint16  The id for CanIf transmission.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void CanIf_TxConfirmation(uint16 CanTxPduId);

/**
 * @brief CanIf RxIndication.
 *
 * @par Description:
 * After receiving packets, the Can driver invokes this interface to transfer the packets to the CanIf layer.
 *
 * @attention
 * <ul>
 * <li>Called in the Can/CanFD packet receiving function.</li>
 * <li>Mailbox->Hoh: 0-Physical request,1-Function request.</li>
 * </ul>
 *
 * @param Mailbox     [IN] Type #Can_HwType *   The packets channals message.
 * @param PduInfoPtr  [IN] Type #PduInfoType *  The packets detail message.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void CanIf_RxIndication(Can_HwType *Mailbox, const PduInfoType *PduInfoPtr);

/******************** Class：SDK System ********************/
/**
 * @brief XSdk initialization.
 *
 * @par Description:
 * During the system initialization phase, the XSdk is initialized to complete
 * the initialization of the upper layer protocol stack, etc.
 *
 * @attention
 * <ul>
 * <li>Call only once</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void XSdkInit(void);

/**
 * @brief XSdk Main Function.
 *
 * @par Description:
 * Main functions of the XSdk, which implements upper-layer processing and return of packets.
 *
 * @attention
 * <ul>
 * <li>Must be called in 5ms periodic tasks.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void XSdkMainFunction(void);

/**
 * @brief XSdk tick Handler.
 *
 * @par Description:
 * Tick for the XSdk.
 *
 * @attention
 * <ul>
 * <li>Must be called in 1ms interrupt callback.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void XSdkTickHandler(void);

/**
 * @brief System jump into reprogram session entry.
 *
 * @par Description:
 * This interface is invoked to enter the programming session mode when an external reprogram request is received.
 *
 * @attention
 * <ul>
 * <li>After the system jumps to boot, the function must be called after the reprogramming flag is valid.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void AdptReprogramValidProcess(void);

/**
 * @brief Check whether stay in boot is set.
 *
 * @par Description:
 * Check whether stay in boot(31 01 DD 01) is set.
 *
 * @attention
 * <ul>
 * <li></li>
 * </ul>
 *
 * @param NA.
 *
 * @retval #uint32  The check result, 0:not set, 1:set.
 * @see
 * @since 2023
 */
extern uint32 IsStayInBootSet(void);

/**
 * @brief Set MultplyAppflash func support with LIN and Compress.
 *
 * @par Description:
 * @attention
 * <ul>
 * <li>support MultplyAppflash func.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval void.
 * @see
 * @since 2025
 */
extern void LinCompressMultyAppSupport(void);

/**
 * @brief Set StayInBootDisable func support.
 *
 * @par Description:
 * @attention
 * <ul>
 * <li>support StayInBootDisable func.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval void.
 * @see
 * @since 2025
 */
extern void StayInBootDisable(void);

/**
 * @brief Clear stay in boot Flag to 0.
 *
 * @par Description:
 * Clear stay in boot Flag(31 01 DD01) to 0.
 *
 * @attention
 * <ul>
 * <li>This API is called to clear the stay in boot flag after the stay in boot flag is used.</li>
 * </ul>
 *
 * @param NA.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void StayInBootFlagClear(void);

/**
 * @brief UDS Send 78 Pending Message.
 *
 * @par Description:
 * UDS Send 78 Pending Message.
 *
 * @attention
 * <ul>
 * <li>This API is called to Send 78 Pending Message.</li>
 * </ul>
 *
 * @param serviceID [IN] Type #uint8 Service Id(only support 31/36), When the service waiting time exceeds P2Server 5s.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void UdsPendingMessageSend(uint8 serviceID);

/**
 * @brief UDS Send Image Information.
 *
 * @par Description:
 * UDS Send Image Information.
 *
 * @attention
 * <ul>
 * <li>If Boot want get Image Information, this interface must be implemented.</li>
 * </ul>
 *
 * @param addr   [IN] Type #uint32 Image address.
 * @param size   [IN] Type #uint32 Image size.
 *
 * @retval NA.
 * @see
 * @since 2023
 */
extern void UdsImageInformationSend(uint32 addr, uint32 size);

/**
 * @brief Provide authentic information about the software image.
 *
 * @par Description:
 * Provide authentic information about the software image.
 *
 * @attention
 * <ul>
 * <li> This API is used to update the software image information of a component.
 *      In the compressed upgrade scenario, the actual address and size of the software
 *      image are passed as input parameters.
 *      The image information is used for calculating the software verification information field. </li>
 * </ul>
 *
 * @param addr   [IN] Type #uint32 Image address.
 * @param size   [IN] Type #uint32 Image size.
 *
 * @retval NA.
 * @see
 * @since 2026
 */
extern void ProvideSoftwareImageInfo(uint32 addr, uint32 size);

/**
 * @brief Get System current time(ms).
 *
 * @par Description:
 * Get System current time(ms).
 *
 * @attention
 * <ul>
 * <li>If the system clock is implemented in polling mode,
 *   this interface needs to be implemented to obtain the current system time.
 *   If the system clock is implemented in interrupt mode, ignore this interface.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval #uint32   The current time(ms) of system.
 * @see
 * @since 2024
 */
extern uint32 GetCurrentTime(void);

/******************** Class：IIC ********************/
/**
 * @brief IICIf RxIndication.
 *
 * @par Description:
 * After receiving IIC packets, the IIC driver invokes this interface to transfer the packets to the IICIf layer.
 *
 * @attention
 * <ul>
 * <li>Called in the IIC write handler.</li>
 * </ul>
 *
 * @param slaveNodeAddress     [IN] Type #uint8              The node address of slave.
 * @param pduPtr               [IN] Type #IICIfPduType *     The detail information of packets.
 *
 * @retval #uint8 The result of recieving IIC packets from IIC driver, 0:success 1:failed.
 * @see
 * @since 2024
 */
extern uint8 IICIf_RxIndication(uint8 slaveNodeAddress, IICIfPduType *pduPtr);

/**
 * @brief IICIf TriggerTransmit.
 *
 * @par Description:
 * When I2C packets need to be sent, the IIC driver invokes this interface to copy the packets from IICIf layer.
 *
 * @attention
 * <ul>
 * <li>Called in the IIC read handler.</li>
 * </ul>
 *
 * @param slaveNodeAddress     [IN]  Type #uint8              The node address of slave.
 * @param pduPtr               [IN]  Type #IICIfPduType *     The detail information of packets.
 * @param pduPtr               [OUT] Type #IICIfPduType *     Actual the detail information of packets.
 *
 * @retval #uint8 The result of sending IIC packets to the IIC driver, 0:success 1:failed.
 * @see
 * @since 2024
 */
extern uint8 IICIf_TriggerTransmit(uint8 slaveNodeAddress, IICIfPduType *pduPtr);

/**
 * @brief IICIf TxConfirmation.
 *
 * @par Description:
 * After packets are transmitted, the IIC driver invokes this interface to send confirmation to the IIC layer.
 *
 * @attention
 * <ul>
 * <li>At the end of hardware transmission, need to call IICIf_TxConfirmation.</li>
 * </ul>
 *
 * @param channelId       [IN] Type #uint8   channel Id in IICIf module, allways '0u' is accepted.
 *
 * @retval NA.
 * @see
 * @since 2024
 */
extern void IICIf_TxConfirmation(uint8 channelId);

/**
 * @brief SwitchRunningArea.
 *
 * @par Description:
 * Switch the app running area($31 01 0207).
 *
 * @attention
 * <ul>
 * <li>This API causes the app running area jump to another one.</li>
 * </ul>
 *
 * @param targetArea       [IN] Type #uint8   the target app running area to be switched.
 *
 * @retval #uint8 The result of switching app running area, 0:success 1:failed.
 * @see
 * @since 2024
 */
extern uint8 SwitchRunningArea(uint8 targetArea);

/**
 * @brief PreventAutocutArea.
 *
 * @par Description:
 * Prevent auto cut area callback($31 01 DD0F).
 *
 * @attention
 * <ul>
 * <li>This API Prevent auto cut area callback.</li>
 * </ul>
 *
 * @param NA
 *
 * @retval #uint8 The result of prevent auto cut area, 0:success 1:failed.
 * @see
 * @since 2025
 */
extern uint8 PreventAutocutArea(void);

/**
 * @brief Recover ECC fault.
 *
 * @par Description:
 * Recover ECC fault callback. When an ECC error occurs in EEP domain,
 * this function reads valid data before the error address, erases the
 * sector, and writes back the valid data to recover from the ECC fault.
 *
 * @attention
 * <ul>
 * <li>This API must be called when ECC fault is detected in EEP domain.</li>
 * <li>The errorAddress must be within EEP domain range.</li>
 * </ul>
 *
 * @param[in] errorAddress - The ECC error address in EEP domain.
 *
 * @retval #uint8 The result of ECC fault recovery, 0: success, 1: failed.
 * @see
 * @since 2026
 */
extern uint8 Eep_RecoverEccFault(uint32 errorAddress);
#endif /* XSDK_API_H */
