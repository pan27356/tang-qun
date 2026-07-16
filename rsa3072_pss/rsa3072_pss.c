/**
 * @file rsa3072_pss.c
 * @brief RSA-3072 RSASSA-PSS-SHA256 verify — mbedTLS backend.
 */

#include "rsa3072_pss.h"

#include "mbedtls/rsa.h"
#include "mbedtls/md.h"
#include "mbedtls/bignum.h"

static Rsa3072Pss_Result rsa3072_pss_verify_internal(const uint8_t *digestPtr,
                                                     uint32_t digestLen,
                                                     const uint8_t *signaturePtr,
                                                     uint32_t signatureLen,
                                                     const uint8_t *pubKeyPtr,
                                                     uint32_t pubKeyLen)
{
    mbedtls_rsa_context rsa;
    int ret;
    size_t sig_len;

    if ((digestPtr == NULL) || (signaturePtr == NULL) || (pubKeyPtr == NULL)) {
        return RSA3072_PSS_ERR_PARAM;
    }
    if ((digestLen != SHA256_DIGEST_LEN) ||
        (signatureLen != RSA3072_SIG_BYTES) ||
        (pubKeyLen != RSA3072_PUBKEY_BYTES)) {
        return RSA3072_PSS_ERR_PARAM;
    }

    mbedtls_rsa_init(&rsa);

#if defined(MBEDTLS_VERSION_NUMBER) && (MBEDTLS_VERSION_NUMBER >= 0x03000000)
    ret = mbedtls_rsa_import_raw(&rsa,
                                 pubKeyPtr,
                                 RSA3072_KEY_BYTES,
                                 NULL, 0,
                                 NULL, 0,
                                 NULL, 0,
                                 pubKeyPtr + RSA3072_KEY_BYTES,
                                 RSA3072_PUBKEY_BYTES - RSA3072_KEY_BYTES);
    if (ret == 0) {
        ret = mbedtls_rsa_complete(&rsa);
    }
#else
    ret = mbedtls_mpi_read_binary(&rsa.N, pubKeyPtr, RSA3072_KEY_BYTES);
    if (ret == 0) {
        ret = mbedtls_mpi_read_binary(&rsa.E,
                                      pubKeyPtr + RSA3072_KEY_BYTES,
                                      RSA3072_PUBKEY_BYTES - RSA3072_KEY_BYTES);
    }
    if (ret == 0) {
        rsa.len = (mbedtls_mpi_size(&rsa.N) > 0U) ?
                  mbedtls_mpi_size(&rsa.N) : RSA3072_KEY_BYTES;
    }
#endif

    if (ret != 0) {
        mbedtls_rsa_free(&rsa);
        return RSA3072_PSS_ERR_MBEDTLS;
    }

#if defined(MBEDTLS_VERSION_NUMBER) && (MBEDTLS_VERSION_NUMBER >= 0x03000000)
    ret = mbedtls_rsa_set_padding(&rsa, MBEDTLS_RSA_PKCS_V21, MBEDTLS_MD_SHA256);
#else
    mbedtls_rsa_set_padding(&rsa, MBEDTLS_RSA_PKCS_V21, MBEDTLS_MD_SHA256);
#endif

    sig_len = mbedtls_rsa_get_len(&rsa);
    if (sig_len != RSA3072_SIG_BYTES) {
        mbedtls_rsa_free(&rsa);
        return RSA3072_PSS_ERR_PARAM;
    }

#if defined(MBEDTLS_VERSION_NUMBER) && (MBEDTLS_VERSION_NUMBER >= 0x03000000)
    ret = mbedtls_rsa_rsassa_pss_verify(&rsa,
                                        MBEDTLS_MD_SHA256,
                                        digestLen,
                                        digestPtr,
                                        signaturePtr);
#else
    ret = mbedtls_rsa_rsassa_pss_verify(&rsa,
                                        NULL,
                                        NULL,
                                        MBEDTLS_MD_SHA256,
                                        digestLen,
                                        digestPtr,
                                        signaturePtr);
#endif

    mbedtls_rsa_free(&rsa);

    return (ret == 0) ? RSA3072_PSS_OK : RSA3072_PSS_ERR_MBEDTLS;
}

Rsa3072Pss_Result Rsa3072Pss_Verify(const uint8_t *digestPtr,
                                    const uint8_t *signaturePtr,
                                    const uint8_t *pubKeyPtr)
{
    return rsa3072_pss_verify_internal(digestPtr,
                                       SHA256_DIGEST_LEN,
                                       signaturePtr,
                                       RSA3072_SIG_BYTES,
                                       pubKeyPtr,
                                       RSA3072_PUBKEY_BYTES);
}

Rsa3072Pss_Result Rsa3072Pss_VerifyEx(const uint8_t *digestPtr,
                                      uint32_t digestLen,
                                      const uint8_t *signaturePtr,
                                      uint32_t signatureLen,
                                      const uint8_t *pubKeyPtr,
                                      uint32_t pubKeyLen)
{
    return rsa3072_pss_verify_internal(digestPtr,
                                       digestLen,
                                       signaturePtr,
                                       signatureLen,
                                       pubKeyPtr,
                                       pubKeyLen);
}
