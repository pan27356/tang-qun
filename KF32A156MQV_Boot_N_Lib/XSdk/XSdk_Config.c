#include "../../EHY26_MAS_0618_Boot/XSdk_api.h"
#include "XSdk_Config.h"

const uint32 g_triedProgramMaxCount = TRIED_PROGRAM_MAXCOUNT;
const uint32 g_allowProgramMaxCount = ALLOW_PROGRAM_MAXCOUNT;

const IMAGE_ZoneInfo g_imageZoneInfo =
{
    ApplicationAddress,                 /* appStartAddr */
    XSDK_APP_PARTITION_END_ADDR,        /* appEndAddr */
    XSDK_APP_PARTITION_END_ADDR,        /* calStartAddr, no calibration */
    XSDK_APP_PARTITION_END_ADDR,        /* calEndAddr */
    XSDK_FLS_DRV_START_ADDR,            /* flsDrvStartAddr */
    XSDK_FLS_DRV_END_ADDR,              /* flsDrvEndAddr */
    XSDK_APP_PARTITION_END_ADDR,        /* appBStartAddr, no A/B partition */
    XSDK_APP_PARTITION_END_ADDR,        /* appBEndAddr */
    XSDK_APP_PARTITION_END_ADDR,        /* calBStartAddr */
    XSDK_APP_PARTITION_END_ADDR         /* calBEndAddr */
};
