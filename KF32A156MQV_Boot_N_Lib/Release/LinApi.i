# 1 "../LinUds/LinApi.c"
# 1 "E:\\03_Projects\\16_HZTQ\\01_SG\\KF32A156MQV_Boot_FYL_N_Lib\\Release//"
# 1 "<command-line>"
# 1 "../LinUds/LinApi.c"


# 1 "../LinUds/..\\System\\System_Flash.h" 1




# 1 "E:\\03_Projects\\16_HZTQ\\01_SG\\KF32A156MQV_Boot_FYL_N_Lib/type.h" 1




typedef unsigned char INT8U;
typedef signed char INT8S;
typedef unsigned short INT16U;
typedef signed short INT16S;
typedef unsigned int INT32U;
typedef signed int INT32S;
typedef unsigned long long INT64U;
typedef signed long long INT64S;
typedef float FP32;
typedef double FP64;
# 6 "../LinUds/..\\System\\System_Flash.h" 2



extern void System_Flash_Read_INT8U(INT32U Base_Addr, INT32U Len, INT8U* Buf);
extern INT32U System_Flash_Erase_Page(INT16U Page, INT16U Amount);
extern void System_Flash_Read_aPage_ByteMode(INT16U Page, INT8U *Buf);
extern INT32U System_Flash_Write_8NByte(INT32U Addr, INT32U Len, INT8U *Buf);

void System_Flash_Read_INT32U(INT32U Base_Addr, INT32U Len, INT32U* Buf);
extern INT32U System_Flash_Write_Page(INT16U Page, INT16U Amount, INT32U *Buf);
extern INT32U System_Flash_Erase_And_Write_Page(INT16U Page, INT16U Amount, INT32U *Buf);

extern INT32U System_Flash_Write_8NBytes(INT32U Address, INT32U Length, INT32U *Buf);
extern INT32U System_Flash_Write_8Byte(INT32U Address, INT32U *Buf);
extern void System_Flash_Read_byte(INT32U Base_Addr, INT32U Len, INT8U* Buf);

extern void Flash_WriteWord(unsigned long Base_Addr,unsigned long long rawdata);
extern void Flash_EraseSector(unsigned long Base_Addr);
# 4 "../LinUds/LinApi.c" 2
# 1 "../LinUds/..\\LinUds\\LinApi.h" 1
# 52 "../LinUds/..\\LinUds\\LinApi.h"
extern unsigned char realBootVer[9];

extern unsigned char hw_ver_buf[5];
extern unsigned char sw_num_buf[9];
extern unsigned char sw_ver_buf[6];





extern unsigned char AppCheckFailFor8Byte;
extern unsigned char Can_ExternalReprogrammingFlag;


extern unsigned char ign_vol(void);
extern unsigned char FLASH_Program1LongWord(unsigned long int u32NVMTargetAddress, unsigned long long u8DwData);
extern unsigned char FlashDrv_WriteJust3Flag(unsigned long int justflag);
extern unsigned long FlashDrv_GetJust3Flag(void);
extern unsigned char API_Can_Get_EngStatus(void);

extern void SetBootProgFlag(unsigned char flag);
extern unsigned char GetBootProgFlag(void);


extern void jump(void);

extern void LIN_TASK(void);

unsigned char ValidAppPresent(void);

extern void lintxdeal_only_for_indie(void);

extern unsigned char linrxfinishflag;


unsigned char FlashDrv_WriteBootVer(unsigned long* BootVer);
unsigned int* FlashDrv_GetBootVer(void);
unsigned char FlashDrv_JustBootVerClear(void);

unsigned char FlashDrv_JustFlagClear(void);
# 100 "../LinUds/..\\LinUds\\LinApi.h"
extern unsigned char INIT_LINS_NAD_ADDR ;

extern unsigned long get_app_start_addr(void);
# 5 "../LinUds/LinApi.c" 2
# 1 "../LinUds/LinSUds.h" 1
# 35 "../LinUds/LinSUds.h"
typedef struct{
unsigned char * reqDataPtr;
unsigned short reqDataLenField;
unsigned char * resDataPtr;
unsigned short resDataLenField;
}u_UDS_Mess_Context;

typedef enum
{
    UdsDiagSupportDefaultSessionState =1,
    UdsDiagSupportProgrammingSessionState =2,
    UdsDiagSupportExtendedSessionState =3,
    UdsDiagSupportBothSessionState =4
}SessionStateSupType;


typedef enum
{
    uUsdtResponseNone,
    uUsdtResponsePositive,
    uUsdtResponseNegative,
    uUsdtResponseNegativeResPending
} u_UsdtNetResType;
# 160 "../LinUds/LinSUds.h"
extern unsigned short int FlashBlockSize;
# 178 "../LinUds/LinSUds.h"
extern unsigned long use_set_flash_start_app_add ;
# 193 "../LinUds/LinSUds.h"
extern unsigned char CAN_IapDataBuffer[2048];
extern unsigned char CAN_IapDataBuffer_temp[2048];
void Can_FBLInit(void);
void Can_Jump_To_Application_Work(void);
void CheckProgramAndStayInBootFlag(void);


extern unsigned char SecurityAccessSuccess;
extern unsigned char SEEDREQFLAG;

extern unsigned long EarsyFlashFlag;

typedef struct{
    unsigned short RequestDelayTime;
    unsigned short AttemptsDelayTime;
    unsigned char RequestDelaySwitch;
    unsigned char AttemptsDelaySwitch;
    unsigned char UnsuccessfulAttemptsTime;
   unsigned char ContinuteSeedCNT;
}SecurityAccessDelayTime;

extern SecurityAccessDelayTime u_UDS_SecurityAccessDelay;


extern unsigned char Buf_SecurityAttCount[2];


typedef struct
{
 unsigned char RequestDownloadFlg;
 unsigned char WriteFlashBlockFlag;
 unsigned char DownloadFlashDriverFlag;
 unsigned char TransferExitFlag;
 unsigned char ReceiveDataFlishFlag;
 unsigned char ReceiveAllDataFlag;
 unsigned char EraseFlashNGFlag;
 unsigned char WritedataNGFlag;
 unsigned char ReceiveHeadInfoFlag;
 unsigned char BlcokSequenceCounter;
 unsigned char SoftwareVersion[3];
 unsigned short FlashPackageIndex;
 unsigned short FlashBlockCounter;
 unsigned long ReveiceBytes;
 unsigned long MemoryAddress;
 unsigned long MemorySize;
}_FBL;

extern _FBL FBL;


extern void Uds_PowerOnInit(void);
extern void Uds_Task(void);
extern void Uds_SetState(unsigned char autoTransToDefSess);
extern void Uds_TransmitResPending(void);
extern void Uds_RxPrcoessFinishedStartResp(void);

extern unsigned char Uds_GetEeproNad(void);
extern unsigned char* Uds_PhysFuncGetBuffer(unsigned char rawNad, unsigned short dataLength);

extern void Uds_PhysReqInd(unsigned char nad,unsigned short dataLen);

extern void Uds_SetProtect(unsigned char u_protected);


extern void DiagApp_ResetDelay_Start(unsigned char ResetType);
extern void DiagApp_ResetDelay_Process(void);


extern void Creat_SA_Count(void);
extern unsigned long SA_GetCounter(void);
extern void SA_Random(unsigned char* ReqSeed);
void SA_GenerateKey(unsigned char* RndSeed,unsigned char* key);
extern void Uds_TimerTask(void);

void Run_S31_EraseFlash_Task(void);

extern unsigned short API_S3_Server_Timer(void) ;
extern unsigned char API_Get_Session_Sta(void) ;
extern void init_crc_table(void) ;



void rx_lin_mult_patch(void);

void Flash_Erase_task(void);

void lintxdeal_only_for_indie(void);
void set_lin_res_timeout_timer(unsigned char va);
void lin_res_timeout_deal(void);
void Run_S31_EraseFlash_Task_chipon(void);
# 6 "../LinUds/LinApi.c" 2

# 1 "../LinUds/..\\LinUds\\LinExtApi.h" 1




extern void lin_boot_init(void);
extern void LIN_FBL_TASK(void);

extern void API_Lin_MessageUpdate(unsigned char msgID,unsigned char len,unsigned char* pMsgData);


extern unsigned char Ser313DRESOK;
extern unsigned char lintxmutFrameNum;
extern unsigned char DiagNad;
unsigned char get_lin_nad_addr(void);

extern unsigned char lintxbuf[32];
# 27 "../LinUds/..\\LinUds\\LinExtApi.h"
extern void set_lin_tp_timeout_time(unsigned char time);





extern void set_lin_nad_addr(unsigned char nad);



extern void set_app_start_addr(unsigned long addr);



extern void set_app_update_blocksize(unsigned short int size);







extern void Set_API_Security_Unlock(unsigned char st);
extern unsigned char Get_API_Security_Unlock(void);
extern unsigned char* API_Security_Unlock(unsigned char* RndSeed);




extern void Set_Boot_Version(unsigned char* ver);
# 8 "../LinUds/LinApi.c" 2






unsigned char ign_vol(void)
{
  return 1;
}

unsigned char FLASH_Program1LongWord(unsigned long int u32NVMTargetAddress, unsigned long long u8DwData)
{
  Flash_WriteWord(u32NVMTargetAddress,u8DwData);
  return 0;
}

unsigned char FlashDrv_WriteJust3Flag(unsigned long int justflag)
{
   Flash_WriteWord(0xB810,justflag);
   return 0;
}

unsigned long int FlashDrv_GetJust1Flag(void)
{
    return ((unsigned long )(*(unsigned long *)(0xB800)));
}

unsigned char FlashDrv_JustFlagClear(void)
{
     Flash_EraseSector(0xB800);
     return 0;
}

unsigned long FlashDrv_GetJust3Flag(void)
{
    return ((unsigned long )(*(unsigned long *)(0xB810)));
}


unsigned char FlashDrv_EraseSector(unsigned long dest)
{
     Flash_EraseSector(dest);
     return 0;
}

unsigned char API_Can_Get_EngStatus(void)
{
  return 0;
}

unsigned char bootprogflag=0;
void SetBootProgFlag(unsigned char flag)
{
    bootprogflag=flag;
}
unsigned char GetBootProgFlag(void)
 {
    return bootprogflag;
 }






unsigned char realBootVer[9];


unsigned char BootVerChange=0;


unsigned char hw_ver_buf[5];
unsigned char sw_num_buf[9];
unsigned char readBootVer[9];
unsigned char sw_ver_buf[6];
void lin_boot_init(void)
{

    unsigned char i;
    unsigned long long temp1=0,temp2=0;

   SetBootProgFlag(0);
   CheckProgramAndStayInBootFlag();

          ISO17987_InitPowerOn();
          Uds_PowerOnInit();
          init_crc_table();

          if(Can_ExternalReprogrammingFlag==1)
          {

            Uds_SetState(0X02);
            FlashDrv_JustFlagClear();
          }


          for(i=0;i<5;i++)
          {
           hw_ver_buf[i]= ((unsigned char)(*(unsigned char *)(0xB400 +i)));
          }
          for(i=0;i<9;i++)
    {
        sw_num_buf[i]= ((unsigned char)(*(unsigned char *)(0xB410 +i)));
    }
          for(i=0;i<6;i++)
    {
        sw_ver_buf[i]= ((unsigned char)(*(unsigned char *)(0xB420 +i)));
    }




          for(i=0;i<9;i++)
          {
            readBootVer[i]=((unsigned char)(*(unsigned char *)(0xBC00 +i)));
            if(readBootVer[i]!=realBootVer[i])
            {
              BootVerChange=1;
            }
          }

          if(BootVerChange==1)
          {
            FlashDrv_JustBootVerClear();

            temp1=realBootVer[7];
            temp1=(temp1<<8)|realBootVer[6];
            temp1=(temp1<<8)|realBootVer[5];
            temp1=(temp1<<8)|realBootVer[4];
            temp1=(temp1<<8)|realBootVer[3];
            temp1=(temp1<<8)|realBootVer[2];
            temp1=(temp1<<8)|realBootVer[1];
            temp1=(temp1<<8)|realBootVer[0];

            temp2=realBootVer[8];

            Flash_WriteWord(0xBC00 +0,temp1);
            Flash_WriteWord(0xBC00 +8,temp2);

            BootVerChange=0;
          }






}


void LIN_FBL_TASK(void)
{
    LIN_TASK();
    jump();
}


void CheckProgramAndStayInBootFlag(void)
{
    unsigned long flag2;
# 178 "../LinUds/LinApi.c"
    {
        flag2 = FlashDrv_GetJust1Flag();
        if(flag2==0x0001)
        {
          Can_ExternalReprogrammingFlag=1;
        }
        else
        {
          Can_ExternalReprogrammingFlag=0;
        }
    }
}

void Can_Jump_To_Application_Work(void)
{





    if((FlashDrv_GetJust3Flag()!=0xABCD1234)&&(Can_ExternalReprogrammingFlag==0) )
    {



     Boot_App_Jump_To_Application();
    }
}



unsigned char udsbootdelayjump;
void jump(void)
{

    if((udsbootdelayjump++>=1)&&(GetBootProgFlag()==0))
    {

        udsbootdelayjump=0;
     if(ValidAppPresent()==1)
    {
         Can_Jump_To_Application_Work();
    }
    }
  if(API_S3_Server_Timer()==0)
  {
   SetBootProgFlag(0);
   if((API_S3_Server_Timer()==0)&&(API_Get_Session_Sta()==0x01))
   {
     Can_ExternalReprogrammingFlag=0;
     if((FlashDrv_GetJust1Flag()!=0xffffffff)&&(FlashDrv_GetJust3Flag()!=0xABCD1234))FlashDrv_JustFlagClear();

   }
  }


}

unsigned long AppPtr1=0,AppPtr2=0;
unsigned char ValidAppPresent(void)
{

  unsigned long rdbuf;





  AppPtr1=((unsigned long )(*(unsigned long *)(get_app_start_addr())));
  AppPtr2=((unsigned long )(*(unsigned long *)(get_app_start_addr()+4)));

  rdbuf=FlashDrv_GetJust1Flag();

  if(AppPtr1!= 0xFFFFFFFF)
  {
     return 1;
  }
  else
  {
    return 0;
  }
}




void API_Can_MainHost_Reset(unsigned ResetType)
{
    switch(ResetType)
    {
    case 0x01:
         if(AppCheckFailFor8Byte==1)
         {
             FlashDrv_JustFlagClear();
             AppCheckFailFor8Byte=0;
          }


         asm("reset");
        break;
    case 0x03:


     asm("reset");
        break;
    default:
        break;
    }
}


unsigned char FlashDrv_WriteBootVer(unsigned long * BootVer)
{

   unsigned long long tempvalue1=0,tempvalue2=0;
   tempvalue1=BootVer[1];
   tempvalue1=tempvalue1<<32|BootVer[0];
   tempvalue2=BootVer[2];

   {


   }
   Flash_WriteWord(0xBC00 +0,tempvalue1);
   Flash_WriteWord(0xBC00 +8,tempvalue2);
   return 0;
}
unsigned int tempBootVer[3];
unsigned int* FlashDrv_GetBootVer(void)
{

    unsigned char i;
    for(i=0;i<3;i++)
    {
      tempBootVer[i] = ((unsigned long )(*(unsigned long *)(0xBC00 +i*4)));
    }
    return tempBootVer;
}
unsigned char FlashDrv_JustBootVerClear(void)
{
     Flash_EraseSector(0xBC00);
     return 0;
}



void set_lin_tp_timeout_time(unsigned char time)
{
  if(time<5)time=5;
  set_lin_res_timeout_timer(time);
}


void set_lin_nad_addr(unsigned char nad)
{
 if(nad==0)nad=1;
 INIT_LINS_NAD_ADDR=nad;

 DiagNad=INIT_LINS_NAD_ADDR;
}

void set_app_update_blocksize(unsigned short int size)
{
   if(size<=64)size=64;
   else if((size>64)&&(size<=128))size=128;
   else if((size>128)&&(size<=256))size=256;
   else size=1024;

   FlashBlockSize=size;
}

void set_app_start_addr(unsigned long addr)
{
 if(addr>=0xC000)
 {
   use_set_flash_start_app_add=addr;
 }
}



unsigned long get_app_start_addr(void)
{
 return use_set_flash_start_app_add;
}

unsigned char get_lin_nad_addr(void)
{
 return INIT_LINS_NAD_ADDR;
}



void Set_Boot_Version(unsigned char* ver)
{
 unsigned char i;
 for(i=0;i<9;i++)
 {
  realBootVer[i]=ver[i];
 }
}
