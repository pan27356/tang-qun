/**
 * @file rsa3072_pss.h
 * @brief RSA-3072 RSASSA-PSS-SHA256 signature verification (mbedTLS).
 *
 * Public key layout matches XSdk_api.h CryptoSignatureVerify():
 *   pubKey[0..383]  = modulus N (big-endian, 384 bytes)
 *   pubKey[384..387] = exponent E (big-endian, 4 bytes, typically 0x00 0x01 0x00 0x01)
 *
 * Required mbedTLS modules (mbedTLS 2.x):
 *   MBEDTLS_RSA_C, MBEDTLS_BIGNUM_C, MBEDTLS_OID_C
 *   MBEDTLS_PKCS1_V21, MBEDTLS_MD_C, MBEDTLS_SHA256_C
 *
 * Link: rsa.c, bignum.c, oid.c, md.c, sha256.c, platform_util.c
 */

#ifndef RSA3072_PSS_H
#define RSA3072_PSS_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define RSA3072_KEY_BYTES       384U
#define RSA3072_PUBKEY_BYTES    388U   /* N(384) + E(4) */
#define RSA3072_SIG_BYTES       384U
#define SHA256_DIGEST_LEN       32U

/** Verification result: 0 = pass, non-zero = fail. */
typedef uint8_t Rsa3072Pss_Result;

#define RSA3072_PSS_OK              0U
#define RSA3072_PSS_ERR_PARAM       1U
#define RSA3072_PSS_ERR_MBEDTLS     2U

/**
 * @brief Verify RSA-3072 / PSS / SHA-256 signature against a pre-computed hash.
 *
 * @param digestPtr     SHA-256 digest (32 bytes), already computed.
 * @param signaturePtr  Signature (384 bytes, big-endian).
 * @param pubKeyPtr     Public key (388 bytes: N + E).
 *
 * @return RSA3072_PSS_OK on success.
 */
Rsa3072Pss_Result Rsa3072Pss_Verify(const uint8_t *digestPtr,
                                    const uint8_t *signaturePtr,
                                    const uint8_t *pubKeyPtr);

/**
 * @brief Same as Rsa3072Pss_Verify but with explicit lengths (for API compatibility).
 */
Rsa3072Pss_Result Rsa3072Pss_VerifyEx(const uint8_t *digestPtr,
                                      uint32_t digestLen,
                                      const uint8_t *signaturePtr,
                                      uint32_t signatureLen,
                                      const uint8_t *pubKeyPtr,
                                      uint32_t pubKeyLen);

#ifdef __cplusplus
}
#endif

#endif /* RSA3072_PSS_H */
