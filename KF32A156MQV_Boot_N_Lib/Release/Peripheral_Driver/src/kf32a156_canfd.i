# 1 "../Peripheral_Driver/src/kf32a156_canfd.c"
# 1 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Release//"
# 1 "<command-line>"
# 1 "../Peripheral_Driver/src/kf32a156_canfd.c"
# 26 "../Peripheral_Driver/src/kf32a156_canfd.c"
# 1 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_rst.h" 1
# 22 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_rst.h"
# 1 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h" 1
# 29 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
# 1 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdint.h" 1
# 16 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdint.h"
# 1 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stddef.h" 1
# 24 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stddef.h"
typedef int ptrdiff_t;





typedef unsigned int size_t;




typedef unsigned short wchar_t;
# 17 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdint.h" 2




typedef signed char int8_t;
typedef unsigned char uint8_t;
typedef short int16_t;
typedef unsigned short uint16_t;
typedef int int32_t;
typedef unsigned int uint32_t;
typedef long long int64_t;
typedef unsigned long long uint64_t;


typedef signed char int_least8_t;
typedef unsigned char uint_least8_t;
typedef short int_least16_t;
typedef unsigned short uint_least16_t;
typedef int int_least32_t;
typedef unsigned int uint_least32_t;
typedef long long int_least64_t;
typedef unsigned long long uint_least64_t;





typedef char int_fast8_t;
typedef unsigned char uint_fast8_t;
typedef short int_fast16_t;
typedef unsigned short uint_fast16_t;
typedef int int_fast32_t;
typedef unsigned int uint_fast32_t;
typedef long long int_fast64_t;
typedef unsigned long long uint_fast64_t;
# 60 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdint.h"
  typedef int intptr_t;
# 69 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdint.h"
  typedef unsigned int uintptr_t;




typedef long long intmax_t;
typedef unsigned long long uintmax_t;
# 30 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h" 2
# 44 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef enum
{
    FALSE = 0,
    TRUE = !FALSE
} FunctionalState;



typedef enum
{
    RESET = 0,
    SET = !RESET
} FlagStatus, INTStatus;


typedef enum
{
    FAILURE = 0,
    SUCCESS = !FAILURE
} RetStatus;


typedef enum
{
    DISABLE = 0,
    ENABLE = !DISABLE
} AbleStatus;




typedef enum
{
    DIR_DOWN = 0,
    DIR_UP = !DIR_DOWN
} DIRStatus;







typedef enum
{
    INT_Initial_SP = 0,
    INT_Reset = 1,
    INT_NMI = 2,
    INT_HardFault = 3,
    INT_Reserved4 = 4,
    INT_StackFault = 5,
    INT_AriFault = 6,
    INT_Reserved7 = 7,
    INT_Reserved8 = 8,
    INT_Reserved9 = 9,
    INT_Reserved10 = 10,
    INT_SVCAll = 11,
    INT_Reserved12 = 12,
    INT_Reserved13 = 13,
    INT_SoftSV = 14,
    INT_SysTick = 15,
    INT_WWDT = 16,
    INT_EINT16 = 17,
    INT_EINT0 = 18,
    INT_EINT1 = 19,
    INT_EINT2 = 20,
    INT_EINT3 = 21,
    INT_EINT4 = 22,
    INT_EINT9TO5 = 23,
    INT_EINT15TO10 = 24,
    INT_T1 = 25,
    INT_T3 = 26,
    INT_T5 = 27,
    INT_T6 = 28,
    INT_QEI0 = 29,
    INT_QEI1 = 30,
    INT_T7 = INT_QEI0,
    INT_T8 = INT_QEI1,
    INT_ECFGL = 31,
    INT_CAN4 = 32,
    INT_T14 = 33,
    INT_RNG = 34,
    INT_FDC2 = 35,
    INT_EXIC = 36,
    INT_ADC0 = 37,
    INT_ADC1 = 38,
    INT_CFGL = 39,
    INT_T11 = 40,
    INT_T0 = 41,
    INT_DMA0 = 42,
    INT_CMP = 43,
    INT_USART0 = 44,
    INT_USART1 = 45,
    INT_SPI0 = 46,
    INT_SPI1 = 47,
    INT_DMA1 = 48,
    INT_EINT19TO17 = 49,
    INT_CANFD6 = 50,
    INT_CANFD7 = 51,
    INT_FDC0 = 52,
    INT_FDC1 = 53,
    INT_EINT31TO20 = 54,
    INT_ECC = 55,
    INT_OSC = 56,
    INT_CLK = INT_OSC,
    INT_I2C0 = 57,
    INT_I2C1 = 58,
    INT_I2C2 = 59,
    INT_T12 = 60,
    INT_T2 = 61,
    INT_T4 = 62,
    INT_T13 = 63,
    INT_USART2 = 64,
    INT_T16 = 65,
    INT_USART4 = 66,
    INT_SPI2 = 67,
    INT_SPI3 = 68,
    INT_ADC2 = 69,
    INT_T18 = 70,
    INT_T19 = 71,
    INT_HRCAP0 = 72,
    INT_WKP1 = 73,
    INT_WKP2 = INT_WKP1,
    INT_WKP3 = INT_WKP1,
    INT_WKP4 = INT_WKP1,
    INT_WKP5 = INT_WKP1,
    INT_HRCAP1 = 74,
    INT_T21 = 75,
    INT_I2C3 = 76,
    INT_USART5 = 77,
    INT_HRCAP2 = 78,
    INT_USART7 = 79
} InterruptIndex;
# 188 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct GPIO_MenMap
{
    volatile const uint32_t PIR;
    volatile uint32_t POR;
    volatile uint32_t PUR;
    volatile uint32_t PDR;
    volatile uint32_t PODR;
    volatile uint32_t PMOD;
    volatile uint32_t OMOD;
    volatile uint32_t LOCK;
    volatile uint32_t RMP[2];
    volatile uint32_t RESERVED[3];
    volatile uint32_t RMP_MSB;
} GPIO_SFRmap;
# 902 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct IONMI_MenMap
{
    volatile uint32_t RESERVED[15];
    volatile uint32_t CTLR;
} IONMI_SFRmap;
# 960 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct OSC_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t INT;
    volatile uint32_t CTL2;
    volatile uint32_t HFOSCCAL0;
    volatile uint32_t HFOSCCAL1;
} OSC_SFRmap;


typedef struct PLL_MenMap
{
    volatile uint32_t CTL;
} PLL_SFRmap;
# 1282 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct INT_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t EIE0;
    uint32_t RESERVED1;
    volatile uint32_t EIE1;
    uint32_t RESERVED2;
    volatile uint32_t EIE2;
    uint32_t RESERVED3;
    volatile uint32_t EIF0;
    uint32_t RESERVED4;
    volatile uint32_t EIF1;
    uint32_t RESERVED5;
    volatile uint32_t EIF2;
    uint32_t RESERVED6;
    volatile uint32_t IP0;
    volatile uint32_t IP1;
    volatile uint32_t IP2;
    volatile uint32_t IP3;
    volatile uint32_t IP4;
    volatile uint32_t IP5;
    volatile uint32_t IP6;
    volatile uint32_t IP7;
    volatile uint32_t IP8;
    volatile uint32_t IP9;
    volatile uint32_t IP10;
    volatile uint32_t IP11;
    volatile uint32_t IP12;
    volatile uint32_t IP13;
    volatile uint32_t IP14;
    volatile uint32_t IP15;
    volatile uint32_t IP16;
    volatile uint32_t IP17;
    volatile uint32_t IP18;
    volatile uint32_t EINTMASK;
    volatile uint32_t EINTRISE;
    volatile uint32_t EINTFALL;
    volatile uint32_t EINTF;
    volatile uint32_t EINTLVL;
    volatile uint32_t EINTSS0;
    volatile uint32_t EINTSS1;
    volatile uint32_t CTL1;
} INT_SFRmap;
# 2722 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct SYSCTL_MemMap
{
    volatile uint32_t PSW;
    volatile uint32_t MCTL;
    volatile uint32_t ARCTL;
    volatile uint32_t VECTOFF;
    uint32_t RESEVRVE1;
    volatile uint32_t RAMSPA;
    volatile uint32_t MEMCTL;
    volatile uint32_t MSPSPA;
    volatile uint32_t PSPSPA;
} SYSCTL_SFRmap;
# 2875 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct DMA_MenMap
{
    union
    {
        struct
        {
            volatile uint32_t CTLR1;
            volatile uint32_t CTLR2;
            volatile uint32_t CTLR3;
            volatile uint32_t CTLR4;
            volatile uint32_t CTLR5;
            volatile uint32_t CTLR6;
            volatile uint32_t CTLR7;
        };
        volatile uint32_t CTLR[7];
    };
    uint32_t RESERVED1;

    union
    {
        struct
        {
            volatile uint32_t PADDR1;
            volatile uint32_t PADDR2;
            volatile uint32_t PADDR3;
            volatile uint32_t PADDR4;
            volatile uint32_t PADDR5;
            volatile uint32_t PADDR6;
            volatile uint32_t PADDR7;
        };
        volatile uint32_t PADDR[7];
    };
    uint32_t RESERVED2;

    union
    {
        struct
        {
            volatile uint32_t MADDR1;
            volatile uint32_t MADDR2;
            volatile uint32_t MADDR3;
            volatile uint32_t MADDR4;
            volatile uint32_t MADDR5;
            volatile uint32_t MADDR6;
            volatile uint32_t MADDR7;
        };
        volatile uint32_t MADDR[7];
    };
    uint32_t RESERVED3;

    union
    {
        struct
        {
            volatile const uint32_t CPAR1;
            volatile const uint32_t CPAR2;
            volatile const uint32_t CPAR3;
            volatile const uint32_t CPAR4;
            volatile const uint32_t CPAR5;
            volatile const uint32_t CPAR6;
            volatile const uint32_t CPAR7;
        };
        volatile const uint32_t CPAR[7];
    };
    uint32_t RESERVED4;

    union
    {
        struct
        {
            volatile const uint32_t CMAR1;
            volatile const uint32_t CMAR2;
            volatile const uint32_t CMAR3;
            volatile const uint32_t CMAR4;
            volatile const uint32_t CMAR5;
            volatile const uint32_t CMAR6;
            volatile const uint32_t CMAR7;
        };
        volatile const uint32_t CMAR[7];
    };
    uint32_t RESERVED5;

    union
    {
        struct
        {
            volatile const uint32_t NCT1;
            volatile const uint32_t NCT2;
            volatile const uint32_t NCT3;
            volatile const uint32_t NCT4;
            volatile const uint32_t NCT5;
            volatile const uint32_t NCT6;
            volatile const uint32_t NCT7;
        };
        volatile const uint32_t NCT[7];
    };
    uint32_t RESERVED6;

    volatile uint32_t LIFR;
    volatile uint32_t LIER;
    volatile uint32_t REMAP;
} DMA_SFRmap;
# 3546 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct SYSTICK_MemMap
{
    volatile uint32_t CTL;
    volatile uint32_t RELOAD;
    volatile uint32_t CV;
    volatile uint32_t CALI;
} SYSTICK_SFRmap;
# 3604 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct BTIM_MemMap
{
    volatile uint32_t CNT;
    volatile uint32_t CTL1;
    volatile uint32_t CTL2;
    volatile uint32_t PRSC;
    volatile uint32_t PPX;
    volatile uint32_t DIER;
    volatile const uint32_t SR;
    volatile uint32_t SRIC;
} BTIM_SFRmap;
# 3780 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct GPTIM_MemMap
{
    volatile uint32_t CNT;
    volatile uint32_t CTL1;
    volatile uint32_t CTL2;
    volatile uint32_t PRSC;
    volatile uint32_t PPX;
    volatile uint32_t UDTIM;
    uint32_t RESERVED1[2];
    volatile const uint32_t CCPXC1;
    volatile const uint32_t CCPXC2;
    volatile const uint32_t CCPXC3;
    volatile const uint32_t CCPXC4;
    volatile uint32_t CCPXSRIC;
    volatile const uint32_t CCPXDF;
    uint32_t RESERVED2[2];
    volatile uint32_t CCPXCTL1;
    volatile uint32_t CCPXR1;
    volatile uint32_t CCPXR2;
    volatile uint32_t CCPXR3;
    volatile uint32_t CCPXR4;
    volatile uint32_t CCPXCTL2;
    volatile uint32_t CCPXCTL3;
    volatile uint32_t CCPXEGIF;
} GPTIM_SFRmap, CCP_SFRmap;
# 4257 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct ATIM_MemMap
{
    volatile uint32_t TXCNT;
    volatile uint32_t TZCNT;
    volatile uint32_t TXPPX;
    volatile uint32_t TZPPZ;
    volatile uint32_t TXPRSC;
    volatile uint32_t TZPRSC;
    volatile uint32_t TXCCR0;
    volatile uint32_t TXCCR1;
    volatile uint32_t TZCCR0;
    volatile uint32_t TXCTL;
    volatile uint32_t TZCTL;
    volatile uint32_t PXPDCTL;
    volatile uint32_t PXASCTL;
    volatile uint32_t TXCCTCTL;
    volatile uint32_t TZCCTCTL;
    uint32_t RESERVED0;
    volatile uint32_t COMH1;
    volatile uint32_t COML1;
    volatile uint32_t FAUCTL1;
    volatile uint32_t DITCTL;
    volatile uint32_t COMH2;
    volatile uint32_t COML2;
    volatile uint32_t FAUCTL2;
    volatile uint32_t CCRCTL;
    volatile uint32_t COMH3;
    volatile uint32_t COML3;
    volatile uint32_t FAUCTL3;
    uint32_t RESERVED1;
    volatile uint32_t COMH4;
    volatile uint32_t COML4;
    volatile uint32_t FAUCTL4;
    uint32_t RESERVED2;
    volatile uint32_t ECCPXCTL1;
    volatile uint32_t ECCPXR1;
    volatile uint32_t ECCPXR2;
    volatile uint32_t ECCPXR3;
    volatile uint32_t ECCPXR4;
    volatile uint32_t PXUDCTL;
    volatile uint32_t ECCPXCTL2;
    volatile uint32_t PXDTCTL;
    volatile uint32_t PWMXOC;
    volatile uint32_t PXATRCTL;
    volatile uint32_t PXASCTL0;
    volatile uint32_t PXASCTL1;
    volatile uint32_t ZPDCTL0;
    volatile uint32_t ZPDCTL1;
    volatile uint32_t ZPDPORT;
    volatile uint32_t ECCPXIE;
    volatile uint32_t ECCPXEGIF;
    volatile uint32_t TXUDTIM;
    volatile uint32_t TZUDTIM;
    volatile const uint32_t ECCPXDF;
    volatile const uint32_t ECCPXC1;
    volatile const uint32_t ECCPXC2;
    volatile const uint32_t ECCPXC3;
    volatile const uint32_t ECCPXC4;
    uint32_t RESERVED3;
    volatile uint32_t ECCPXDE;
    volatile uint32_t ECCPXSRIC;
    volatile uint32_t ECCPXCTL3;
} ATIM_SFRmap, ECCP_SFRmap;
# 5129 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct EPWM_MemMap
{
    volatile uint32_t CNT;
    volatile uint32_t PHS;
    volatile uint32_t PPX;
    volatile uint32_t PRSC;
    volatile uint32_t CTL;
    volatile uint32_t RA;
    volatile uint32_t RB;
    volatile uint32_t CTLA;
    volatile uint32_t CTLB;
    volatile uint32_t DBCTL;
    volatile uint32_t DBT;
    volatile uint32_t PCCTL;
    volatile uint32_t PXASCTL;
    volatile uint32_t ETCTL;
    volatile uint32_t IE;
    volatile const uint32_t IF;
    volatile uint32_t IC;
    volatile uint32_t DE;
    volatile const uint32_t DF;
    uint32_t RESERVED0;
    volatile uint32_t HRPWMCTL;
    volatile uint32_t HRCMP;
    volatile const uint32_t CAP;
    volatile uint32_t RC;
    volatile uint32_t RD;
    volatile uint32_t UDCTL;
} EPWM_SFRmap;
# 5787 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct HRCAP_MenMap
{
    volatile uint32_t CTL;
    volatile const uint32_t COUNTER;
    volatile const uint32_t RISE[2];
    volatile const uint32_t FALL[2];
    volatile const uint32_t HRRISE[2];
    volatile const uint32_t HRFALL[2];
    volatile const uint32_t SR;
    volatile uint32_t SRIC;
    volatile uint32_t IFRC;
} HRCAP_SFRmap;
# 5946 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct QEI_MenMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t CNT;
    volatile uint32_t PPX;
    volatile uint32_t PRSC;
    volatile uint32_t DIER;
} QEI_SFRmap;
# 6064 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct ADC_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t SCANSQ0;
    volatile uint32_t SCANSQ1;
    volatile uint32_t SCANSQ2;
    volatile uint32_t HSCANSQ;
    volatile uint32_t WDH;
    volatile uint32_t WDL;
    volatile const uint32_t DATA;
    volatile const uint32_t HPDATA0;
    volatile const uint32_t HPDATA1;
    volatile const uint32_t HPDATA2;
    volatile const uint32_t HPDATA3;
    volatile uint32_t HPDOFF0;
    volatile uint32_t HPDOFF1;
    volatile uint32_t HPDOFF2;
    volatile uint32_t HPDOFF3;
    volatile uint32_t SCANSQ3;
    uint32_t RESERVED[2];
    volatile uint32_t STATE;
    volatile uint32_t DELAY;
    volatile uint32_t SCANCTL;
} ADC_SFRmap;
# 6769 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct DAC_MemMap
{
    volatile uint32_t CTL;
    volatile uint32_t DAHD;
    volatile const uint32_t DATA;
    volatile uint32_t CTL1;
    uint32_t RESERVED;
    volatile uint32_t CAL;
} DAC_SFRmap;
# 6936 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct CMP_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t CTL2;
    volatile uint32_t CTL3;
    volatile uint32_t CTL4;
    volatile uint32_t CTL5;
    volatile uint32_t TRIM0;
    volatile uint32_t TRIM1;
    volatile uint32_t TRIM2;
    volatile uint32_t TRIM3;
} CMP_SFRmap;
# 7369 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct OP_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t TRIM0;
    volatile uint32_t TRIM1;
    volatile uint32_t TRIM2;
    volatile uint32_t TRIM3;
} OP_SFRmap;
# 7664 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct USART_MemMap
{
    volatile uint32_t CTLR;
    volatile uint32_t BRGR;
    volatile uint32_t STR;
    union
    {
        volatile uint32_t TBUFR;
        volatile const uint32_t RBUFR;
    };
    volatile uint32_t U7816R;
    volatile uint32_t IER;
    volatile uint32_t ADM;
} USART_SFRmap;
# 8012 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct SPI_MemMap
{
    volatile uint32_t BRGR;
    volatile uint32_t CTLR;
    volatile uint32_t BUFR;
    volatile uint32_t STR;
} SPI_SFRmap;
# 8171 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct I2C_MemMap
{
    volatile uint32_t CTLR;
    volatile uint32_t SR;
    volatile uint32_t BUFR;
    volatile uint32_t ADDR0;
    volatile uint32_t BRGR;
    volatile uint32_t ADDR1;
    volatile uint32_t ADDR2;
    volatile uint32_t ADDR3;
    volatile uint32_t IER;
} I2C_SFRmap;
# 8433 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef union
{
    struct
    {
        struct
        {
            volatile uint32_t DLC :4;
            volatile uint32_t RESERVED0 :2;
            volatile uint32_t RTR :1;
            volatile uint32_t IDE :1;
            volatile uint32_t RESERVED1 :24;

        } TXINFR;
        struct
        {
            volatile uint32_t DATA1 :8;
            volatile uint32_t DATA0 :8;
            volatile uint32_t RESERVED0 :5;
            volatile uint32_t ID :11;
        } TXDATA0;
        struct
        {
            volatile uint32_t DATA5 :8;
            volatile uint32_t DATA4 :8;
            volatile uint32_t DATA3 :8;
            volatile uint32_t DATA2 :8;
        } TXDATA1;
        struct
        {
            volatile uint32_t RESERVED0 :8;
            volatile uint32_t RESERVED1 :8;
            volatile uint32_t DATA7 :8;
            volatile uint32_t DATA6 :8;
        } TXDATA2;
    } SFF;
    struct
    {
        struct
        {
            volatile uint32_t DLC :4;
            volatile uint32_t RESERVED0 :2;
            volatile uint32_t RTR :1;
            volatile uint32_t IDE :1;
            volatile uint32_t RESERVED1 :24;
        } TXINFR;
        struct
        {
            volatile uint32_t RESERVED :3;
            volatile uint32_t ID :29;
        } TXDATA0;
        struct
        {
            volatile uint32_t DATA3 :8;
            volatile uint32_t DATA2 :8;
            volatile uint32_t DATA1 :8;
            volatile uint32_t DATA0 :8;
        } TXDATA1;
        struct
        {
            volatile uint32_t DATA7 :8;
            volatile uint32_t DATA6 :8;
            volatile uint32_t DATA5 :8;
            volatile uint32_t DATA4 :8;
        } TXDATA2;
    } EFF;
} CanTxBufferTypeDef;

typedef struct CAN_MemMap
{
    volatile uint32_t CTLR;
    volatile uint32_t BRGR;
    volatile uint32_t RCR;
    volatile uint32_t EROR;
    volatile uint32_t ACRR;
    volatile uint32_t MSKR;
    volatile uint32_t IER;
    volatile uint32_t IFR;
    union
    {
        struct
        {
            volatile uint32_t INFR;
            volatile uint32_t TX0R;
            volatile uint32_t TX1R;
            volatile uint32_t TX2R;
        };
        CanTxBufferTypeDef CanTxBuffer;
    };
    volatile uint32_t RXDATA0;
    volatile uint32_t RXDATA1;
    volatile uint32_t RXDATA2;
    volatile uint32_t RXDATA3;

} CAN_SFRmap;

typedef struct CAN_FILTER_Map
{
    volatile uint32_t ACR1R;
    volatile uint32_t MSK1R;
    volatile uint32_t ACR2R;
    volatile uint32_t MSK2R;
    volatile uint32_t ACR3R;
    volatile uint32_t MSK3R;
    volatile uint32_t ACR4R;
    volatile uint32_t MSK4R;
    volatile uint32_t ACR5R;
    volatile uint32_t MSK5R;
    volatile uint32_t ACR6R;
    volatile uint32_t MSK6R;
    volatile uint32_t ACR7R;
    volatile uint32_t MSK7R;
    volatile uint32_t ACR8R;
    volatile uint32_t MSK8R;
} CAN_FILTER_SFRmap;
# 9667 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct CANFD_MenMap
{
    volatile uint32_t CTLR0;
    volatile uint32_t BRGR;
    volatile const uint32_t RCR;
    volatile uint32_t EROR;
    volatile uint32_t NOUSE1;
    volatile uint32_t MSKR;
    volatile uint32_t IER;
    volatile uint32_t IFR;
    volatile const uint32_t RX_SET1;
    union
    {
        struct
        {
            uint8_t RX_SET2_1;
            uint8_t RX_SET2_2;
            uint16_t RX_SET2_34;
        };
        struct
        {
            uint32_t RX_SET2;
        };
    };
    union
    {
        volatile const uint8_t RXDATA[64];
        volatile const uint32_t RXDATA_32[16];
    };
    volatile uint32_t TIMER;
    volatile const uint32_t CRC;
    volatile uint32_t NOUSE2;
    volatile uint32_t CTLR1;
    volatile const uint32_t AMSTA;

} CANFD_SFRMap;
# 10207 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct EXIC_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t STATE;
    uint32_t RESERVED1;
    volatile uint32_t WRITEBUF;
    volatile uint32_t READBUF;

} EXIC_SFRmap;
# 10301 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct RTC_MemMap
{
    volatile uint32_t CR;
    volatile uint32_t ALRA;
    volatile uint32_t TMR;
    volatile uint32_t DTR;
    volatile uint32_t ALRB;
    volatile uint32_t TMER;
    volatile uint32_t TCR;
    volatile uint32_t IER;
    volatile uint32_t IFR;
    volatile uint32_t TMBR;
    volatile uint32_t DTBR;
} RTC_SFRmap;
# 10837 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct IWDT_MemMap
{
    volatile uint32_t CTL;
    volatile uint32_t FD;
} IWDT_SFRmap;
# 10886 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct WWDT_MemMap
{
    volatile uint32_t CTL;
    volatile uint32_t CNT;
    volatile uint32_t CTL1;
} WWDT_SFRmap;
# 10965 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct EWDT_MenMap
{
    volatile uint32_t CTL;
    volatile uint32_t CNT;
} EWDT_SFRmap;
# 11051 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct CFGL_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t IFR;
} CFGL_SFRmap;
# 11237 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct ECFGL_MenMap
{
    union
    {
        struct
        {
            volatile uint32_t ECFGL0_CTL;
            volatile uint32_t ECFGL1_CTL;
            volatile uint32_t ECFGL2_CTL;
            volatile uint32_t ECFGL3_CTL;
            volatile uint32_t ECFGL4_CTL;
            volatile uint32_t ECFGL5_CTL;
            volatile uint32_t ECFGL6_CTL;
            volatile uint32_t ECFGL7_CTL;
            volatile uint32_t ECFGL8_CTL;
            volatile uint32_t ECFGL9_CTL;
            volatile uint32_t ECFGL10_CTL;
            volatile uint32_t ECFGL11_CTL;
            volatile uint32_t ECFGL12_CTL;
            volatile uint32_t ECFGL13_CTL;
            volatile uint32_t ECFGL14_CTL;
            volatile uint32_t ECFGL15_CTL;
        };
        volatile uint32_t ECFGL_CTL[16];
    };
    volatile uint32_t SOFTSEL;
    volatile uint32_t FCLK;
    volatile uint32_t IC;
    volatile uint32_t IF;
    volatile uint32_t RFCTL;
    volatile uint32_t FFCTL;
    volatile uint32_t ADC;
    volatile const uint32_t OUT;
} ECFGL_SFRmap;
# 11584 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct RST_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t CTL2;
    volatile uint32_t CTL3;
} RST_SFRmap;
# 11766 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct PCLK_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile uint32_t CTL2;
    volatile uint32_t CTL3;
} PCLK_SFRmap;
# 11948 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct PM_MemMap
{
    volatile uint32_t CTL0;
    volatile uint32_t CTL1;
    volatile const uint32_t STA0;
    volatile const uint32_t STA1;
    volatile uint32_t STAC;
    volatile uint32_t CTL2;
    volatile uint32_t CAL0;
    volatile uint32_t CAL1;
    volatile uint32_t CAL2;
} PM_SFRmap;
# 12427 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct BKP_MemMap
{
    volatile uint32_t CTL;
    volatile uint32_t INT;
    uint32_t RESERVED[14];
    volatile uint32_t DATA[8];
} BKP_SFRmap;
# 12513 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct FLASH_MemMap
{
    volatile uint32_t ISPCON0;
    volatile uint32_t ISPCON1;
    volatile uint32_t ISPCMD;
    volatile uint32_t ISPTRG;
    uint32_t RESERVED1;
    volatile uint32_t CFG;
    uint32_t RESERVED2;
    volatile uint32_t ISPADDR;
    volatile uint32_t STATE;
    uint32_t RESERVED3;
    volatile uint32_t NVMUNLOCK;
    volatile uint32_t PROUNLOCK;
    volatile uint32_t CFGUNLOCK;
    uint32_t RESERVED4;
    volatile uint32_t CSSTART;
    volatile uint32_t CSSTOP;
    volatile uint32_t CSRES[4];
} FLASH_SFRmap;
# 12714 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct CRC_MemMap
{
    volatile uint32_t CTL;
    volatile uint32_t DATA;
    volatile const uint32_t RSLT;
    volatile uint32_t INIT;
    volatile uint32_t PLN;
    volatile uint32_t RXOR;
    volatile uint32_t IDATA;
    volatile const uint32_t TEMP;

} CRC_SFRmap;
# 12769 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct AES_MenMap
{
    volatile uint32_t CTL;
    volatile uint32_t INT;
    uint32_t RESERVED1;
    uint32_t RESERVED2;
    volatile uint32_t INPUT0;
    volatile uint32_t INPUT1;
    volatile uint32_t INPUT2;
    volatile uint32_t INPUT3;
    volatile const uint32_t OUTPUT0;
    volatile const uint32_t OUTPUT1;
    volatile const uint32_t OUTPUT2;
    volatile const uint32_t OUTPUT3;
} AES_SFRmap;
# 12877 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct RNG_MenMap
{
    volatile uint32_t CTL;
    volatile uint32_t STATE;
    volatile const uint32_t SEED;
    volatile const uint32_t DR;
} RNG_SFRmap;
# 12979 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct FlexMUX_MenMap
{
    volatile uint32_t SOU;
    volatile uint32_t TAR;
} FlexMUX_SFRmap;
# 13134 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct FDC_MenMap
{
    volatile uint32_t CTL;
    volatile uint32_t MOD;
    volatile const uint32_t CNT;
    volatile uint32_t IDLY;
    volatile uint32_t CH0CTL;
    volatile uint32_t CH1CTL;
    volatile uint32_t CH2CTL;
    volatile uint32_t CH3CTL;
    uint32_t RESERVED[4];
    volatile uint32_t CH0DLY0;
    volatile uint32_t CH0DLY1;
    volatile uint32_t CH0DLY2;
    uint32_t RESERVED5;
    volatile uint32_t CH1DLY0;
    volatile uint32_t CH1DLY1;
    volatile uint32_t CH1DLY2;
    uint32_t RESERVED6;
    volatile uint32_t CH2DLY0;
    volatile uint32_t CH2DLY1;
    volatile uint32_t CH2DLY2;
    uint32_t RESERVED7;
    volatile uint32_t CH3DLY0;
    volatile uint32_t CH3DLY1;
    volatile uint32_t CH3DLY2;
    uint32_t RESERVED8;
    volatile uint32_t PO0DLY;
    volatile uint32_t PO1DLY;
    volatile uint32_t PO2DLY;
    volatile uint32_t PO3DLY;
} FDC_SFRmap;
# 13633 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct FlexRM_MenMap
{
    volatile uint32_t CTL;
    volatile uint32_t GPSR0;
    volatile uint32_t GPSR1;
    volatile uint32_t GCSR0;
    volatile uint32_t GCSR1;
    volatile uint32_t GCSR2;
} FlexRM_SFRmap;
# 14055 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
typedef struct CACHE_MenMap
{
    volatile uint32_t CTLR;
} CACHE_SFRmap;
# 14114 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/KF32A156.h"
static inline uint32_t SFR_Config(uint32_t SfrMem, uint32_t SfrMask, uint32_t WriteVal)
{
    return ((SfrMem & SfrMask) | (WriteVal));
}
# 23 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_rst.h" 2
# 51 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_rst.h"
void RST_CTL0_Peripheral_Reset_Enable(uint32_t RST_CTL0Periph,
                    FunctionalState NewState);
void RST_CTL1_Peripheral_Reset_Enable(uint32_t RST_CTL1Periph,
                    FunctionalState NewState);
void RST_CTL2_Peripheral_Reset_Enable(uint32_t RST_CTL2Periph,
                    FunctionalState NewState);
void RST_CTL3_Peripheral_Reset_Enable(uint32_t RST_CTL3Periph,
                    FunctionalState NewState);
# 27 "../Peripheral_Driver/src/kf32a156_canfd.c" 2
# 1 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_pclk.h" 1
# 50 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_pclk.h"
void PCLK_CTL0_Peripheral_Clock_Enable (uint32_t PCLK_CTL0_bit,FunctionalState NewState);
void PCLK_CTL1_Peripheral_Clock_Enable (uint32_t PCLK_CTL1_bit,FunctionalState NewState);
void PCLK_CTL2_Peripheral_Clock_Enable (uint32_t PCLK_CTL2_bit,FunctionalState NewState);
void PCLK_CTL3_Peripheral_Clock_Enable (uint32_t PCLK_CTL3_bit,FunctionalState NewState);
# 28 "../Peripheral_Driver/src/kf32a156_canfd.c" 2
# 1 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h" 1
# 23 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h"
# 1 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdlib.h" 1
# 12 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdlib.h"
# 1 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/malloc.h" 1





extern void *calloc(size_t , size_t );





void *realloc(void *ptr_par,size_t n);




extern void free(void * );







extern void *malloc(size_t );
# 13 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdlib.h" 2
# 39 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdlib.h"
typedef struct {
                        int quot;
                        int rem;
                } div_t;

typedef struct {
                        long quot;
                        long rem;
                } ldiv_t;


typedef struct {
                        long long quot;
                        long long rem;
                } lldiv_t;

extern long long llabs ( long long );
extern long long atoll ( const char * );
extern lldiv_t lldiv ( long long, long long );


extern int abs ( int );
extern long labs ( long );
extern void _Exit ( int ) __attribute__((__noreturn__));
extern void exit ( int ) __attribute__((__noreturn__));


extern double atof ( const char * );
extern int atoi ( const char * );
extern long atol ( const char * );



extern void uitoa (unsigned int, char *, unsigned char);
extern void itoa (int, char*, unsigned char);


extern void ultoa (unsigned long, char *, unsigned char);
extern void ltoa (long, char*, unsigned char);
# 96 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdlib.h"
extern void ftoa(float, char*, unsigned char);



extern div_t div ( int, int );
extern ldiv_t ldiv ( long, long );
extern void * bsearch ( const void *, const void *, size_t, size_t,
                                           int (*)( const void *, const void * ) );
extern char * getenv ( const char * );
extern void qsort ( void *, size_t, size_t,
                                           int (*)( const void *, const void * ) );
extern int rand ( void );
extern void srand ( unsigned int );


extern long strtol (const char *st, char **endptr, int base);
extern unsigned long strtoul (const char *st, char **endptr, int base);
extern long long strtoll (const char *st, char **endptr, int base);
extern unsigned long long strtoull (const char *st, char **endptr,int base);
extern float strtof (const char *st, char **endptr);
extern double strtod (const char *st, char **endptr);
# 24 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h" 2
# 1 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/math.h" 1
# 78 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/math.h"
enum
{
 FP_INFINITE,
 FP_NAN,
 FP_NORMAL,
 FP_SUBNORMAL,
 FP_ZERO
};
# 108 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/math.h"
typedef int _LIB_VERSION_TYPE;
extern _LIB_VERSION_TYPE _LIB_VERSION;

extern int signgam;
extern int errno;




extern float sinf ( float );
extern double sin ( double );
extern long double sinl ( long double );
extern float cosf ( float );
extern double cos ( double );
extern long double cosl ( long double );
extern float tanf ( float );
extern double tan ( double );
extern long double tanl ( long double );
extern void sincosf ( float, float *, float * );


extern float sinhf ( float );
extern double sinh ( double );
extern long double sinhl ( long double );
extern float coshf ( float );
extern double cosh ( double );
extern long double coshl ( long double );
extern float tanhf ( float );
extern double tanh ( double );
extern long double tanhl ( long double );


extern float asinf ( float );
extern double asin ( double );
extern long double asinl ( long double );
extern float acosf ( float );
extern double acos ( double );
extern long double acosl ( long double );
extern float atanf ( float );
extern double atan ( double );
extern long double atanl ( long double );


extern float atan2f ( float, float );
extern double atan2 ( double, double );
extern long double atan2l ( long double, long double );


extern float asinhf ( float );
extern double asinh ( double );
extern long double asinhl ( long double );
extern float acoshf ( float );
extern double acosh ( double );
extern long double acoshl ( long double );
extern float atanhf ( float );
extern double atanh ( double );
extern long double atanhl ( long double );


extern float expf ( float );
extern double exp ( double );
extern long double expl ( long double );

extern float exp2f ( float );
extern double exp2 ( double );
extern long double exp2l ( long double );

extern float expm1f ( float );
extern double expm1 ( double );
extern long double expm1l ( long double );


extern float logf ( float );
extern double log ( double );
extern long double logl ( long double );

extern float log2f ( float );
extern double log2 ( double );
extern long double log2l ( long double );

extern float log10f ( float );
extern double log10 ( double );
extern long double log10l ( long double );

extern float logbf ( float );
extern double logb ( double );
extern long double logbl ( long double );

extern float log1pf ( float );
extern double log1p ( double );
extern long double log1pl ( long double );


extern float powf ( float, float );
extern double pow ( double, double );
extern long double powl ( long double, long double );


extern float sqrtf ( float );
extern double sqrt ( double );
extern long double sqrtl ( long double );


extern float cbrtf ( float );
extern double cbrt ( double );
extern long double cbrtl ( long double );


extern float ceilf ( float );
extern double ceil ( double );
extern long double ceill ( long double );


extern float floorf ( float );
extern double floor ( double );
extern long double floorl ( long double );


extern float fabsf ( float );
extern double fabs ( double );
extern long double fabsl ( long double );


extern float ldexpf ( float, int );
extern double ldexp ( double, int );
extern long double ldexpl ( long double, int );


extern float frexpf ( float, int * );
extern double frexp ( double, int * );
extern long double frexpl ( long double, int * );


extern float modff ( float, float * );
extern double modf ( double, double * );
extern long double modfl ( long double, long double * );


extern float fmodf ( float, float );
extern double fmod ( double, double );
extern long double fmodl ( long double, long double );


extern float hypotf ( float, float );
extern double hypot ( double, double );
extern long double hypotl ( long double, long double );


extern float j0f ( float );
extern double j0 ( double );
extern long double j0l ( long double );
extern float j1f ( float );
extern double j1 ( double );
extern long double j1l ( long double );
extern float jnf ( int, float );
extern double jn ( int, double );
extern long double jnl ( int, long double );


extern float y0f ( float );
extern double y0 ( double );
extern long double y0l ( long double );
extern float y1f ( float );
extern double y1 ( double );
extern long double y1l ( long double );
extern float ynf ( int, float );
extern double yn ( int, double );
extern long double ynl ( int, long double );


extern float copysignf ( float, float );
extern double copysign ( double, double );
extern long double copysignl ( long double, long double );


extern float erfcf ( float );
extern double erfc ( double );
extern long double erfcl ( long double );


extern float erff ( float );
extern double erf ( double );
extern long double erfl ( long double );


extern float fdimf ( float, float );
extern double fdim ( double, double );
extern long double fdiml ( long double, long double );


extern float fmaf ( float, float, float );
extern double fma ( double, double, double );
extern long double fmal ( long double, long double, long double );


extern float fmaxf ( float, float );
extern double fmax ( double, double );
extern long double fmaxl ( long double, long double );


extern float fminf ( float, float );
extern double fmin ( double, double );
extern long double fminl ( long double, long double );




extern int ilogbf ( float );
extern int ilogb ( double );
extern int ilogbl ( long double );


extern float lgammaf ( float );
extern double lgamma ( double );
extern long double lgammal ( long double );
extern float lgammaf_r ( float, int * );
extern double lgamma_r ( double, int * );
extern long double lgammal_r ( long double, int * );


extern float rintf ( float );
extern double rint ( double );
extern long double rintl ( long double );
extern long lrintf ( float );
extern long lrint ( double );
extern long lrintl ( long double );
extern long long llrintf ( float );
extern long long llrint ( double );
extern long long llrintl ( long double );


extern float roundf ( float );
extern double round ( double );
extern long double roundl ( long double );
extern long lroundf ( float );
extern long lround ( double );
extern long lroundl ( long double );
extern long long llroundf ( float );
extern long long llround ( double );
extern long long llroundl ( long double );


extern float nearbyintf ( float );
extern double nearbyint ( double );
extern long double nearbyintl ( long double );


extern float nextafterf ( float, float );
extern double nextafter ( double, double );
extern long double nextafterl ( long double, long double );
extern float nexttowardf ( float, double );
extern double nexttoward ( double, double );
extern long double nexttowardl ( long double, long double );

extern float nextupf ( float );


extern float remainderf ( float, float );
extern double remainder ( double, double );
extern long double remainderl ( long double, long double );
extern double drem ( double, double );
extern long double dreml ( long double, long double );


extern float remquof ( float, float, int * );
extern double remquo ( double, double, int * );
extern long double remquol ( long double, long double, int * );


extern float scalbnf ( float, int );
extern double scalbn ( double, long );
extern long double scalbnl ( long double, int );
extern float scalblnf ( float, int );
extern double scalbln ( double, long );
extern long double scalblnl ( long double, long );


extern float tgammaf ( float );
extern double tgamma ( double );
extern long double tgammal ( long double );


extern float truncf ( float );
extern double trunc ( double );
extern long double truncl ( long double );


extern double significand ( double );
extern long double significandl ( long double );


extern int finitef ( float );
extern int finite ( double );
extern int finitel ( double );
extern int __isinff ( float );
extern int __isinf ( double );
extern int __isinfl ( long double );
extern int __isnanf ( float );
extern int __isnan ( double );
extern int __isnanl ( long double );


extern int __signbitf ( float );
extern int __signbit ( double );
extern int __signbitl ( long double );

extern int __fpclassifyf ( float );
extern int __fpclassify ( double );
extern int __fpclassifyl ( long double );


extern double gamma ( double );
extern long double gammal ( long double );
extern float gammaf_r ( float, int * );
extern double gamma_r ( double, int * );
extern long double gammal_r ( long double, int * );
# 432 "C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/math.h"
extern float __gamma_productf (float x, float x_eps, int n, float *eps);




extern float __lgamma_negf ( float x, int *signgamp );
# 25 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h" 2





extern volatile uint8_t CANFD_SCLK_MHZ;
extern volatile uint8_t CANFD_HFCLK_MHZ;
# 85 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h"
typedef union
{
 volatile unsigned int CS_CODE;
 struct
 {
  volatile unsigned int DLC : 4;
  unsigned int : 2;
  volatile unsigned int RTR : 1;
  volatile unsigned int IDE : 1;
  volatile unsigned int BRS : 1;
  volatile unsigned int ESI : 1;
  volatile unsigned int EDL : 1;
  unsigned int : 1;
  volatile unsigned int CODE : 4;
  volatile unsigned int TIMESTAMP : 16;
 };
}Code_Segment;

typedef union
{
    struct
    {
     union
     {
      volatile unsigned int CS_CODE;
      struct
      {
       volatile unsigned int DLC : 4;
       volatile unsigned int : 2;
       volatile unsigned int RTR : 1;
       volatile unsigned int IDE : 1;
       volatile unsigned int BRS : 1;
       volatile unsigned int ESI : 1;
       volatile unsigned int EDL : 1;
       volatile unsigned int : 1;
       volatile unsigned int CODE : 4;
       volatile unsigned int TIMESTAMP : 16;
      };
     };
     volatile unsigned int DATA1 : 8;
     volatile unsigned int DATA0 : 8;
     volatile unsigned int : 4;
     volatile unsigned int RRTR : 1;
     volatile unsigned int ID : 11;
     union
     {
      volatile unsigned int DATA3210[2];
      struct
      {
          volatile unsigned int DATA5 : 8;
          volatile unsigned int DATA4 : 8;
          volatile unsigned int DATA3 : 8;
          volatile unsigned int DATA2 : 8;

          unsigned int : 8;
          unsigned int : 8;
          volatile unsigned int DATA7 : 8;
          volatile unsigned int DATA6 : 8;
      };
     };
    } SFF;

    struct
    {
     union
     {
      volatile unsigned int CS_CODE;
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
     };

        unsigned int : 2;
        volatile unsigned int RRTR : 1;
        volatile unsigned int ID : 29;
        union
        {
         struct
         {
                volatile unsigned int DATA3210[2];
         };
         struct
         {
                volatile unsigned int DATA3 : 8;
                volatile unsigned int DATA2 : 8;
                volatile unsigned int DATA1 : 8;
                volatile unsigned int DATA0 : 8;
                volatile unsigned int DATA7 : 8;
                volatile unsigned int DATA6 : 8;
                volatile unsigned int DATA5 : 8;
                volatile unsigned int DATA4 : 8;
         };
        };
    } EFF;
} DataBuffer_8byteType;

typedef union
{
    struct
    {
     union
     {
      volatile unsigned int CS_CODE;
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
     };

     volatile unsigned int DATA1 : 8;
     volatile unsigned int DATA0 : 8;
        unsigned int : 4;
        volatile unsigned int RRTR : 1;
        volatile unsigned int ID : 11;

     union
     {
      volatile unsigned int DATA3210[4];
      struct
      {
             volatile unsigned int DATA5 : 8;
             volatile unsigned int DATA4 : 8;
             volatile unsigned int DATA3 : 8;
             volatile unsigned int DATA2 : 8;

             volatile unsigned int DATA9 : 8;
             volatile unsigned int DATA8 : 8;
             volatile unsigned int DATA7 : 8;
             volatile unsigned int DATA6 : 8;

             volatile unsigned int DATA13 : 8;
             volatile unsigned int DATA12 : 8;
             volatile unsigned int DATA11 : 8;
             volatile unsigned int DATA10 : 8;

             unsigned int : 8;
             unsigned int : 8;
             volatile unsigned int DATA15 : 8;
             volatile unsigned int DATA14 : 8;
      };
     };
    } SFF;

    struct
    {
     union
     {
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
      volatile unsigned int CS_CODE;
     };
        unsigned int : 2;
        volatile unsigned int RRTR : 1;
        volatile unsigned int ID : 29;

        union
        {
         struct
         {
                volatile unsigned int DATA3210[4];
         };
         struct
         {
          volatile unsigned int DATA3 : 8;
    volatile unsigned int DATA2 : 8;
    volatile unsigned int DATA1 : 8;
    volatile unsigned int DATA0 : 8;

    volatile unsigned int DATA7 : 8;
    volatile unsigned int DATA6 : 8;
    volatile unsigned int DATA5 : 8;
    volatile unsigned int DATA4 : 8;

    volatile unsigned int DATA11 : 8;
    volatile unsigned int DATA10 : 8;
    volatile unsigned int DATA9 : 8;
    volatile unsigned int DATA8 : 8;

    volatile unsigned int DATA15 : 8;
    volatile unsigned int DATA14 : 8;
    volatile unsigned int DATA13 : 8;
    volatile unsigned int DATA12 : 8;
         };
        };
    } EFF;
} DataBuffer_16byteType;

typedef union
{
    struct
    {
     union
     {
      volatile unsigned int CS_CODE;
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
     };

        volatile unsigned int DATA1 : 8;
        volatile unsigned int DATA0 : 8;
        volatile unsigned int : 4;
        volatile unsigned int RRTR : 1;
        volatile unsigned int ID : 11;

     union
     {
      volatile unsigned int DATA3210[8];
      struct
      {
       volatile unsigned int DATA5 : 8;
    volatile unsigned int DATA4 : 8;
    volatile unsigned int DATA3 : 8;
    volatile unsigned int DATA2 : 8;

    volatile unsigned int DATA9 : 8;
    volatile unsigned int DATA8 : 8;
    volatile unsigned int DATA7 : 8;
    volatile unsigned int DATA6 : 8;

    volatile unsigned int DATA13 : 8;
    volatile unsigned int DATA12 : 8;
    volatile unsigned int DATA11 : 8;
    volatile unsigned int DATA10 : 8;

    volatile unsigned int DATA17 : 8;
    volatile unsigned int DATA16 : 8;
    volatile unsigned int DATA15 : 8;
    volatile unsigned int DATA14 : 8;

    volatile unsigned int DATA21 : 8;
    volatile unsigned int DATA20 : 8;
    volatile unsigned int DATA19 : 8;
    volatile unsigned int DATA18 : 8;

    volatile unsigned int DATA25 : 8;
    volatile unsigned int DATA24 : 8;
    volatile unsigned int DATA23 : 8;
    volatile unsigned int DATA22 : 8;

    volatile unsigned int DATA29 : 8;
    volatile unsigned int DATA28 : 8;
    volatile unsigned int DATA27 : 8;
    volatile unsigned int DATA26 : 8;

    volatile unsigned int : 8;
    volatile unsigned int : 8;
    volatile unsigned int DATA31 : 8;
    volatile unsigned int DATA30 : 8;
      };
     };
    } SFF;

    struct
    {
     union
     {
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
      volatile unsigned int CS_CODE;
     };
        unsigned int : 2;
        volatile unsigned int RRTR : 1;
        volatile unsigned int ID : 29;

        union
  {
   struct
   {
     volatile unsigned int DATA3210[8];
   };
   struct
   {
    volatile unsigned int DATA3 : 8;
    volatile unsigned int DATA2 : 8;
    volatile unsigned int DATA1 : 8;
    volatile unsigned int DATA0 : 8;

    volatile unsigned int DATA7 : 8;
    volatile unsigned int DATA6 : 8;
    volatile unsigned int DATA5 : 8;
    volatile unsigned int DATA4 : 8;

    volatile unsigned int DATA11 : 8;
    volatile unsigned int DATA10 : 8;
    volatile unsigned int DATA9 : 8;
    volatile unsigned int DATA8 : 8;

    volatile unsigned int DATA15 : 8;
    volatile unsigned int DATA14 : 8;
    volatile unsigned int DATA13 : 8;
    volatile unsigned int DATA12 : 8;

    volatile unsigned int DATA19 : 8;
    volatile unsigned int DATA18 : 8;
    volatile unsigned int DATA17 : 8;
    volatile unsigned int DATA16 : 8;

    volatile unsigned int DATA23 : 8;
    volatile unsigned int DATA22 : 8;
    volatile unsigned int DATA21 : 8;
    volatile unsigned int DATA20 : 8;

    volatile unsigned int DATA27 : 8;
    volatile unsigned int DATA26 : 8;
    volatile unsigned int DATA25 : 8;
    volatile unsigned int DATA24 : 8;

    volatile unsigned int DATA31 : 8;
    volatile unsigned int DATA30 : 8;
    volatile unsigned int DATA29 : 8;
    volatile unsigned int DATA28 : 8;
   };
  };

    } EFF;
} DataBuffer_32byteType;

typedef union
{
    struct
    {
     union
     {
      volatile unsigned int CS_CODE;
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
     };



     volatile unsigned int DATA1 : 8;
     volatile unsigned int DATA0 : 8;
     volatile unsigned int : 4;
     volatile unsigned int RRTR : 1;
     volatile unsigned int ID : 11;

     union
  {
   volatile unsigned int DATA3210[16];
   struct
   {
    volatile unsigned int DATA5 : 8;
    volatile unsigned int DATA4 : 8;
    volatile unsigned int DATA3 : 8;
    volatile unsigned int DATA2 : 8;

    volatile unsigned int DATA9 : 8;
    volatile unsigned int DATA8 : 8;
    volatile unsigned int DATA7 : 8;
    volatile unsigned int DATA6 : 8;

    volatile unsigned int DATA13 : 8;
    volatile unsigned int DATA12 : 8;
    volatile unsigned int DATA11 : 8;
    volatile unsigned int DATA10 : 8;

    volatile unsigned int DATA17 : 8;
    volatile unsigned int DATA16 : 8;
    volatile unsigned int DATA15 : 8;
    volatile unsigned int DATA14 : 8;

    volatile unsigned int DATA21 : 8;
    volatile unsigned int DATA20 : 8;
    volatile unsigned int DATA19 : 8;
    volatile unsigned int DATA18 : 8;

    volatile unsigned int DATA25 : 8;
    volatile unsigned int DATA24 : 8;
    volatile unsigned int DATA23 : 8;
    volatile unsigned int DATA22 : 8;

    volatile unsigned int DATA29 : 8;
    volatile unsigned int DATA28 : 8;
    volatile unsigned int DATA27 : 8;
    volatile unsigned int DATA26 : 8;

    volatile unsigned int DATA33 : 8;
    volatile unsigned int DATA32 : 8;
    volatile unsigned int DATA31 : 8;
    volatile unsigned int DATA30 : 8;

    volatile unsigned int DATA37 : 8;
    volatile unsigned int DATA36 : 8;
    volatile unsigned int DATA35 : 8;
    volatile unsigned int DATA34 : 8;

    volatile unsigned int DATA41 : 8;
    volatile unsigned int DATA40 : 8;
    volatile unsigned int DATA39 : 8;
    volatile unsigned int DATA38 : 8;

    volatile unsigned int DATA45 : 8;
    volatile unsigned int DATA44 : 8;
    volatile unsigned int DATA43 : 8;
    volatile unsigned int DATA42 : 8;

    volatile unsigned int DATA49 : 8;
    volatile unsigned int DATA48 : 8;
    volatile unsigned int DATA47 : 8;
    volatile unsigned int DATA46 : 8;

    volatile unsigned int DATA53 : 8;
    volatile unsigned int DATA52 : 8;
    volatile unsigned int DATA51 : 8;
    volatile unsigned int DATA50 : 8;

    volatile unsigned int DATA57 : 8;
    volatile unsigned int DATA56 : 8;
    volatile unsigned int DATA55 : 8;
    volatile unsigned int DATA54 : 8;

    volatile unsigned int DATA61 : 8;
    volatile unsigned int DATA60 : 8;
    volatile unsigned int DATA59 : 8;
    volatile unsigned int DATA58 : 8;

          unsigned int : 8;
          unsigned int : 8;
          volatile unsigned int DATA63 : 8;
          volatile unsigned int DATA62 : 8;
   };
  };
    } SFF;

    struct
    {
     union
     {
      struct
      {
       volatile unsigned int DLC : 4;
             unsigned int : 2;
             volatile unsigned int RTR : 1;
             volatile unsigned int IDE : 1;
             volatile unsigned int BRS : 1;
             volatile unsigned int ESI : 1;
             volatile unsigned int EDL : 1;
             unsigned int : 1;
             volatile unsigned int CODE : 4;
             volatile unsigned int TIMESTAMP : 16;
      };
      volatile unsigned int CS_CODE;
     };

     volatile unsigned int : 2;
     volatile unsigned int RRTR : 1;
     volatile unsigned int ID : 29;


     union
     {
   struct
   {
     volatile unsigned int DATA3210[16];
   };

   struct
   {
    volatile unsigned int DATA3 : 8;
    volatile unsigned int DATA2 : 8;
    volatile unsigned int DATA1 : 8;
    volatile unsigned int DATA0 : 8;

    volatile unsigned int DATA7 : 8;
    volatile unsigned int DATA6 : 8;
    volatile unsigned int DATA5 : 8;
    volatile unsigned int DATA4 : 8;

    volatile unsigned int DATA11 : 8;
    volatile unsigned int DATA10 : 8;
    volatile unsigned int DATA9 : 8;
    volatile unsigned int DATA8 : 8;

    volatile unsigned int DATA15 : 8;
    volatile unsigned int DATA14 : 8;
    volatile unsigned int DATA13 : 8;
    volatile unsigned int DATA12 : 8;

    volatile unsigned int DATA19 : 8;
    volatile unsigned int DATA18 : 8;
    volatile unsigned int DATA17 : 8;
    volatile unsigned int DATA16 : 8;

    volatile unsigned int DATA23 : 8;
    volatile unsigned int DATA22 : 8;
    volatile unsigned int DATA21 : 8;
    volatile unsigned int DATA20 : 8;

    volatile unsigned int DATA27 : 8;
    volatile unsigned int DATA26 : 8;
    volatile unsigned int DATA25 : 8;
    volatile unsigned int DATA24 : 8;

    volatile unsigned int DATA31 : 8;
    volatile unsigned int DATA30 : 8;
    volatile unsigned int DATA29 : 8;
    volatile unsigned int DATA28 : 8;

    volatile unsigned int DATA35 : 8;
    volatile unsigned int DATA34 : 8;
    volatile unsigned int DATA33 : 8;
    volatile unsigned int DATA32 : 8;

    volatile unsigned int DATA39 : 8;
    volatile unsigned int DATA38 : 8;
    volatile unsigned int DATA37 : 8;
    volatile unsigned int DATA36 : 8;

    volatile unsigned int DATA43 : 8;
    volatile unsigned int DATA42 : 8;
    volatile unsigned int DATA41 : 8;
    volatile unsigned int DATA40 : 8;

    volatile unsigned int DATA47 : 8;
    volatile unsigned int DATA46 : 8;
    volatile unsigned int DATA45 : 8;
    volatile unsigned int DATA44 : 8;

    volatile unsigned int DATA51 : 8;
    volatile unsigned int DATA50 : 8;
    volatile unsigned int DATA49 : 8;
    volatile unsigned int DATA48 : 8;

    volatile unsigned int DATA55 : 8;
    volatile unsigned int DATA54 : 8;
    volatile unsigned int DATA53 : 8;
    volatile unsigned int DATA52 : 8;

    volatile unsigned int DATA59 : 8;
    volatile unsigned int DATA58 : 8;
    volatile unsigned int DATA57 : 8;
    volatile unsigned int DATA56 : 8;

    volatile unsigned int DATA63 : 8;
    volatile unsigned int DATA62 : 8;
    volatile unsigned int DATA61 : 8;
    volatile unsigned int DATA60 : 8;
   };
     };
    } EFF;
} DataBuffer_64byteType;

typedef union
{
    DataBuffer_8byteType DataBuffer_8byte;
    DataBuffer_16byteType DataBuffer_16byte;
    DataBuffer_32byteType DataBuffer_32byte;
    DataBuffer_64byteType DataBuffer_64byte;

} DataBuffer_RegType;

typedef struct
{

    union
    {
        unsigned int R;
        struct
        {
            volatile unsigned int RSMOD : 1;
            volatile unsigned int SILENT : 1;
            volatile unsigned int LBACK : 1;
            volatile unsigned int SLEEP : 1;
            volatile unsigned int ISOFDCANEN : 1;
            volatile unsigned int CANCKS : 2;
            volatile unsigned int CANEN : 1;
            volatile unsigned int TXR : 1;
            volatile unsigned int ATX : 1;
            volatile unsigned int RELRX : 1;
            volatile unsigned int RELF : 1;
            volatile unsigned int MBSIZE : 2;
            volatile unsigned int FULLRXEN : 1;
            volatile unsigned int ANSWEREN : 1;
            volatile unsigned int RXBSTA : 1;
            volatile unsigned int DOSTA : 1;
            volatile unsigned int TXBSTA: 1;
            volatile unsigned int TCSTA : 1;
            volatile unsigned int RXSTA : 1;
            volatile unsigned int TXSTA : 1;
            volatile unsigned int CERROR : 1;
            volatile unsigned int BOFF : 1;
            volatile unsigned int CANRMC : 7;
            volatile unsigned int CANFDEN : 1;

        } B;
    } CANFD_CTLR0;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int CANBRP : 6;
         volatile unsigned int SJW : 2;
         volatile unsigned int TSEG1 : 4;
         volatile unsigned int TSEG2 : 3;
         volatile unsigned int SAM : 1;
         volatile unsigned int BRSBRP : 6;
         volatile unsigned int HTSEG1 : 4;
         volatile unsigned int HTSEG2 : 3;
            unsigned int : 3;

        } B;
    } CANFD_BRGR;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int CANALC : 5;
            unsigned int : 3;
            volatile unsigned int CANSEG : 5;
            volatile unsigned int CANDIR : 1;
            volatile unsigned int CANERRC : 2;
            unsigned int DPRAMOF: 1;
            unsigned int : 15;
        } B;
    } CANFD_RCR;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int CANRXE : 8;
         volatile unsigned int CANTXE : 8;
         volatile unsigned int CANEWL : 8;
         volatile unsigned int SOSFD : 5;
         volatile unsigned int SFDEN : 1;
         volatile unsigned int SFDMOD : 1;
         volatile unsigned int DPRAMFEN: 1;
        } B;
    } CANFD_EROR;

    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int TDCV : 7;
         volatile unsigned int TDCOEN : 1;
         volatile unsigned int TDCEN : 1;
         volatile unsigned int TDCSAUTO : 1;
         volatile unsigned int TDCS : 2;
         volatile unsigned int TDCSR : 2;
         volatile unsigned int TDCO : 2;
         volatile unsigned int TDCVM : 7;
         volatile unsigned int TEST0 : 1;
         volatile unsigned int DESEL : 1;
         volatile unsigned int AMCKDIV : 2;
         volatile unsigned int TEST1 : 1;
         volatile unsigned int TEST2 : 1;
         volatile unsigned int TEST3 : 1;
         volatile unsigned int TEST4 : 1;
         volatile unsigned int TEST5 : 1;
        } B;
    } CANFD_CTLR2;


    volatile unsigned int CANFD_MSKR;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int CANRXIE : 1;
         volatile unsigned int CANTXIE : 1;
         volatile unsigned int EAIE : 1;
         volatile unsigned int DOVFIE : 1;
         volatile unsigned int WUIE : 1;
         volatile unsigned int ENIE : 1;
         volatile unsigned int ALIE : 1;
         volatile unsigned int BEIE : 1;
         volatile unsigned int CTXDE : 1;
         volatile unsigned int CRXDE : 1;
         volatile unsigned int RXBSTAIE : 1;
         volatile unsigned int TRGMBIE : 1;
         volatile unsigned int BOFFIE : 1;
         volatile unsigned int TDCFAILIE : 1;
         volatile unsigned int ARBFAILIE : 1;
         volatile unsigned int MOENDIE : 1;
         volatile unsigned int CANRXIC : 1;
         volatile unsigned int CANTXIC : 1;
         volatile unsigned int EAIC : 1;
         volatile unsigned int DOVFIC : 1;
         volatile unsigned int WUIC : 1;
         volatile unsigned int ENIC : 1;
         volatile unsigned int ALIC : 1;
         volatile unsigned int BEIC : 1;
            unsigned int : 1;
            volatile unsigned int TRANSMITIC : 1;
            volatile unsigned int MOENDIC : 1;
            volatile unsigned int TRGMBIC : 1;
            volatile unsigned int BOFFIC : 1;
            volatile unsigned int TDCFAILIC : 1;
            volatile unsigned int LPCANGPIOSEL0 : 1;
            volatile unsigned int FAILCLR: 1;

        } B;
    } CANFD_IER;


    union
    {
     struct
     {
      volatile unsigned int Canfd_Interrupt_Flag : 16;
      volatile unsigned int : 16;
     }R;

        struct
        {
         volatile unsigned int CANRXIF : 1;
         volatile unsigned int CANTXIF : 1;
         volatile unsigned int EAIF : 1;
         volatile unsigned int DOVFIF : 1;
         volatile unsigned int WUIF : 1;
         volatile unsigned int ENIF : 1;
         volatile unsigned int ALIF : 1;
         volatile unsigned int BEIF : 1;
         volatile unsigned int CTXDF : 1;
         volatile unsigned int CRXDF : 1;
         volatile unsigned int RXBSTAIF : 1;
         volatile unsigned int TRGMBIF : 1;
         volatile unsigned int BOFFIF : 1;
         volatile unsigned int TDCFAILIF : 1;
         volatile unsigned int MOENDIF : 1;
            unsigned int : 17;

        } B;
    } CANFD_IFR;


    DataBuffer_RegType CANFD_DATA;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int CANTIMER : 16;
            unsigned int : 16;

        } B;
    } CANFD_TIMER;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int CRC : 21;
            unsigned int : 7;
            volatile unsigned int STUFFCNT : 4;

        } B;
    } CANFD_CRC;


    unsigned int RESERVED2;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int AMCKS : 2;
         volatile unsigned int RXMUX : 7;
         volatile unsigned int ST : 1;
         volatile unsigned int FTCLKS : 1;
         volatile unsigned int TSYN : 1;
         volatile unsigned int MBNUM : 1;
         volatile unsigned int MATCHMS : 1;
         volatile unsigned int MBMSKEN : 1;
         volatile unsigned int ARBMS : 1;
         volatile unsigned int ARBSTART : 1;
         volatile unsigned int LBSEL : 1;
         volatile unsigned int BOFFREC : 1;
         volatile unsigned int CKMODE : 1;
         volatile unsigned int TRGNUM : 4;
         volatile unsigned int TRGMBSEL : 7;
         volatile unsigned int TRGMBEN : 1;
        } B;
    } CANFD_CTLR1;


    union
    {
        unsigned int R;
        struct
        {
         volatile unsigned int MATWINNER : 10;
         volatile unsigned int MATSTA : 1;
         volatile unsigned int ROPSTA : 1;
         volatile unsigned int RELRXALL : 1;
         volatile unsigned int IDSELEN : 1;
         volatile unsigned int RTRMEN: 1;
         volatile unsigned int BETEN : 1;
         volatile unsigned int ARBWINNER : 10;
         volatile unsigned int ARBSTA0 : 1;
         volatile unsigned int ARBSTA1 : 1;
         volatile unsigned int TXCODE : 4;

        } B;
    } CANFD_AMSTA;

} Kf32a_Canfd_Reg;


struct Kf32a_Int_Reg{

    union
    {
        unsigned int R;
        struct
        {
            unsigned int AIE: 1;
      unsigned int PRIGROUP: 2;
      unsigned int : 1;
      unsigned int INTPENDING: 1;
      unsigned int INTPREEMPT: 1;
      unsigned int FAULTMASK: 1;
      unsigned int DSALIGN: 1;
      unsigned int : 4;
      unsigned int PRIBASE: 4;
      unsigned int INTPEND: 7;
      unsigned int : 1;
      unsigned int INTACT: 7;
      unsigned int : 1;
        }B;
    }CTL0;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int : 3;
      unsigned int HADRFAULTIE: 1;
      unsigned int : 1;
      unsigned int STACKIE: 1;
      unsigned int ARIFAULTIE: 1;
      unsigned int : 1;
      unsigned int : 3;
      unsigned int SVCIE: 1;
      unsigned int : 2;
      unsigned int SOFTSVIE: 1;
      unsigned int SYSTICKIE: 1;
      unsigned int : 16;
        }B;
    }EIE0;


    unsigned int RESERVED0;

    union
    {
        unsigned int R;
        struct
        {
            unsigned int WWDTIE: 1;
      unsigned int EINT16IE: 1;
      unsigned int EINT0IE: 1;
      unsigned int EINT1IE: 1;
      unsigned int EINT2IE: 1;
      unsigned int EINT3IE: 1;
      unsigned int EINT4IE: 1;
      unsigned int EINT9TO5IE: 1;
      unsigned int EINT15TO10IE: 1;
      unsigned int T1IE: 1;
      unsigned int T3IE: 1;
      unsigned int T5IE: 1;
      unsigned int T6IE: 1;
      unsigned int QEI0IE: 1;
      unsigned int QEII1E: 1;
      unsigned int ECFGLIE: 1;
      unsigned int CAN4IE: 1;
      unsigned int T14IE: 1;
      unsigned int : 1;
      unsigned int FDC2IE: 1;
      unsigned int EXICIE: 1;
      unsigned int ADC0IE: 1;
      unsigned int ADC1IE: 1;
      unsigned int CFGLIE: 1;
      unsigned int T11IE: 1;
      unsigned int T0IE: 1;
      unsigned int DMA0IE: 1;
      unsigned int CMPIE: 1;
      unsigned int USART0IE: 1;
      unsigned int USART1IE: 1;
      unsigned int SPI0IE: 1;
      unsigned int SPI1IE: 1;
        }B;
    }EIE1;


    unsigned int RESERVED1;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int DMA1IE: 1;
      unsigned int EINT19TO17IE: 1;
      unsigned int CANFD6IE: 1;
         unsigned int CANFD7IE: 1;
      unsigned int T9IE: 1;
      unsigned int T10IE: 1;
      unsigned int EINT20IE: 1;
      unsigned int : 1;
      unsigned int OSCIE: 1;
      unsigned int I2C0IE: 1;
      unsigned int I2C1IE: 1;
      unsigned int I2C2IE: 1;
      unsigned int : 1;
      unsigned int T2IE: 1;
      unsigned int T4IE: 1;
      unsigned int CTOUCHIE: 1;
      unsigned int USART2IE: 1;
      unsigned int USART3IE: 1;
      unsigned int : 1;
      unsigned int : 1;
      unsigned int : 1;
      unsigned int ADC2IE: 1;
      unsigned int T18IE: 1;
      unsigned int T19IE: 1;
      unsigned int T22T23IE: 1;
      unsigned int WKPIE: 1;
      unsigned int T20IE: 1;
      unsigned int T21IE: 1;
      unsigned int : 1;
      unsigned int : 1;
      unsigned int : 1;
      unsigned int : 1;
        }B;
    }EIE2;


    unsigned int RESERVED2;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int : 2;
      unsigned int NMIIF: 1;
      unsigned int HARDFAULTIF: 1;
      unsigned int : 1;
      unsigned int STACKIF: 1;
      unsigned int ARIFAULTIF: 1;
      unsigned int : 3;
      unsigned int : 1;
      unsigned int SVCIF: 1;
      unsigned int : 1;
      unsigned int : 1;
      unsigned int SOFTSVIF: 1;
      unsigned int SYSTICKIF: 1;
      unsigned int : 16;
        }B;
    }EIF0;


    unsigned int RESERVED3;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int WWDTIF: 1;
      unsigned int EINT16IF: 1;
      unsigned int EINT0IF: 1;
      unsigned int EINT1IF: 1;
      unsigned int EINT2IF: 1;
      unsigned int EINT3IF: 1;
      unsigned int EINT4IF: 1;
      unsigned int EINT9TO5IF: 1;
      unsigned int EINT15TO10IF: 1;
      unsigned int T1IF: 1;
      unsigned int T3IF: 1;
      unsigned int T5IF: 1;
      unsigned int T6IF: 1;
      unsigned int QEI0IF: 1;
      unsigned int QEI1IF: 1;
      unsigned int PLAIF: 1;
      unsigned int CAN4IF: 1;
      unsigned int T14IF: 1;
      unsigned int RNGIF: 1;
      unsigned int PDB2IF: 1;
      unsigned int EXICIF: 1;
      unsigned int ADC0IF: 1;
      unsigned int ADC1IF: 1;
      unsigned int CFGLIF: 1;
      unsigned int T11IF: 1;
      unsigned int T0IF: 1;
      unsigned int DMA0IF: 1;
      unsigned int CMPIF: 1;
      unsigned int USART0IF: 1;
      unsigned int USART1IF: 1;
      unsigned int SPI0IF: 1;
      unsigned int SPI1IF: 1;
        }B;
    }EIF1;


    unsigned int RESERVED4;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int DMA1IF: 1;
      unsigned int EINT19TO17IF: 1;
      unsigned int FLEXCAN6IF: 1;
      unsigned int FLEXCAN7IF: 1;
      unsigned int PDB0IF: 1;
      unsigned int PDB1IF: 1;
      unsigned int EINT31TO20IF: 1;
      unsigned int ECCIF: 1;
      unsigned int OSCIF: 1;
      unsigned int I2C0IF: 1;
      unsigned int I2C1IF: 1;
      unsigned int I2C2IF: 1;
      unsigned int T12IF: 1;
      unsigned int T2IF: 1;
      unsigned int T4IF: 1;
      unsigned int T13IF: 1;
      unsigned int USART2IF: 1;
      unsigned int T16IF: 1;
      unsigned int USART4IF: 1;
      unsigned int SPI2IF: 1;
      unsigned int SPI3IF: 1;
      unsigned int ADC2IF: 1;
      unsigned int T18IF: 1;
      unsigned int T19IF: 1;
      unsigned int HRCAP0IF: 1;
      unsigned int WKPIF: 1;
      unsigned int HRCAP1IF: 1;
      unsigned int T21IF: 1;
      unsigned int I2C3IF: 1;
      unsigned int USART5IF: 1;
      unsigned int HRCAP2IF: 1;
      unsigned int USART7IF: 1;
        }B;
    }EIF2;


    unsigned int RESERVED5;



    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI4: 8;
      unsigned int PRI5: 8;
      unsigned int PRI6: 8;
      unsigned int PRI7: 8;
        }B;
    }IP0;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI8: 8;
      unsigned int PRI9: 8;
      unsigned int PRI10: 8;
      unsigned int PRI11: 8;
        }B;
    }IP1;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI12: 8;
      unsigned int PRI13: 8;
      unsigned int PRI14: 8;
      unsigned int PRI15: 8;
        }B;
    }IP2;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PR16: 8;
      unsigned int PRI17: 8;
      unsigned int PRI18: 8;
      unsigned int PRI19: 8;
        }B;
    }IP3;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI20: 8;
      unsigned int PRI21: 8;
      unsigned int PRI22: 8;
      unsigned int PRI23: 8;
        }B;
    }IP4;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI24: 8;
      unsigned int PRI25: 8;
      unsigned int PRI26: 8;
      unsigned int PRI27: 8;
        }B;
    }IP5;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI28: 8;
      unsigned int PRI29: 8;
      unsigned int PRI30: 8;
      unsigned int PRI31: 8;
        }B;
    }IP6;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI32U: 4;
            unsigned int PRI32S: 1;
            unsigned int PRI32P: 3;
      unsigned int PRI33: 8;
      unsigned int PRI34: 8;
      unsigned int PRI35: 8;
        }B;
    }IP7;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI36: 8;
      unsigned int PRI37: 8;
      unsigned int PRI38: 8;
      unsigned int PRI39: 8;
        }B;
    }IP8;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI40: 8;
      unsigned int PRI41: 8;
      unsigned int PRI42: 8;
      unsigned int PRI43: 8;
        }B;
    }IP9;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI44: 8;
      unsigned int PRI45: 8;
      unsigned int PRI46: 8;
      unsigned int PRI47: 8;
        }B;
    }IP10;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI48: 8;
      unsigned int PRI49: 8;
      unsigned int PRI50U: 4;
      unsigned int PRI50S: 1;
      unsigned int PRI50P: 3;
      unsigned int PRI51U: 4;
      unsigned int PRI51S: 1;
      unsigned int PRI51P: 3;
        }B;
    }IP11;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI52: 8;
      unsigned int PRI53: 8;
      unsigned int PRI54: 8;
      unsigned int PRI55: 8;
        }B;
    }IP12;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI56: 8;
      unsigned int PRI57: 8;
      unsigned int PRI58: 8;
      unsigned int PRI59: 8;
        }B;
    }IP13;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI60: 8;
      unsigned int PRI61: 8;
      unsigned int PRI62: 8;
      unsigned int PRI63: 8;
        }B;
    }IP14;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI64: 8;
      unsigned int PRI65: 8;
      unsigned int PRI66: 8;
      unsigned int PRI67: 8;
        }B;
    }IP15;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI68: 8;
      unsigned int PRI69: 8;
      unsigned int PRI70: 8;
      unsigned int PRI71: 8;
        }B;
    }IP16;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI72:8;
      unsigned int PRI73:8;
      unsigned int PRI74:8;
      unsigned int PRI75:8;
        }B;
    }IP17;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int PRI76:8;
      unsigned int PRI77:8;
      unsigned int PRI78:8;
      unsigned int PRI79:8;
        }B;
    }IP18;



    union
    {
        unsigned int R;
        struct
        {
            unsigned int EINTM:21;
      unsigned int :10;
      unsigned int :1;
        }B;
    }EINTMASK;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int EINTRI:21;
      unsigned int :10;
      unsigned int :1;
        }B;
    }EINTRISE;



    union
    {
        unsigned int R;
        struct
        {
            unsigned int EINTFA:21;
      unsigned int :10;
      unsigned int :1;
        }B;
    }EINTFALL;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int EINTIF:21;
      unsigned int :11;
        }B;
    }EINTF;


    unsigned int RESERVED6;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int EINTSOU0:4;
      unsigned int EINTSOU1:4;
      unsigned int EINTSOU2:4;
      unsigned int EINTSOU3:4;
      unsigned int EINTSOU4:4;
      unsigned int EINTSOU5:4;
      unsigned int EINTSOU6:4;
      unsigned int EINTSOU7:4;
        }B;
    }EINTSS0;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int EINTSOU8:4;
      unsigned int EINTSOU9:4;
      unsigned int EINTSOU10:4;
      unsigned int EINTSOU11:4;
      unsigned int EINTSOU12:4;
      unsigned int EINTSOU13:4;
      unsigned int EINTSOU14:4;
      unsigned int EINTSOU15:4;
        }B;
    }EINTSS1;


    union
    {
        unsigned int R;
        struct
        {
            unsigned int INTDELY:8;
      unsigned int :24;
        }B;
    }CTL1;
};







struct Kf32a_Mcu_Pclk_Reg
{

 unsigned int RESERVED[16];

 union
 {
  unsigned int R;
  struct
  {
   unsigned int GPIOACLKEN : 1;
   unsigned int GPIOBCLKEN : 1;
   unsigned int GPIOCCLKEN : 1;
   unsigned int GPIODCLKEN : 1;
   unsigned int GPIOECLKEN : 1;
   unsigned int GPIOFCLKEN : 1;
   unsigned int GPIOGCLKEN : 1;
   unsigned int GPIOHCLKEN : 1;
   unsigned int : 23;
   unsigned int : 1;
  } B;
 } CTL0;


 union
 {
  unsigned int R;
  struct
  {
   unsigned int : 2;
   unsigned int T1CLKEN : 1;
   unsigned int T2CLKEN : 1;
   unsigned int T3CLKEN : 1;
   unsigned int T4CLKEN : 1;
   unsigned int T5T6CLKEN : 1;
   unsigned int : 1;
   unsigned int T9T10CLKEN : 1;
   unsigned int : 1;
   unsigned int QEI0CLKEN : 1;
   unsigned int ADC0CLKEN : 1;
   unsigned int ADC1CLKEN : 1;
   unsigned int ADC2CLKEN : 1;
   unsigned int DAC0CLKEN : 1;
   unsigned int DAC1CLKEN : 1;
   unsigned int CMPCLKEN : 1;
   unsigned int T0CLKEN : 1;
   unsigned int CTOUCHCLKEN : 1;
   unsigned int USART0CLKEN : 1;
   unsigned int USART1CLKEN : 1;
   unsigned int USART2CLKEN : 1;
   unsigned int USART3CLKEN : 1;
   unsigned int USART4CLKEN : 1;
   unsigned int SPI0CLKEN : 1;
   unsigned int SPI1CLKEN : 1;
   unsigned int I2C0CLKEN : 1;
   unsigned int I2C1CLKEN : 1;
   unsigned int I2C2CLKEN : 1;
   unsigned int LCDCLKEN : 1;
   unsigned int : 1;
   unsigned int USBCLKEN : 1;
  } B;
 } CTL1;


 union
 {
  unsigned int R;
  struct
  {
   unsigned int : 2;
   unsigned int CAN0CLKEN : 1;
   unsigned int CAN1CLKEN : 1;
   unsigned int : 1;
   unsigned int WWDTCLKEN : 1;
   unsigned int : 6;
   unsigned int DMA0CLKEN : 1;
   unsigned int : 1;
   unsigned int DMA1CLKEN : 1;
   unsigned int : 1;
   unsigned int T14CLKEN : 1;
   unsigned int T15CLKEN : 1;
   unsigned int CAN2CLKEN : 1;
   unsigned int CAN3CLKEN : 1;
   unsigned int : 1;
   unsigned int T18CLKEN : 1;
   unsigned int T19CLKEN : 1;
   unsigned int T20CLKEN : 1;
   unsigned int T21CLKEN : 1;
   unsigned int T22CLKEN : 1;
   unsigned int T23CLKEN : 1;
   unsigned int : 2;
   unsigned int USART5CLKEN : 1;
   unsigned int USART6CLKEN : 1;
   unsigned int UASRT7CLKEN : 1;
  } B;
 } CTL2;


 union
 {
  unsigned int R;
  struct
  {
   unsigned int : 1;
   unsigned int SPI2CLKEN : 1;
   unsigned int SPI3CLKEN : 1;
   unsigned int : 4;
   unsigned int I2C3CLKEN : 1;
   unsigned int : 5;
   unsigned int CRCCLKEN : 1;
   unsigned int : 2;
   unsigned int EXICCLKEN : 1;
   unsigned int CAN4CLKEN : 1;
   unsigned int : 1;
   unsigned int CFGLCLKEN : 1;
   unsigned int : 1;
   unsigned int FLEXMUXCLKEN : 1;
   unsigned int FDC0CLKEN : 1;
   unsigned int FDC1CLKEN : 1;
   unsigned int FDC2CLKEN : 1;
   unsigned int FLEXRMCLKEN : 1;
   unsigned int ECFGLCLKEN : 1;
   unsigned int EWDTCLKEN : 1;
   unsigned int : 1;
   unsigned int CANFD6CLKEN : 1;
   unsigned int CANFD7CLKEN : 1;
   unsigned int RTCCLKEN : 1;
  } B;
 } CTL3;
};





struct Kf32a_Mcu_Rst_Reg
{

 union
 {
  unsigned int R;
  struct
  {
   unsigned int GPIOARST: 1;
   unsigned int GPIOBRST: 1;
   unsigned int GPIOCRST: 1;
   unsigned int GPIODRST: 1;
   unsigned int GPIOERST: 1;
   unsigned int GPIOFRST: 1;
   unsigned int GPIOGRST: 1;
   unsigned int GPIOHRST: 1;
   unsigned int : 23;
   unsigned int : 1;
  }B;
 }CTL0;


 union
 {
  unsigned int R;
  struct
  {
   unsigned int : 1;
   unsigned int QEI1RST: 1;
   unsigned int T1RST: 1;
   unsigned int T2RST: 1;
   unsigned int T3RST: 1;
   unsigned int T4RST: 1;
   unsigned int T5T6RST: 1;
   unsigned int : 1;
   unsigned int T9T10RST: 1;
   unsigned int : 1;
   unsigned int QEI0RST: 1;
   unsigned int ADC0RST: 1;
   unsigned int ADC1RST: 1;
   unsigned int ADC2RST: 1;
   unsigned int DAC0RST: 1;
   unsigned int DAC1RST: 1;
   unsigned int CMPRST: 1;
   unsigned int T0RST: 1;
   unsigned int CTOUCHRST: 1;
   unsigned int USART0RST: 1;
   unsigned int USART1RST: 1;
   unsigned int USART2RST: 1;
   unsigned int USART3RST: 1;
   unsigned int USART4RST: 1;
   unsigned int SPI0RST: 1;
   unsigned int SPI1RST: 1;
   unsigned int I2C0RST: 1;
   unsigned int I2C1RST: 1;
   unsigned int I2C2RST: 1;
   unsigned int LCDRST: 1;
   unsigned int : 1;
   unsigned int USBRST: 1;
  }B;
 }CTL1;


 union
 {
  unsigned int R;
  struct
  {
   unsigned int : 1;
   unsigned int : 1;
   unsigned int CAN0RST: 1;
   unsigned int CAN1RST: 1;
   unsigned int : 1;
   unsigned int WWDTRST: 1;
   unsigned int : 5;
   unsigned int : 1;
   unsigned int DMA0RST: 1;
   unsigned int : 1;
   unsigned int DMA1RST: 1;
   unsigned int : 1;
   unsigned int T14RST: 1;
   unsigned int T15RST: 1;
   unsigned int CAN2RST: 1;
   unsigned int CAN3RST: 1;
   unsigned int : 1;
   unsigned int T18RST: 1;
   unsigned int T19RST: 1;
   unsigned int T20RST: 1;
   unsigned int T21RST: 1;
   unsigned int T22RST: 1;
   unsigned int T23RST: 1;
   unsigned int : 1;
   unsigned int : 1;
   unsigned int USART5RST: 1;
   unsigned int USART6RST: 1;
   unsigned int USART7RST: 1;
  }B;
 }CTL2;


 union
 {
  unsigned int R;
  struct
  {
   unsigned int : 1;
   unsigned int SPI2RST: 1;
   unsigned int SPI3RST: 1;
   unsigned int : 4;
   unsigned int I2C3RST: 1;
   unsigned int : 5;
   unsigned int CRCRST: 1;
   unsigned int : 2;
   unsigned int EXICRST: 1;
   unsigned int CAN4RST: 1;
   unsigned int : 1;
   unsigned int CFGLRST: 1;
   unsigned int : 1;
   unsigned int FLEXMUXRST: 1;
   unsigned int FDC0RST: 1;
   unsigned int FDC1RST: 1;
   unsigned int FDC2RST: 1;
   unsigned int FLEXRMRST: 1;
   unsigned int ECFGLRST: 1;
   unsigned int EWDTRST: 1;
   unsigned int : 1;
   unsigned int CNAFD6RST: 1;
   unsigned int CNAFD7RST: 1;
   unsigned int RTCRST: 1;
  }B;
 }CTL3;

};





typedef enum
{
    CAN_CONTROLLER_CLASSICAL,
    CAN_CONTROLLER_FD
} Can_ControllerType;


typedef struct
{
    uint32_t BaseAddress;
    uint32_t MBBaseAddress;
    uint32_t FilterBaseAddress;
    Can_ControllerType Type;
} Can_ControllerInfoType;
# 1880 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h"
extern const Can_ControllerInfoType Can_m_ControllersInfo[2];
# 1921 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h"
typedef enum
{
 CANFD_NORMAL_MODE,
 CANFD_LOOP_INTERNAL_MODE,
 CANFD_LOOP_EXTERNAL_MODE,
 CANFD_SILENT_MODE,
}Can_WorkModeType;

typedef enum
{
    CAN_CLOCKSOURCE_SCLK,
    CAN_CLOCKSOURCE_HFCLK,
    CAN_CLOCKSOURCE_LFCLK
} Can_ClockSourceType;

typedef enum
{
    CAN_8_BYTE_DATALENGTH,
    CAN_16_BYTE_DATALENGTH,
    CAN_32_BYTE_DATALENGTH,
    CAN_64_BYTE_DATALENGTH
} Can_MailboxBlockSizeType;

typedef enum
{
    CAN_FD_NON_ISOMODE,
    CAN_FD_ISOMODE
} Can_FdFrameType;

typedef enum
{
    CAN_MBFULLRECEIVE_DISABLE,
    CAN_MBFULLRECEIVE_ENABLE
} Can_MBFullReceiveEnableType;

typedef enum
{
 Clock_Divide_1,
 Clock_Divide_2,
 Clock_Divide_4,
 Clock_Divide_8
}Clock_Divide_Number;

typedef enum
{
    CAN_RECEIVE,
    CAN_TRANSMIT
} Can_ObjectType;

typedef enum
{
 Data_Length_0,
 Data_Length_1,
 Data_Length_2,
 Data_Length_3,
 Data_Length_4,
 Data_Length_5,
 Data_Length_6,
 Data_Length_7,
 Data_Length_8,
 Data_Length_12,
 Data_Length_16,
 Data_Length_20,
 Data_Length_24,
 Data_Length_32,
 Data_Length_48,
 Data_Length_64,
}Data_LengthType;

typedef enum
{
    CANFD_BRS_DISABLE,
    CANFD_BRS_ENABLE
} Can_FdBrsConfigType;

typedef enum
{
    CAN_FRAME_CLASSICAL,
    CAN_FRAME_FD
} Can_FrameType;

typedef enum
{
    CAN_DATA_STANDARD,
    CAN_DATA_EXTENDED,
    CAN_REMOTE_STANDARD,
    CAN_REMOTE_EXTENDED,
} Can_IdFrameType;

typedef enum
{
    CAN_FILTER_STANDARD,
    CAN_FILTER_EXTENDED,
} Can_IdFilterType;

typedef enum
{
 Mailbox_0,
 Mailbox_1,
 Mailbox_2,
 Mailbox_3,
 Mailbox_4,
 Mailbox_5,
 Mailbox_6,
 Mailbox_7,
 Mailbox_8,
 Mailbox_9,
 Mailbox_10,
 Mailbox_11,
 Mailbox_12,
 Mailbox_13,
 Mailbox_14,
 Mailbox_15,
 Mailbox_16,
 Mailbox_17,
 Mailbox_18,
 Mailbox_19,
 Mailbox_20,
 Mailbox_21,
 Mailbox_22,
 Mailbox_23,
 Mailbox_24,
 Mailbox_25,
 Mailbox_26,
 Mailbox_27,
 Mailbox_28,
 Mailbox_29,
 Mailbox_30,
 Mailbox_31,
 Mailbox_32,
 Mailbox_33,
 Mailbox_34,
 Mailbox_35,
 Mailbox_36,
 Mailbox_37,
 Mailbox_38,
 Mailbox_39,
 Mailbox_40,
 Mailbox_41,
 Mailbox_42,
 Mailbox_43,
 Mailbox_44,
 Mailbox_45,
 Mailbox_46,
 Mailbox_47,
 Mailbox_48,
 Mailbox_49,
 Mailbox_50,
}Can_MailboxNumType;

typedef enum
{
 Initindex_0,
 Initindex_1,
 Initindex_2,
 Initindex_3,
 Initindex_4,
}Can_InitIndexType;

typedef enum
{
 MAIL_UNDEFINED = 0x00,
    MAIL_RECEIVE = 0x04,
    MAIL_RECEIVE_SUCCESS = 0x02,
    MAIL_TRANSMIT = 0x0C,
    MAIL_TRANSMIT_SUCCESS = 0x08,
    MAIL_RTR_ANSWER = 0x0A,
} Can_MailBoxType;

typedef enum
{
 CAN_UNINITIALIZED = 0,
    CAN_BUSY_TRANSMIT_MAILBOX = 1,
    CAN_BUSY_RECEIVE_MAILBOX = 2,
    CAN_ERROR_BUSOFF = 3,
    CAN_NOTOK = 4,
    CAN_OK = 5,
}Can_ReturnType;

typedef enum
{

 Rx_Flag = 0x00000001,

 Tx_Flag = 0x00000002,

    ErrorAlarm_Flag = 0x00000004,

    OverFlow_Flag = 0x00000008,

    WakeUp_Flag = 0x00000010,

    ErrorNegative_Flag = 0x00000020,

    ArbitrateLose_Flag = 0x00000040,

    BusError_Flag = 0x00000080,

    DmaTXD_Flag = 0x00000100,

    DmaRXD_Flag = 0x00000200,

    BusOff_Flag = 0x00001000,
}Can_Controller_InterruptType;

typedef enum
{
 CANFD_STATUS_OFF = 0x800000,
 CANFD_STATUS_ERROR = 0x400000,
 CANFD_STATUS_TRANSMITING = 0x200000,
 CANFD_STATUS_RECEIVEING = 0x100000,
 CANFD_STATUS_TRANSMITED = 0x80000,
 CANFD_STATUS_TBUFFER = 0x40000,
 CANFD_STATUS_RVOERFLOW = 0x20000,
 CANFD_STATUS_REMPTY = 0x10000,
} Can_Controller_StatusType;

typedef union
{
 volatile uint16_t S;
 struct
 {
  volatile uint16_t PreScale : 6;
  volatile uint16_t Sjw : 2;
  volatile uint16_t TSeg1 : 4;
  volatile uint16_t TSeg2 : 3;
  volatile uint16_t SampleTimes : 1;
 };
} Can_BDRConfigType;

typedef union
{
 volatile uint16_t S;
 struct
 {
  volatile uint16_t BrsPrescale : 6;
  volatile uint16_t HtSeg1 : 4;
  volatile uint16_t HtSeg2 : 3;
  volatile uint16_t :3;
 };
} Can_FdBDRConfigType;

typedef union
{
 volatile uint16_t EntireFlag;
 struct
 {

  volatile uint16_t RxIntFlag : 1;

  volatile uint16_t TxIntFlag : 1;

     volatile uint16_t ErrorAlarmFlag : 1;

     volatile uint16_t OverFlowFlag : 1;

     volatile uint16_t WakeUpFlag : 1;

     volatile uint16_t ErrorNegativeFlag : 1;

     volatile uint16_t ArbitrateLoseFlag : 1;

     volatile uint16_t BusErrorFlag : 1;

     volatile uint16_t DmaTXDFlag : 1;

     volatile uint16_t DmaRXDFlag : 1;

     volatile uint16_t : 2;

     volatile uint16_t BusOffFlag : 1;
     volatile uint16_t : 3;
 };
}Can_Controller_InterruptFlagType;

typedef union
{
 volatile uint16_t flagclear_result;
 struct
 {
  volatile uint16_t Arbitrateloseclear_Timeout:1;
  volatile uint16_t Receiveclear_Timeout:1;
  volatile uint16_t Buserrorclear_Timeout:1;
  volatile uint16_t Busoffclear_Timeout:1;
  volatile uint16_t Erroralarmclear_Timeout:1;
  volatile uint16_t Errornegativeclear_Timeout:1;
  volatile uint16_t Overflowclear_Timeout:1;
  volatile uint16_t Transmitclear_Timeout:1;
  volatile uint16_t Wakeupclear_Timeout:1;
  volatile uint16_t :7;
 };
}ClearFlag_ReturnType;

typedef struct
{

 uint16_t RxIntEnableSet : 1;

 uint16_t TxIntEnableSet : 1;

 uint16_t BusOffEnableSet : 1;

 uint16_t WakeUpIntEnableSet : 1;

 uint16_t ErrorAlarmIntEnableSet : 1;

 uint16_t OverFlowIntEnableSet : 1;

 uint16_t ErrorNegativeIntEnableSet : 1;

 uint16_t ArbitrateLoseIntEnableSet : 1;

 uint16_t BusErrorIntEnableSet : 1;

 uint16_t DmaTXDEnableSet : 1;

 uint16_t DmaRXDEnableSet : 1;

 uint16_t TrigerMBEnableSet : 1;

 uint16_t PreemptionPriority : 3;

 uint16_t SubPriority : 1;
} Can_Controller_InterruptConfigType;

typedef struct
{
 union
 {
     uint8_t U8Data[64];
     uint32_t U32Data[16];
     struct
     {
      uint8_t SU8Data[2];
      uint32_t SU32Data[15];
      uint8_t EU8Data[2];
     }__attribute__((packed));
 };
    Data_LengthType Data_Length;
} Canfd_MailboxDataType;

typedef struct
{
    uint32_t MaskCode[51];
    Can_IdFilterType Can_IdFilterFrame[51];
} Can_HwFilterType;

typedef struct
{
 Can_WorkModeType CanfdMode;
 AbleStatus EnableFD;
    Can_ClockSourceType ClockSource;
    Can_ClockSourceType FdArbitrateClockSource;
    Can_MailboxBlockSizeType MailBoxBlockSize;

    Can_FdFrameType FdFrameType;

    uint32_t GlobalMask;

    Can_MBFullReceiveEnableType MBFullReceiveEnableSet;
    const Can_Controller_InterruptConfigType *Can_Controller_InterruptConfig;



    const Can_BDRConfigType *Canfd_Controller_AllClockAndBDRConfig;
    const Can_FdBDRConfigType *Canfd_Controller_ALLFdBDRConfig;
} Can_ControllerConfigType;

typedef struct
{
 Canfd_MailboxDataType FrameData;
    uint32_t Id;
    uint16_t Timestamp;
    Can_FdBrsConfigType BRS;

    Can_FrameType Can_frame;
    Can_IdFrameType Can_id;

    Can_MailBoxType TransceiveType;
} Canfd_MailboxHeaderType;

typedef struct
{
 Canfd_MailboxHeaderType Can_MailboxHeader[1];
    uint8_t Sdu_Length;

} Canfd_Sdu_Type;
# 2365 "E:\\SVN_WORK\\xiangwenhua\\EHY26\\output\\KF32A156MQV_Boot_FYL_N_Lib\\Peripheral_Driver\\inc/kf32a156_canfd.h"
void Can_m_FdMailBoxErase(const uint8_t Can_Controller_Index);
void Can_m_FdMailBoxMaskErase(const uint8_t Can_Controller_Index);
void Can_m_FdControllerDeInit(const uint8_t Can_Controller_Index);
void Can_m_FdControllerInit(const uint8_t Can_Controller_Index,const Can_ControllerConfigType *Can_ControllerConfig, const Can_InitIndexType InitIndex);
void Can_m_FdGetIntFlag(const uint8_t Can_Controller_Index, Can_Controller_InterruptFlagType *Can_Controller_InterruptFlag, uint8_t *rmc_count);
FlagStatus Can_m_FdGetFlag(const uint8_t Can_Controller_Index, const Can_Controller_InterruptType Can_Controller_Interrupt);
ClearFlag_ReturnType Can_m_FdClearIntFlag(const uint8_t Can_Controller_Index, Can_Controller_InterruptFlagType *Can_Controller_InterruptFlag,uint8_t rmc_count);
void Can_m_FdClearFlag(const uint8_t Can_Controller_Index,const Can_Controller_InterruptType Can_Controller_Interrupt);
void Can_m_MailboxTrigerSet(const uint8_t Can_Controller_Index,const Can_MailboxNumType MailBox_Number,uint8_t Triger_Count);
Can_ReturnType Can_m_FdMailBoxCode_Set(const uint8_t Can_Controller_Index, const Can_MailboxNumType MailBox_Number,Canfd_MailboxHeaderType *Can_MailboxHeader);
Can_MailBoxType Can_m_FdGetMailBoxState(const uint8_t Can_Controller_Index, const Can_MailboxNumType MailBox_Number);
FlagStatus Can_m_FdGetCtrStatus(const uint8_t Can_Controller_Index,Can_Controller_StatusType Can_Controller_Status);
Can_ReturnType Can_m_FdMailBox_Write(const uint8_t Can_Controller_Index, const Can_MailboxNumType MailBox_Number,Canfd_MailboxHeaderType *Can_MailboxHeader);
Can_ReturnType Can_m_FdMailBox_Read(const uint8_t Can_Controller_Index, const Can_MailboxNumType MailBox_Number,Canfd_MailboxHeaderType *Can_MailboxHeader,Can_MailBoxType Can_MailBox);
Can_ReturnType Can_m_FdTransmit(const uint8_t Can_Controller_Index);
void Can_m_FdTransmiterrorHandler(void);
void Can_m_FdBusoffHandler(void);
void Can_m_FdFlagclearHandler(void);
# 29 "../Peripheral_Driver/src/kf32a156_canfd.c" 2



volatile uint8_t CANFD_SCLK_MHZ = 0;
volatile uint8_t CANFD_HFCLK_MHZ = 0;

const Can_ControllerInfoType Can_m_ControllersInfo[2] = {

 {(0x40002E80U),
  (0x1FFEF000U),
  (0x1FFEF3FCU),
  CAN_CONTROLLER_FD},

 {(0x40002F00U),
  (0x1FFEF400U),
  (0x1FFEF7FCU),
  CAN_CONTROLLER_FD}};

Kf32a_Canfd_Reg *const CANFD_PTR[2] = {
    (Kf32a_Canfd_Reg *)(0x40002E80U),
    (Kf32a_Canfd_Reg *)(0x40002F00U),
};




static void Can_m_FdBaudrateSet(const uint8_t Can_Controller_Index, const Can_ControllerConfigType *Can_ControllerConfig, const uint8_t IntIndex);
static void Can_m_FdClearAllFlag(const uint8_t Can_Controller_Index);
static void Can_m_FdIntSet(const uint8_t Can_Controller_Index, const Can_ControllerConfigType *Can_ControllerConfig, const uint8_t IntIndex);
static void Read_Code(Canfd_MailboxHeaderType *Can_MailboxHeader, DataBuffer_8byteType *DataBuffer);
static void Std_Reverse_Data(Canfd_MailboxHeaderType *Can_MailboxHeader, DataBuffer_8byteType *DataBuffer, uint8_t type);
static uint32_t Reverse_Int(uint32_t DATA32);
static Code_Segment Can_m_FdCsCodeSet(Canfd_MailboxHeaderType *Can_MailboxHeader);
static Can_ReturnType Can_m_FdWaitConfilct(const uint8_t Can_Controller_Index,const uint8_t Loop);
static Can_ReturnType Can_m_FdCopyDataTo8MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader);
static Can_ReturnType Can_m_FdCopyDataFrom8MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBoxType);
static Can_ReturnType Can_m_FdCopyDataTo16MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader);
static Can_ReturnType Can_m_FdCopyDataFrom16MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBoxType);
static Can_ReturnType Can_m_FdCopyDataTo32MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader);
static Can_ReturnType Can_m_FdCopyDataFrom32MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBoxType);
static Can_ReturnType Can_m_FdCopyDataTo64MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader);
static Can_ReturnType Can_m_FdCopyDataFrom64MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBoxType);
# 81 "../Peripheral_Driver/src/kf32a156_canfd.c"
static void Can_m_FdBaudrateSet(const uint8_t Can_Controller_Index, const Can_ControllerConfigType *Can_ControllerConfig, const uint8_t IntIndex)
{



 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.SAM = Can_ControllerConfig[IntIndex].Canfd_Controller_AllClockAndBDRConfig->SampleTimes;

 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.SJW = Can_ControllerConfig[IntIndex].Canfd_Controller_AllClockAndBDRConfig->Sjw;

 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.CANBRP = Can_ControllerConfig[IntIndex].Canfd_Controller_AllClockAndBDRConfig->PreScale;

 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.TSEG1 = Can_ControllerConfig[IntIndex].Canfd_Controller_AllClockAndBDRConfig->TSeg1;

 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.TSEG2 = Can_ControllerConfig[IntIndex].Canfd_Controller_AllClockAndBDRConfig->TSeg2;




 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.BRSBRP = Can_ControllerConfig[IntIndex].Canfd_Controller_ALLFdBDRConfig->BrsPrescale;

 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.HTSEG1 = Can_ControllerConfig[IntIndex].Canfd_Controller_ALLFdBDRConfig->HtSeg1;

 CANFD_PTR[Can_Controller_Index]->CANFD_BRGR.B.HTSEG2 = Can_ControllerConfig[IntIndex].Canfd_Controller_ALLFdBDRConfig->HtSeg2;

}


static void Can_m_FdClearAllFlag(const uint8_t Can_Controller_Index)
{
 volatile uint32_t Rcr_Value = 0;
 volatile uint8_t delay_time = (0xFF);

 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.ALIF == (1U))
 {
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ALIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.ALIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ALIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.BEIF == (1U))
 {
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BEIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.BEIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BEIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.BOFFIF == (1U))
 {
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BOFFIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.BOFFIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BOFFIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.EAIF == (1U))
 {
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.EAIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.EAIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.EAIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.ENIF == (1U))
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ENIC = (1U);
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.ENIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ENIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.DOVFIF == (1U))
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.DOVFIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.DOVFIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.DOVFIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.TDCFAILIF == (1U))
 {
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.TDCFAILIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.TDCFAILIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.TDCFAILIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.CANTXIF == (1U))
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANTXIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.CANTXIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANTXIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.CANRXIF == (1U))
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANRXIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.CANRXIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANRXIC = 0x00;
 }
 delay_time = (0xFF);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.WUIF == (1U))
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.WUIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.WUIF == (1U)) &&(delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.WUIC = 0x00;
 }
}


static void Can_m_FdIntSet(const uint8_t Can_Controller_Index, const Can_ControllerConfigType *Can_ControllerConfig, const uint8_t IntIndex)
{
 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.TRANSMITIC = (1U);

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANRXIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->RxIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANTXIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->TxIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BOFFIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->BusOffEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.WUIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->WakeUpIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.EAIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->ErrorAlarmIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.DOVFIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->OverFlowIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ENIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->ErrorNegativeIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ALIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->ArbitrateLoseIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BEIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->BusErrorIntEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CTXDE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->DmaTXDEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CRXDE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->DmaRXDEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.TRGMBIE = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->TrigerMBEnableSet;

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.RXBSTAIE = (0U);

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.TDCFAILIE = (0U);

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ARBFAILIE = (0U);

 CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.MOENDIE = (0U);


 (*((volatile struct Kf32a_Int_Reg *)0x40200000)).CTL0.B.PRIGROUP = 0x00;

 if (Can_Controller_Index == 0)
 {
  (*((volatile struct Kf32a_Int_Reg *)0x40200000)).EIE2.B.CANFD6IE = (1U);

  (*((volatile struct Kf32a_Int_Reg *)0x40200000)).IP11.B.PRI50P = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->PreemptionPriority;

  (*((volatile struct Kf32a_Int_Reg *)0x40200000)).IP11.B.PRI50S = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->SubPriority;
 }
 else if (Can_Controller_Index == 1)
 {
  (*((volatile struct Kf32a_Int_Reg *)0x40200000)).EIE2.B.CANFD7IE = (1U);

  (*((volatile struct Kf32a_Int_Reg *)0x40200000)).IP11.B.PRI51P = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->PreemptionPriority;

  (*((volatile struct Kf32a_Int_Reg *)0x40200000)).IP11.B.PRI51S = Can_ControllerConfig[IntIndex].Can_Controller_InterruptConfig->SubPriority;
 }

 (*((volatile struct Kf32a_Int_Reg *)0x40200000)).CTL0.B.AIE = (1U);
}
# 271 "../Peripheral_Driver/src/kf32a156_canfd.c"
uint8_t Can_BitrateToTimeSeg(uint32_t Clk_Frequency ,uint32_t Bit_Rate,uint8_t Samp_Point, Can_BDRConfigType *Can_BDRConfig)
{
 uint32_t tembitrate = 0 ,temsample = 0;
 double tseg_1 = 0,tseg1_int = 0;
 uint8_t tem_sam_diff = 0,min_sam_diff = 100U;
 uint32_t tem_bitrate_diff = 0;
 uint8_t temsap = 0,tempre = 0,temtseg1 = 0,temtseg2 = 0,temtqnum = 0,tseg1 = 0,tseg2 = 0;
 uint8_t ret = 100;
 for(tempre = 1;tempre<(64U)+1;tempre++)
 {

  temtqnum = Clk_Frequency/(Bit_Rate*tempre);

  tembitrate = Clk_Frequency/(temtqnum*tempre);
  if((temtqnum >= (3U)) && (temtqnum <= (25U)))
  {
   tseg_1 = (double)(temtqnum*Samp_Point)/100 - 1;
   modf(tseg_1,&tseg1_int);
   if(abs((tseg1_int+1)*100/temtqnum - Samp_Point) >abs(tseg1_int*100/temtqnum - Samp_Point))
   {
    tseg1 = tseg1_int;
   }else
   {
    tseg1 = tseg1_int+1;
   }
   tseg2 = temtqnum - tseg1 - 1;
   while((tseg1 > (16U)) || (tseg2 < (1U)))
   {
    tseg1 -=1;
    tseg2 +=1;
   }
   if((tseg1 > (16U)) || (tseg2 > (16U)) ||
      (tseg1 < (1U)) || (tseg2 < (1U)))
   {
    continue;
   }
   temsample = ((1+tseg1)*1000)/temtqnum;
   tem_sam_diff = abs(Samp_Point*10 - temsample);
   tem_bitrate_diff = abs(Bit_Rate - tembitrate);
   if(tem_bitrate_diff == 0)
   {
    if(tem_sam_diff <= min_sam_diff)
    {
     min_sam_diff = tem_sam_diff;

     Can_BDRConfig->PreScale = tempre -1;
     Can_BDRConfig->TSeg1 = tseg1 -1;
     Can_BDRConfig->TSeg2 = tseg2 -1;
     Can_BDRConfig->SampleTimes = (0U);
     Can_BDRConfig->Sjw = 1U;
     ret = min_sam_diff;
     if(ret <=10)
     {
      break;
     }
    }
   }
  }
 }
 return ret;
}




static void Read_Code(Canfd_MailboxHeaderType *Can_MailboxHeader, DataBuffer_8byteType *DataBuffer)
{
 if(DataBuffer->SFF.IDE == 0x00)
 {
  if(DataBuffer->SFF.RRTR == 0x00)
  {
   Can_MailboxHeader->Can_id = CAN_DATA_STANDARD;
  }else
  {
   Can_MailboxHeader->Can_id = CAN_REMOTE_STANDARD;
  }
 }else if(DataBuffer->SFF.IDE == (1U))
 {
  if(DataBuffer->EFF.RRTR == 0x00)
  {
   Can_MailboxHeader->Can_id = CAN_DATA_EXTENDED;
  }else
  {
   Can_MailboxHeader->Can_id = CAN_REMOTE_EXTENDED;
  }
 }
 Can_MailboxHeader->Can_frame = DataBuffer->SFF.EDL;
 Can_MailboxHeader->Timestamp = DataBuffer->SFF.TIMESTAMP;
 Can_MailboxHeader->BRS = DataBuffer->SFF.BRS;
 Can_MailboxHeader->FrameData.Data_Length = DataBuffer->SFF.DLC;
}

static void Std_Reverse_Data(Canfd_MailboxHeaderType *Can_MailboxHeader, DataBuffer_8byteType *DataBuffer, uint8_t type)
{
 if (type == 0x00)
 {
  DataBuffer->SFF.ID = Can_MailboxHeader->Id;
  DataBuffer->SFF.RRTR = (Can_MailboxHeader->Can_id>1)?1:0;
  DataBuffer->SFF.DATA0 = Can_MailboxHeader->FrameData.U8Data[0];
  DataBuffer->SFF.DATA1 = Can_MailboxHeader->FrameData.U8Data[1];
 }
 else
 {
  Can_MailboxHeader->Id = DataBuffer->SFF.ID;
  Can_MailboxHeader->FrameData.U8Data[0] = DataBuffer->SFF.DATA0;
  Can_MailboxHeader->FrameData.U8Data[1] = DataBuffer->SFF.DATA1;
 }
}

static uint32_t Reverse_Int(uint32_t DATA32)
{
 uint32_t temp = 0x00;
 temp = ((DATA32 & 0x000000FF) << 24) + ((DATA32 & 0x0000FF00) << 8) + ((DATA32 & 0x00FF0000) >> 8) + ((DATA32 & 0xFF000000) >> 24);
 return temp;
}



static Code_Segment Can_m_FdCsCodeSet(Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 Code_Segment Ret_Code_Seg = {0};
 if (Can_MailboxHeader->BRS == (1U))
 {
  Ret_Code_Seg.BRS = (1U);
 }

 if (Can_MailboxHeader->Can_frame == CAN_FRAME_FD)
 {
  Ret_Code_Seg.EDL = (1U);
 }

 Ret_Code_Seg.DLC = Can_MailboxHeader->FrameData.Data_Length;
 Ret_Code_Seg.CODE = Can_MailboxHeader->TransceiveType;

 switch (Can_MailboxHeader->Can_id)
 {
  case CAN_DATA_STANDARD:
  {
   Ret_Code_Seg.IDE = 0x00;
   Ret_Code_Seg.RTR = 0x00;
   break;
  }
  case CAN_DATA_EXTENDED:
  {
   Ret_Code_Seg.IDE = (1U);
   Ret_Code_Seg.RTR = 0x00;
   break;
  }
  case CAN_REMOTE_STANDARD:
  {
   Ret_Code_Seg.IDE = 0x00;
   Ret_Code_Seg.RTR = (1U);
   break;
  }
  case CAN_REMOTE_EXTENDED:
  {
   Ret_Code_Seg.IDE = (1U);
   Ret_Code_Seg.RTR = (1U);
   break;
  }
 }
 return Ret_Code_Seg;
}


static Can_ReturnType Can_m_FdWaitConfilct(const uint8_t Can_Controller_Index,const uint8_t Loop)
{
 volatile uint32_t conflict_loop_count = Loop;
 Can_ReturnType ret = CAN_UNINITIALIZED;
 while (1)
 {
  if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.BOFF == 0x00)
  {
   if((CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.ROPSTA == 0) || ((conflict_loop_count--) == 0))
   {
    ret = CAN_OK;
    break;
   }
  }
  else
  {
   ret = CAN_ERROR_BUSOFF;
   break;
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataTo8MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 Can_MailBoxType Ret_State = MAIL_UNDEFINED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 Can_IdFrameType can_id = Can_MailboxHeader->Can_id;
 Code_Segment Ret_Code_Segment = {0};
 Ret_Code_Segment = Can_m_FdCsCodeSet(Can_MailboxHeader);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  if (((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_TRANSMIT)
  {
   ret = CAN_BUSY_TRANSMIT_MAILBOX;
  }
  else if (((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_RECEIVE)
  {
   ret = CAN_BUSY_RECEIVE_MAILBOX;
  }
  else
  {
   do{
     if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
     {
      delay_time1 = (0xFF);
      CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
      while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
      CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
     }
     if (can_id %2 == 0)
     {

      Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number, 0);
      ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[0] = Reverse_Int(Can_MailboxHeader->FrameData.SU32Data[0]);
      ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[1] = Reverse_Int(Can_MailboxHeader->FrameData.SU32Data[1]);
     }
     else if (can_id %2 == 1)
     {

      ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.RRTR = (Can_MailboxHeader->Can_id>1)?1:0;
      ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID = Can_MailboxHeader->Id;
      ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[0] = Reverse_Int(Can_MailboxHeader->FrameData.U32Data[0]);
      ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[1] = Reverse_Int(Can_MailboxHeader->FrameData.U32Data[1]);
     }
   }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     Ret_State = (Can_MailBoxType)(((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE);
     if(Ret_State == Ret_Code_Segment.CS_CODE)
     {
      ret = CAN_OK;
     }
     else
     {
      ret = CAN_NOTOK;
     }
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }else
    {
     ret = CAN_OK;
    }
   }
  }
 }
 return ret;
};


static Can_ReturnType Can_m_FdCopyDataFrom8MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBox)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  do{
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   }
   Read_Code(Can_MailboxHeader, (DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number);
   if ((Can_MailboxHeader->Can_id == CAN_DATA_STANDARD) || (Can_MailboxHeader->Can_id == CAN_REMOTE_STANDARD))
   {
    Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number, 1);
    Can_MailboxHeader->FrameData.SU32Data[0] = Reverse_Int(((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[0]);
    Can_MailboxHeader->FrameData.SU32Data[1] = Reverse_Int(((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[1]);
   }
   else
   {
    Can_MailboxHeader->Id = ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID;
    Can_MailboxHeader->FrameData.U32Data[0] = Reverse_Int(((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[0]);
    Can_MailboxHeader->FrameData.U32Data[1] = Reverse_Int(((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[1]);
   }
  }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
  if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
  {
   delay_time1 = (0xFF);
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
   while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   ret = CAN_NOTOK;
  }else
  {
   ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE = Can_MailBox;
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ret = CAN_OK;
   }
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataTo16MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 Can_IdFrameType can_id = Can_MailboxHeader->Can_id;
 Code_Segment Ret_Code_Segment = {0};
 Can_ReturnType ret = CAN_UNINITIALIZED;
 Can_MailBoxType Ret_State = MAIL_UNDEFINED;
 Ret_Code_Segment = Can_m_FdCsCodeSet(Can_MailboxHeader);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  if (((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_TRANSMIT)
  {
   ret = CAN_BUSY_TRANSMIT_MAILBOX;
  }
  else if (((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_RECEIVE)
  {
   ret = CAN_BUSY_RECEIVE_MAILBOX;
  }
  else
  {
   do{
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }
    if (can_id %2 == 0)
    {
     Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number), 0);
     for (uint8_t i = 0; i < 4; i++)
     {
      ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[i] = Reverse_Int(Can_MailboxHeader->FrameData.SU32Data[i]);
     }
    }
    else if (can_id %2 == 1)
    {
     ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.RRTR = (Can_MailboxHeader->Can_id>1)?1:0;
     ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID = Can_MailboxHeader->Id;
     for (uint8_t i = 0; i < 4; i++)
     {
      ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[i] = Reverse_Int(Can_MailboxHeader->FrameData.U32Data[i]);
     }
    }
   }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     Ret_State = (Can_MailBoxType)(((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE);
     if(Ret_State == Ret_Code_Segment.CS_CODE)
     {
      ret = CAN_OK;
     }
     else
     {
      ret = CAN_NOTOK;
     }
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }else
    {
     ret = CAN_OK;
    }
   }
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataFrom16MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBox)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  do{
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   }
   Read_Code(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number));
   if ((Can_MailboxHeader->Can_id == CAN_DATA_STANDARD) || (Can_MailboxHeader->Can_id == CAN_REMOTE_STANDARD))
   {
    Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number), 1);
    for (uint8_t i = 0; i < 4; i++)
    {
     Can_MailboxHeader->FrameData.SU32Data[i] = Reverse_Int(((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[i]);
    }
   }
   else
   {
    Can_MailboxHeader->Id = ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID;
    for (uint8_t i = 0; i < 4; i++)
    {
     Can_MailboxHeader->FrameData.U32Data[i] = Reverse_Int(((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[i]);
    }
   }
  }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
  if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
  {
   delay_time1 = (0xFF);
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
   while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   ret = CAN_NOTOK;
  }else
  {
   ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE = Can_MailBox;
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ret = CAN_OK;
   }
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataTo32MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 Can_MailBoxType Ret_State = MAIL_UNDEFINED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 Can_IdFrameType can_id = Can_MailboxHeader->Can_id;
 Code_Segment Ret_Code_Segment = {0};
 Ret_Code_Segment = Can_m_FdCsCodeSet(Can_MailboxHeader);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  if (((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_TRANSMIT)
  {
   ret = CAN_BUSY_TRANSMIT_MAILBOX;
  }
  else if (((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_RECEIVE)
  {
   ret = CAN_BUSY_RECEIVE_MAILBOX;
  }
  else
  {
   do{
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }
    if (can_id %2 == 0)
    {
     Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number), 0);
     for (uint8_t i = 0; i < 8; i++)
     {
      ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[i] = Reverse_Int(Can_MailboxHeader->FrameData.SU32Data[i]);
     }
    }
    else if (can_id %2 == 1)
    {
     ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.RRTR = (Can_MailboxHeader->Can_id>1)?1:0;
     ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID = Can_MailboxHeader->Id;
     for (uint8_t i = 0; i < 8; i++)
     {
      ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[i] = Reverse_Int(Can_MailboxHeader->FrameData.U32Data[i]);
     }
    }
   }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     Ret_State = (Can_MailBoxType)(((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE);
     if(Ret_State == Ret_Code_Segment.CS_CODE)
     {
      ret = CAN_OK;
     }
     else
     {
      ret = CAN_NOTOK;
     }
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }else
    {
     ret = CAN_OK;
    }
   }
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataFrom32MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBox)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  do{
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   }
   Read_Code(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number));
   if ((Can_MailboxHeader->Can_id == CAN_DATA_STANDARD) || (Can_MailboxHeader->Can_id == CAN_REMOTE_STANDARD))
   {
    Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number), 1);
    for (uint8_t i = 0; i < 8; i++)
    {
     Can_MailboxHeader->FrameData.SU32Data[i] = Reverse_Int(((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[i]);
    }
   }
   else
   {
    Can_MailboxHeader->Id = ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID;
    for (uint8_t i = 0; i < 8; i++)
    {
     Can_MailboxHeader->FrameData.U32Data[i] = Reverse_Int(((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[i]);
    }
   }
  }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
  if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
  {
   delay_time1 = (0xFF);
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
   while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   ret = CAN_NOTOK;
  }else
  {
   ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE = Can_MailBox;
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ret = CAN_OK;
   }
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataTo64MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 Code_Segment Ret_Code_Segment = {0};
 Can_MailBoxType Ret_State = MAIL_UNDEFINED;
 Can_ReturnType ret = CAN_UNINITIALIZED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 Can_IdFrameType can_id = Can_MailboxHeader->Can_id;
 Ret_Code_Segment = Can_m_FdCsCodeSet(Can_MailboxHeader);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  if (((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_TRANSMIT)
  {
   ret = CAN_BUSY_TRANSMIT_MAILBOX;
  }
  else if (((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE == MAIL_RECEIVE)
  {
   ret = CAN_BUSY_RECEIVE_MAILBOX;
  }
  else
  {
   do{
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }
    if (can_id %2 == 0)
    {
     Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number), 0);
     for (uint8_t i = 0; i < 15; i++)
     {
      ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[i] = Reverse_Int(Can_MailboxHeader->FrameData.SU32Data[i]);
     }
     ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA62 = Can_MailboxHeader->FrameData.EU8Data[0];
     ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA63 = Can_MailboxHeader->FrameData.EU8Data[1];
    }
    else if (can_id %2 == 1)
    {
     ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.RRTR = (Can_MailboxHeader->Can_id>1)?1:0;
     ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID = Can_MailboxHeader->Id;
     for (uint8_t i = 0; i < 16; i++)
     {
      ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[i] = Reverse_Int(Can_MailboxHeader->FrameData.U32Data[i]);
     }
    }
   }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
    if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
    {
     Ret_State = (Can_MailBoxType)(((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE);
     if(Ret_State == Ret_Code_Segment.CS_CODE)
     {
      ret = CAN_OK;
     }
     else
     {
      ret = CAN_NOTOK;
     }
     delay_time1 = (0xFF);
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
     while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
     CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    }else
    {
     ret = CAN_OK;
    }
   }
  }
 }
 return ret;
}


static Can_ReturnType Can_m_FdCopyDataFrom64MailBox(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBox)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 volatile uint8_t delay_time1 = (0xFF);
 volatile uint8_t delay_time2 = (0xFF);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  do{
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   }
   Read_Code(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number));
   if ((Can_MailboxHeader->Can_id == CAN_DATA_STANDARD) || (Can_MailboxHeader->Can_id == CAN_REMOTE_STANDARD))
   {
    Std_Reverse_Data(Can_MailboxHeader, (DataBuffer_8byteType *)((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number), 1);
    for (uint8_t i = 0; i < 15; i++)
    {
     Can_MailboxHeader->FrameData.SU32Data[i] = Reverse_Int(((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA3210[i]);
    }
    Can_MailboxHeader->FrameData.EU8Data[0] = ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA62;
    Can_MailboxHeader->FrameData.EU8Data[1] = ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.DATA63;
   }
   else
   {
    Can_MailboxHeader->Id = ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.ID;
    for (uint8_t i = 0; i < 16; i++)
    {
     Can_MailboxHeader->FrameData.U32Data[i] = Reverse_Int(((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->EFF.DATA3210[i]);
    }
   }
  }while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)&&(delay_time2--));
  if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
  {
   delay_time1 = (0xFF);
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
   while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
   CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
   ret = CAN_NOTOK;
  }else
  {
   ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE = Can_MailBox;
   if(CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1)
   {
    delay_time1 = (0xFF);
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 1;
    while((CANFD_PTR[Can_Controller_Index]->CANFD_RCR.B.DPRAMOF == 1) && (delay_time1--));
    CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.FAILCLR = 0;
    ret = CAN_NOTOK;
   }else
   {
    ret = CAN_OK;
   }
  }
 }
 return ret;
}
# 1160 "../Peripheral_Driver/src/kf32a156_canfd.c"
Can_ReturnType Can_m_FdMailBox_Write(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 Can_ReturnType (*func)(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader) = ((void *)0U);

 ((void)0);

 ((void)0);

 ((void)0);
 switch(CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE)
 {
 case CAN_8_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataTo8MailBox;
  break;
 case CAN_16_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataTo16MailBox;
  break;
 case CAN_32_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataTo32MailBox;
  break;
 case CAN_64_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataTo64MailBox;
  break;
 default:
  break;
 }
 ret = func(Can_Controller_Index, Mailbox_Number, Can_MailboxHeader);
 return ret;
}
# 1204 "../Peripheral_Driver/src/kf32a156_canfd.c"
Can_ReturnType Can_m_FdMailBox_Read(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBox)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;
 Can_ReturnType (*func)(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader, Can_MailBoxType Can_MailBox) = ((void *)0U);

 ((void)0);
 switch(CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE)
 {
 case CAN_8_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataFrom8MailBox;
  break;
 case CAN_16_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataFrom16MailBox;
  break;
 case CAN_32_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataFrom32MailBox;
  break;
 case CAN_64_BYTE_DATALENGTH:
  func = &Can_m_FdCopyDataFrom64MailBox;
  break;
 default:
  break;
 }
 ret = func(Can_Controller_Index, Mailbox_Number, Can_MailboxHeader, Can_MailBox);
 return ret;
}
# 1244 "../Peripheral_Driver/src/kf32a156_canfd.c"
Can_ReturnType Can_m_FdTransmit(const uint8_t Can_Controller_Index)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;

 ((void)0);
 if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.BOFF == 0x00)
 {
  if (CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.ARBSTA1 == (1U))
  {
   CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.ARBSTART = (1U);
   CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.ARBSTART = 0x00;
  }
  ret = CAN_OK;
 }
 else
 {

  ret = CAN_ERROR_BUSOFF;
 }
 return ret;
}
# 1284 "../Peripheral_Driver/src/kf32a156_canfd.c"
void Can_m_FdGetIntFlag(const uint8_t Can_Controller_Index, Can_Controller_InterruptFlagType *Can_Controller_InterruptFlag, uint8_t *rmc_count)
{

 ((void)0);
 Can_Controller_InterruptFlag->EntireFlag = CANFD_PTR[Can_Controller_Index]->CANFD_IFR.R.Canfd_Interrupt_Flag;

 *rmc_count = CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.CANRMC;
}
# 1310 "../Peripheral_Driver/src/kf32a156_canfd.c"
FlagStatus Can_m_FdGetFlag(const uint8_t Can_Controller_Index, const Can_Controller_InterruptType Can_Controller_Interrupt)
{

    ((void)0);
    return ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.R.Canfd_Interrupt_Flag & Can_Controller_Interrupt)!= 0U)?SET:RESET;
}
# 1335 "../Peripheral_Driver/src/kf32a156_canfd.c"
ClearFlag_ReturnType Can_m_FdClearIntFlag(const uint8_t Can_Controller_Index, Can_Controller_InterruptFlagType *Can_Controller_InterruptFlag, uint8_t rmc_count)
{
 ClearFlag_ReturnType ret = {0};
 volatile uint32_t delay_time = (0xFF);
 volatile uint32_t Rcr_Value = 0;


 ((void)0);

 if ((Can_Controller_InterruptFlag->ArbitrateLoseFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ALIE == (1U)))
 {
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ALIC = (1U);
  while ((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.ALIF == (1U)) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ALIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Arbitrateloseclear_Timeout = (1U);
  }

  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.TXR = 0x00;
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.ATX = (1U);
  asm("nop"); asm("nop"); asm("nop");
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.ATX = 0x00;
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.TXR = (1U);

 }


 if ((Can_Controller_InterruptFlag->RxIntFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANRXIE == (1U)))
 {






  delay_time = (0xFF);
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANRXIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.CANRXIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANRXIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Receiveclear_Timeout = (1U);
  }
 }
# 1393 "../Peripheral_Driver/src/kf32a156_canfd.c"
 if ((Can_Controller_InterruptFlag->BusErrorFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BEIE == (1U)))
 {
# 1424 "../Peripheral_Driver/src/kf32a156_canfd.c"
  delay_time = (0xFF);
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BEIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.BEIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BEIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Buserrorclear_Timeout = (1U);
  }
 }


 if ((Can_Controller_InterruptFlag->BusOffFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BOFFIE == (1U)))
 {
  delay_time = (0xFF);

  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.RSMOD = (1U);
  while(delay_time--);
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.RSMOD = 0x00;

  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BOFFIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.BOFFIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.BOFFIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Busoffclear_Timeout = (1U);
  }
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.TXR = (1U);
 }


 if ((Can_Controller_InterruptFlag->ErrorAlarmFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.EAIE == (1U)))
 {
  delay_time = (0xFF);
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.EAIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.EAIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.EAIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Erroralarmclear_Timeout = (1U);
  }
 }


 if ((Can_Controller_InterruptFlag->ErrorNegativeFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ENIE == (1U)))
 {
  delay_time = (0xFF);
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ENIC = (1U);
  Rcr_Value = CANFD_PTR[Can_Controller_Index]->CANFD_RCR.R;
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.ENIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.ENIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Errornegativeclear_Timeout = (1U);
  }
 }


 if ((Can_Controller_InterruptFlag->OverFlowFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.DOVFIE == (1U)))
 {
  delay_time = (0xFF);
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.DOVFIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.DOVFIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.DOVFIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Overflowclear_Timeout = (1U);
  }
 }


 if ((Can_Controller_InterruptFlag->TxIntFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANTXIE == (1U)))
 {
  delay_time = (0xFF);
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANTXIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.CANTXIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.CANTXIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Transmitclear_Timeout = (1U);
  }
 }


 if ((Can_Controller_InterruptFlag->WakeUpFlag == (1U)) && (CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.WUIE == (1U)))
 {
  delay_time = (0xFF);
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.WUIC = (1U);
  while (CANFD_PTR[Can_Controller_Index]->CANFD_IFR.B.WUIF == (1U) && (delay_time--))
   ;
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.B.WUIC = 0x00;
  if (delay_time > (0xFF))
  {
   ret.Wakeupclear_Timeout = (1U);
  }
 }

 for (uint8_t release_count = 0; release_count < rmc_count; release_count++)
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.RELRX = (1U);
  asm("NOP"); asm("NOP"); asm("NOP");
 }
}
# 1554 "../Peripheral_Driver/src/kf32a156_canfd.c"
void Can_m_FdClearFlag(const uint8_t Can_Controller_Index,
     const Can_Controller_InterruptType Can_Controller_Interrupt)
{
 volatile uint8_t delay_time = (0xFF);
 while((CANFD_PTR[Can_Controller_Index]->CANFD_IFR.R.Canfd_Interrupt_Flag & Can_Controller_Interrupt) && (delay_time--))
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_IER.R |= (Can_Controller_Interrupt<<16);
 }
 CANFD_PTR[Can_Controller_Index]->CANFD_IER.R &= ~(Can_Controller_Interrupt<<16);
    CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.RELRXALL = (Can_Controller_Interrupt == Rx_Flag)? (1U):(0U);
    CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.RELRXALL = (0U);
}
# 1574 "../Peripheral_Driver/src/kf32a156_canfd.c"
void Can_m_MailboxTrigerSet(const uint8_t Can_Controller_Index,
     const Can_MailboxNumType MailBox_Number,uint8_t Triger_Count)
{
 volatile uint16_t trigersel = 0;
 switch(CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE)
 {
 case CAN_8_BYTE_DATALENGTH:
  trigersel = sizeof(DataBuffer_8byteType)*MailBox_Number;
  break;
 case CAN_16_BYTE_DATALENGTH:
  trigersel = sizeof(DataBuffer_16byteType)*MailBox_Number;
  break;
 case CAN_32_BYTE_DATALENGTH:
  trigersel = sizeof(DataBuffer_32byteType)*MailBox_Number;
  break;
 case CAN_64_BYTE_DATALENGTH:
  trigersel = sizeof(DataBuffer_64byteType)*MailBox_Number;
  break;
 default:
  break;
 }
 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.TRGNUM = Triger_Count;
 *((uint8_t *)(&CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.R)+3) = (uint8_t)(trigersel>>3)|(0x01<<7);
}
# 1612 "../Peripheral_Driver/src/kf32a156_canfd.c"
Can_ReturnType Can_m_FdMailBoxCode_Set(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number, Canfd_MailboxHeaderType *Can_MailboxHeader)
{
 Can_ReturnType ret = CAN_UNINITIALIZED;

 ((void)0);
 Code_Segment Ret_Code_Segment = Can_m_FdCsCodeSet(Can_MailboxHeader);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_8_BYTE_DATALENGTH)
  {
   ((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
  }
  else if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_16_BYTE_DATALENGTH)
  {
   ((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
  }
  else if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_32_BYTE_DATALENGTH)
  {
   ((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
  }
  else if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_64_BYTE_DATALENGTH)
  {
   ((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CS_CODE = Ret_Code_Segment.CS_CODE;
  }
 }
 else
 {
 }
 return ret;
}
# 1656 "../Peripheral_Driver/src/kf32a156_canfd.c"
Can_MailBoxType Can_m_FdGetMailBoxState(const uint8_t Can_Controller_Index, const Can_MailboxNumType Mailbox_Number)
{
 Can_MailBoxType Ret_State = MAIL_UNDEFINED;
 Can_ReturnType ret = CAN_UNINITIALIZED;

 ((void)0);
 ret = Can_m_FdWaitConfilct(Can_Controller_Index,(0xFF));
 if (ret == CAN_OK)
 {
  if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_8_BYTE_DATALENGTH)
  {
   Ret_State = (Can_MailBoxType)(((DataBuffer_8byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE);
  }
  else if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_16_BYTE_DATALENGTH)
  {
   Ret_State = (Can_MailBoxType)(((DataBuffer_16byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE);
  }
  else if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_32_BYTE_DATALENGTH)
  {
   Ret_State = (Can_MailBoxType)(((DataBuffer_32byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE);
  }
  else if (CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE == CAN_64_BYTE_DATALENGTH)
  {
   Ret_State = (Can_MailBoxType)(((DataBuffer_64byteType *)(Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + Mailbox_Number)->SFF.CODE);
  }
 }
 return Ret_State;
}
# 1703 "../Peripheral_Driver/src/kf32a156_canfd.c"
FlagStatus Can_m_FdGetCtrStatus(const uint8_t Can_Controller_Index,Can_Controller_StatusType Can_Controller_Status)
{
 return ((CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.R & (Can_Controller_Status)) != 0)?SET:RESET;
}






void Can_m_FdMailBoxErase(const uint8_t Can_Controller_Index)
{
 uint8_t erase_length = 0;

 ((void)0);
 switch(CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE)
 {
 case CAN_8_BYTE_DATALENGTH:
  erase_length = 204;
  break;
 case CAN_16_BYTE_DATALENGTH:
  erase_length = 216;
  break;
 case CAN_32_BYTE_DATALENGTH:
  erase_length = 230;
  break;
 case CAN_64_BYTE_DATALENGTH:
  erase_length = 234;
  break;
 default:
  break;
 }

 for (uint8_t erase_count = 0; erase_count < erase_length; erase_count++)
 {
  *(((uint32_t *)Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + erase_count) = 0x00000000;
 }
}






void Can_m_FdMailBoxMaskErase(const uint8_t Can_Controller_Index)
{
 uint8_t erase_length = 0;

 ((void)0);
 switch(CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE)
 {
 case CAN_8_BYTE_DATALENGTH:
  erase_length = 204;
  break;
 case CAN_16_BYTE_DATALENGTH:
  erase_length = 216;
  break;
 case CAN_32_BYTE_DATALENGTH:
  erase_length = 230;
  break;
 case CAN_64_BYTE_DATALENGTH:
  erase_length = 234;
  break;
 default:
  break;
 }
 for (uint16_t erase_count = erase_length; erase_count < 256; erase_count++)
 {
  *(((uint32_t *)Can_m_ControllersInfo[Can_Controller_Index].MBBaseAddress) + erase_count) = 0x00000000;
 }
}






void Can_m_FdControllerDeInit(const uint8_t Can_Controller_Index)
{

 ((void)0);
 if (Can_m_ControllersInfo[Can_Controller_Index].BaseAddress == (0x40002E80U))
 {
        RST_CTL3_Peripheral_Reset_Enable(((uint32_t)1 << ((29))), TRUE);
        PCLK_CTL3_Peripheral_Clock_Enable(((uint32_t)1 << ((29))), TRUE);
        RST_CTL3_Peripheral_Reset_Enable(((uint32_t)1 << ((29))), FALSE);
 }
 else if (Can_m_ControllersInfo[Can_Controller_Index].BaseAddress == (0x40002F00U))
 {
        RST_CTL3_Peripheral_Reset_Enable(((uint32_t)1 << ((30))), TRUE);
        PCLK_CTL3_Peripheral_Clock_Enable(((uint32_t)1 << ((30))), TRUE);
        RST_CTL3_Peripheral_Reset_Enable(((uint32_t)1 << ((30))), FALSE);
 }
}
# 1805 "../Peripheral_Driver/src/kf32a156_canfd.c"
void Can_m_FdControllerInit(const uint8_t Can_Controller_Index, const Can_ControllerConfigType *Can_ControllerConfig, const Can_InitIndexType InitIndex)
{
 volatile uint8_t delay_count = 0xff;
 __asm volatile("SET [%0], #%1" ::"r"(&((((OSC_SFRmap *)((uint32_t)0x40000000))->CTL0))), "i"((0)));
 __asm volatile("SET [%0], #%1" ::"r"(&((((PM_SFRmap *)((uint32_t)0x40001580))->CAL0))), "i"((30)));

 ((void)0);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.CANEN = (0U);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.RSMOD = (1U);

 while (delay_count--)
  ;

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.SILENT = (0U);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.SLEEP = (0U);

 ((void)0);
 if (Can_ControllerConfig[InitIndex].CanfdMode == CANFD_LOOP_INTERNAL_MODE)
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.LBACK = (1U);
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.LBSEL = (1U);
 }
 else if (Can_ControllerConfig[InitIndex].CanfdMode == CANFD_LOOP_EXTERNAL_MODE)
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.LBACK = (1U);
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.LBSEL = (0U);
 }
 else if (Can_ControllerConfig[InitIndex].CanfdMode == CANFD_SILENT_MODE)
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.LBACK = (0U);
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.SILENT = (1U);
 }
 else if (Can_ControllerConfig[InitIndex].CanfdMode == CANFD_NORMAL_MODE)
 {
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.LBACK = (0U);
  CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.SILENT = (0U);
 }
 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.CKMODE = (1U);
 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.BOFFREC = (0U);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR2.B.AMCKDIV = Clock_Divide_4;

 ((void)0);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.ISOFDCANEN = Can_ControllerConfig[InitIndex].FdFrameType;

 ((void)0);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.MBSIZE = Can_ControllerConfig[InitIndex].MailBoxBlockSize;

 ((void)0);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.FULLRXEN = Can_ControllerConfig[InitIndex].MBFullReceiveEnableSet;

 ((void)0);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.CANCKS = Can_ControllerConfig[InitIndex].ClockSource;

 ((void)0);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR1.B.AMCKS = Can_ControllerConfig[InitIndex].FdArbitrateClockSource;

 CANFD_PTR[Can_Controller_Index]->CANFD_MSKR = Can_ControllerConfig[InitIndex].GlobalMask;
 CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.RTRMEN = (1U);
 CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.IDSELEN = (1U);
 CANFD_PTR[Can_Controller_Index]->CANFD_AMSTA.B.BETEN = (1U);
 CANFD_PTR[Can_Controller_Index]->CANFD_EROR.B.DPRAMFEN = (1U);

 Can_m_FdBaudrateSet(Can_Controller_Index, Can_ControllerConfig, InitIndex);

 Can_m_FdClearAllFlag(Can_Controller_Index);

 Can_m_FdIntSet(Can_Controller_Index, Can_ControllerConfig, InitIndex);

 Can_m_FdMailBoxErase(Can_Controller_Index);
# 1891 "../Peripheral_Driver/src/kf32a156_canfd.c"
 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.CANFDEN = Can_ControllerConfig->EnableFD;

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.CANEN = (1U);

 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.RSMOD = (0U);

 while (delay_count--)
  ;
 CANFD_PTR[Can_Controller_Index]->CANFD_CTLR0.B.TXR = (1U);
 __asm volatile("CLR [%0], #%1" ::"r"(&((((OSC_SFRmap *)((uint32_t)0x40000000))->CTL0))), "i"((0)));
}




void Can_m_FdTransmiterrorHandler(void)
{



}




void Can_m_FdBusoffHandler(void)
{



}




void Can_m_FdFlagclearHandler(void)
{



}
