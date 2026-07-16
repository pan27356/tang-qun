/**
 * @file mbedtls_config_rsa3072_pss.h
 * @brief Minimal mbedTLS options for RSA-3072 PSS-SHA256 verify only.
 *        Copy/adapt into your project's mbedtls_config.h.
 */
#ifndef MBEDTLS_CONFIG_RSA3072_PSS_H
#define MBEDTLS_CONFIG_RSA3072_PSS_H

#define MBEDTLS_RSA_C
#define MBEDTLS_BIGNUM_C
#define MBEDTLS_OID_C
#define MBEDTLS_MD_C
#define MBEDTLS_SHA256_C
#define MBEDTLS_PKCS1_V21

#define MBEDTLS_PLATFORM_C
#define MBEDTLS_PLATFORM_MEMORY
#define MBEDTLS_PLATFORM_NO_STD_FUNCTIONS

/* Optional: reduce code size */
/* #define MBEDTLS_RSA_NO_CRT */

#endif
