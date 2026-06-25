# 1 "../LinUds/LinSUds.c"
# 1 "E:\\03_Projects\\16_HZTQ\\01_SG\\KF32A156MQV_Boot_FYL_N_Lib\\Release//"
# 1 "<command-line>"
# 1 "../LinUds/LinSUds.c"




# 1 "../LinUds/LinS17987_2.h" 1
# 29 "../LinUds/LinS17987_2.h"
typedef unsigned short tRxTxTimer;

typedef union
{
    unsigned char * PtrUdsLayerDataBuf;
} DataBufPtr;

typedef struct
{
    DataBufPtr DataBufferPtr;
    unsigned short DataIndex;
    unsigned short DataLength;
    unsigned int SNum:4;
} tRxInfoStruct;

typedef struct
{
    unsigned char *DataBufferPtr;
    unsigned short DataIndex;
    unsigned short DataLength;
    unsigned int SNum:4;
} tTxInfoStruct;

struct tCopyToLinInfoStruct
{
    unsigned char* pDestination;
    unsigned char* pSource;
    unsigned short Length;
};
typedef struct tCopyToLinInfoStruct tCopyDataToLinInfoStruct;
typedef struct tCopyToLinInfoStruct * tCopyDataToLinInfoStructPtr;

extern unsigned short uUdsDiagResHandle[1];
extern unsigned char* uUdsDiagTxMsgData[1];



extern void ISO17987_IntMemCpy( void *pDest, void* pSrc, unsigned short nCnt);
extern void ISO17987_InitPowerOn(void);
extern void ISO17987_Init(void);
extern void ISO17987_Rx3C(void );
extern unsigned char ISO17987_Rx3DHeader(void);
extern unsigned char ISO17987_Rx3DHeader_ForSpe(void);
extern unsigned char ISO17987_Transmit( unsigned char *pdata, unsigned short count);
extern void ISO17987_Task(void);
extern void ISO17987_TxTask(void);
extern void ISO17987_RxTask(void);
extern void ISO17987_RxResetBus(void);
extern void ISO17987_TxResetBus(void);
extern unsigned char Uds_CopyToLIN(tCopyDataToLinInfoStructPtr infoStruct);
# 6 "../LinUds/LinSUds.c" 2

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
 unsigned char CAN_IapDataBuffer[2048];
 unsigned char CAN_IapDataBuffer_temp[2048];
void Can_FBLInit(void);
void Can_Jump_To_Application_Work(void);
void CheckProgramAndStayInBootFlag(void);


 unsigned char SecurityAccessSuccess;
 unsigned char SEEDREQFLAG;

 unsigned long EarsyFlashFlag;

typedef struct{
    unsigned short RequestDelayTime;
    unsigned short AttemptsDelayTime;
    unsigned char RequestDelaySwitch;
    unsigned char AttemptsDelaySwitch;
    unsigned char UnsuccessfulAttemptsTime;
   unsigned char ContinuteSeedCNT;
}SecurityAccessDelayTime;

 SecurityAccessDelayTime u_UDS_SecurityAccessDelay;


 unsigned char Buf_SecurityAttCount[2];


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

 _FBL FBL;


 void Uds_PowerOnInit(void);
 void Uds_Task(void);
 void Uds_SetState(unsigned char autoTransToDefSess);
 void Uds_TransmitResPending(void);
 void Uds_RxPrcoessFinishedStartResp(void);

 unsigned char Uds_GetEeproNad(void);
 unsigned char* Uds_PhysFuncGetBuffer(unsigned char rawNad, unsigned short dataLength);

 void Uds_PhysReqInd(unsigned char nad,unsigned short dataLen);

 void Uds_SetProtect(unsigned char u_protected);


 void DiagApp_ResetDelay_Start(unsigned char ResetType);
 void DiagApp_ResetDelay_Process(void);


 void Creat_SA_Count(void);
 unsigned long SA_GetCounter(void);
 void SA_Random(unsigned char* ReqSeed);
void SA_GenerateKey(unsigned char* RndSeed,unsigned char* key);
 void Uds_TimerTask(void);

void Run_S31_EraseFlash_Task(void);

 unsigned short API_S3_Server_Timer(void) ;
 unsigned char API_Get_Session_Sta(void) ;
 void init_crc_table(void) ;



void rx_lin_mult_patch(void);

void Flash_Erase_task(void);

void lintxdeal_only_for_indie(void);
void set_lin_res_timeout_timer(unsigned char va);
void lin_res_timeout_deal(void);
void Run_S31_EraseFlash_Task_chipon(void);
# 8 "../LinUds/LinSUds.c" 2

# 1 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h" 1
# 10 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h"
# 1 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdarg.h" 1
# 9 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdarg.h"
typedef unsigned char * va_list;
# 11 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h" 2
# 25 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h"
typedef void *STREAM;
# 67 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h"
extern char getchar (void);
extern char fgetchar (STREAM *stream);

extern int putchar (int c);
extern int fputchar (int c,STREAM *stream);
# 114 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h"
extern int puts (const char *);
extern int fputs(const char *str,STREAM *stream);




extern char _scanf_buf_[256];

extern char getche(void);





extern char * gets(char * s);
extern char * cgets(char * s);

extern int scanf (const char * fmt, ...);
extern int vscanf (const char * fmt, va_list ap);

extern int fscanf (const char * str,const char * fmt, ...);
extern int sscanf (const char * str,const char * fmt, ...);

extern int vsscanf(const char * str,const char * fmt, va_list ap);




extern int printf (const char *fmt, ...);

extern int fprintf (STREAM *stream, const char *fmt, ...);

extern int sprintf (char *str, const char *fmt, ...);
extern int snprintf (char *str, unsigned int n, const char *format, ...);




extern int vprintf (const char *fmt, va_list ap);
extern int vfprintf (STREAM *stream, const char *fmt, va_list ap);
extern int vsprintf (char *str, const char *fmt, va_list ap);
extern int vsnprintf (char *s, unsigned int n, const char *format, va_list ap);
# 184 "D:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys/stdio.h"
extern void printf_small (const char *fmt, ...);
extern void printf_tiny (const char *fmt, ...);
# 10 "../LinUds/LinSUds.c" 2

# 1 "../LinUds/LinExtApi.h" 1




extern void lin_boot_init(void);
extern void LIN_FBL_TASK(void);

extern void API_Lin_MessageUpdate(unsigned char msgID,unsigned char len,unsigned char* pMsgData);


extern unsigned char Ser313DRESOK;
extern unsigned char lintxmutFrameNum;
extern unsigned char DiagNad;
unsigned char get_lin_nad_addr(void);

extern unsigned char lintxbuf[32];
# 27 "../LinUds/LinExtApi.h"
extern void set_lin_tp_timeout_time(unsigned char time);





extern void set_lin_nad_addr(unsigned char nad);



extern void set_app_start_addr(unsigned long addr);



extern void set_app_update_blocksize(unsigned short int size);







extern void Set_API_Security_Unlock(unsigned char st);
extern unsigned char Get_API_Security_Unlock(void);
extern unsigned char* API_Security_Unlock(unsigned char* RndSeed);




extern void Set_Boot_Version(unsigned char* ver);
# 12 "../LinUds/LinSUds.c" 2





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
# 18 "../LinUds/LinSUds.c" 2





unsigned short int FlashBlockSize=128;
unsigned long use_set_flash_start_app_add =0xC800;



unsigned char DiagNad=0;





  unsigned char INIT_LINS_NAD_ADDR=0x8C;
# 52 "../LinUds/LinSUds.c"
static unsigned char u_UdsBuf[1024+2];


typedef struct{
    unsigned char CurSessionState;
    unsigned char Nad;
    unsigned char AddrType;
    u_UsdtNetResType ResType;
    unsigned char IsSupPosResEnable;
    unsigned char IsProtected;
    u_UDS_Mess_Context DataContext;
}u_UDS_Mes_Context_Ctrl_Info;



 u_UDS_Mes_Context_Ctrl_Info u_Msg_Cont_Info;



static unsigned short u_UdsP2Timer;
static unsigned short u_UdsS3Timer;
# 82 "../LinUds/LinSUds.c"
unsigned char SecurityAccessSuccess=0;
SecurityAccessDelayTime u_UDS_SecurityAccessDelay;
unsigned char GenerateKey[4];
unsigned char seedlocal[4];
unsigned char Buf_SecurityAttCount[2];

unsigned char Start_EraseFlash=0;

_FBL FBL;
unsigned char CAN_IapDataBuffer[2048];
unsigned char CAN_IapDataBuffer_temp[2048];
unsigned char Can_RoutineStayInBootFlag;
unsigned char Can_ExternalReprogrammingFlag;



unsigned char Ser31eraseBusy=0;
unsigned char Ser313DRESOK=0;
unsigned char Ser31erasestep=0;

unsigned char lintxbuf[32];




void Uds_AssignNad(unsigned char nad, unsigned char dataLen, unsigned char* data)
{
      unsigned char sid;

       sid=data[0];




 u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

 u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
 u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
 u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 152 "../LinUds/LinSUds.c"
}

void Uds_AssignFrameIdentifier(unsigned char nad, unsigned char dataLen, unsigned char* data)
{
      unsigned char sid;

       sid=data[0];




 u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

 u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
 u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
 u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 199 "../LinUds/LinSUds.c"
}

void Uds_ReadByIdentifier(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;

       sid=data[0];




 u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

 u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
 u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
 u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 246 "../LinUds/LinSUds.c"
}


void Uds_ConditionalChangeNAD(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;

       sid=data[0];




 u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

 u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
 u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
 u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 294 "../LinUds/LinSUds.c"
}


void Uds_DataDump(unsigned char nad, unsigned char dataLen, unsigned char* data)
{
      unsigned char sid;

       sid=data[0];




 u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

 u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
 u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
 u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 342 "../LinUds/LinSUds.c"
}


void Uds_AssignFrameIdentifierRange(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;

       sid=data[0];




 u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

 u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
 u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
 u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
 u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 390 "../LinUds/LinSUds.c"
}




const unsigned char SW_Number_L[9]={0x38,0x53,0x00,0x11,0xA9,0x84,0x00,0x01,0x01};
const unsigned char SW_Number_R[9]={0x38,0x53,0x00,0x11,0xA9,0x84,0x00,0x02,0x02};

void Uds_ReadDataByIdentifier(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
   unsigned char Nrc_Code=0;
     unsigned char resdata[32];
     unsigned char reslen=0;
     unsigned char i;

     unsigned short did;

     sid=data[0];

      did=data[1]<<8|data[2];

     if(dataLen!=3)
   {
     Nrc_Code=0x13;
   }
   else
   {
     switch(did)
    {
# 443 "../LinUds/LinSUds.c"
     case 0xF8C3:







      reslen=5+3;
      resdata[0]=hw_ver_buf[0];
      resdata[1]=hw_ver_buf[1];
      resdata[2]=hw_ver_buf[2];
      resdata[3]=hw_ver_buf[3];
      resdata[4]=hw_ver_buf[4];
      break;


     case 0xF8C4:







      reslen=9+3;
      for(i=0;i<9;i++)
      {
        resdata[i]=sw_num_buf[i];
      }
      break;


     case 0xF8C0:







      reslen=9+3;
      resdata[0]=realBootVer[0];
      resdata[1]=realBootVer[1];
      resdata[2]=realBootVer[2];
      resdata[3]=realBootVer[3];
      resdata[4]=realBootVer[4];
      resdata[5]=realBootVer[5];
      resdata[6]=realBootVer[6];
      resdata[7]=realBootVer[7];
      resdata[8]=realBootVer[8];
      break;


     case 0xF8C5:







      reslen=6+3;
      for(i=0;i<6;i++)
      {
        if((((unsigned long )(*(unsigned long *)(use_set_flash_start_app_add)))!=0xffffffff)
         &&(FlashDrv_GetJust3Flag()!=0xABCD1234))
        {
          resdata[i]=sw_ver_buf[i];
        }
        else
        {
         resdata[i]=0x00;
        }
      }
      break;

     default:
      Nrc_Code=0x31;
      break;

    }

   }


  if(Nrc_Code==0)
 {



  u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

  u_Msg_Cont_Info.DataContext.resDataLenField=reslen;
  u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
  u_Msg_Cont_Info.DataContext.resDataPtr[1]=did>>8;
  u_Msg_Cont_Info.DataContext.resDataPtr[2]=did;
  for(i=0;i<(reslen-3);i++)
  {
    u_Msg_Cont_Info.DataContext.resDataPtr[3+i]=resdata[i];
  }




 }
 else
 {


   u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

   u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
   u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
   u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
   u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
   u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
   u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
   u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 576 "../LinUds/LinSUds.c"
  }

}


unsigned char WritePrintIDFlag;

void Uds_WriteDataByIdentifier(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
   unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char resdata[4];
     unsigned char reslen=0;

   unsigned short did;

      sid=data[0];

    currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);

     did=data[1]<<8|data[2];

     if(currSession==0x01)
   {
     Nrc_Code= 0x7F;
   }
   else if(dataLen<2)
   {
    Nrc_Code=0x13;
   }
   else if(u_Msg_Cont_Info.IsProtected!=0)
   {
     Nrc_Code=0x33;
   }

   else
   {
     switch(did)
    {
      case 0xF186:
       if(dataLen!=6)
      {
        Nrc_Code=0x13;
      }
      else
      {

        u_Msg_Cont_Info.ResType=uUsdtResponseNegativeResPending;
        u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
        u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
        u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
        u_Msg_Cont_Info.DataContext.resDataPtr[2]=0x78;
        u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
        u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
        u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;

         Nrc_Code=0;
         reslen=3;
      }
      break;

     case 0xF190:
          Nrc_Code=0;
         reslen=3;
       break;

     default:
       Nrc_Code=0x31;
      break;

    }
   }


 if(Nrc_Code==0)
 {



  u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

  u_Msg_Cont_Info.DataContext.resDataLenField=reslen;
  u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
  u_Msg_Cont_Info.DataContext.resDataPtr[1]=did>>8;
  u_Msg_Cont_Info.DataContext.resDataPtr[2]=did;
  u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
 }
 else
 {


   u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

   u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
   u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
   u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
   u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
   u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
   u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
   u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 691 "../LinUds/LinSUds.c"
  }
}
# 705 "../LinUds/LinSUds.c"
void Uds_SessionControl(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid=0;
     unsigned char req_session=0;
     unsigned char Nrc_Code=0;
     unsigned char currSession=0;

       sid=data[0];
      req_session=data[1];
      currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);


     if(dataLen!=2)
   {
    Nrc_Code=0x13;
   }
   else if(req_session==0||req_session>3)
   {
    Nrc_Code=0x12;
   }
      else
   {

          if(((currSession==0x02)&&(req_session==0x03)))
            {
         Nrc_Code=0x7E;
            }
      else if(((currSession==0x01)&&(req_session==0x02)))
            {
        Nrc_Code=0x7E;
            }
      else
      {

       SEEDREQFLAG=0;
       SecurityAccessSuccess=0;
       Uds_SetProtect(0x01);


       if(req_session==0x02)
       {
         if(API_Can_Get_EngStatus()!=0)
         {
          Nrc_Code=0x22;

          u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

          u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
          u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
          u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
          u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
          u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
          u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
          u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
          return;
         }
         Can_ExternalReprogrammingFlag=1;
                                                                        SecurityAccessSuccess=0;
       }
# 773 "../LinUds/LinSUds.c"
       u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

       u_Msg_Cont_Info.DataContext.resDataLenField=0x02;
       u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
       u_Msg_Cont_Info.DataContext.resDataPtr[1]=req_session;
       u_Msg_Cont_Info.DataContext.resDataPtr[2]=0x00;
       u_Msg_Cont_Info.DataContext.resDataPtr[3]=(unsigned char)(5*10);
       u_Msg_Cont_Info.DataContext.resDataPtr[4]=(unsigned char)((200)>>8);
       u_Msg_Cont_Info.DataContext.resDataPtr[5]=(unsigned char)(200);

       Uds_SetState(req_session);







       if((currSession==0x01)&&(req_session==0x03))
       {
         SetBootProgFlag(1);
       }
       }




   }

   if(Nrc_Code!=0)
   {
    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

     u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
# 841 "../LinUds/LinSUds.c"
}
# 850 "../LinUds/LinSUds.c"
void Uds_ResetEcu(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char Nrc_Code=0;
     unsigned char currSession=0;
     unsigned char resettype=0;

       sid=data[0];
      resettype=data[1];
      currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);


     if(dataLen!=2)
   {
    Nrc_Code=0x13;
   }






   else if((resettype!=0x01)&&(resettype!=0x03))
   {
    Nrc_Code=0x12;
   }
      else if(API_Can_Get_EngStatus()!=0)
   {
     Nrc_Code=0x22;
   }
   else
   {
     DiagApp_ResetDelay_Start(resettype);
   }


   if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x02;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=resettype;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
   else
   {


    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 927 "../LinUds/LinSUds.c"
     }

}


unsigned char DiagAppResetType = 0;
unsigned short DiagAppResetTimer = 0;
void DiagApp_ResetDelay_Start(unsigned char ResetType)
{
    DiagAppResetType = ResetType;
    DiagAppResetTimer = 50;
}
void DiagApp_ResetDelay_Process(void)
{
    if(DiagAppResetType!=0)
    {
        if(DiagAppResetTimer>0)
        {
            DiagAppResetTimer--;
        }
        if(DiagAppResetTimer==0)
        {
            API_Can_MainHost_Reset(DiagAppResetType);
            DiagAppResetTimer=0;
            DiagAppResetType=0;
        }
    }
}

unsigned char DiagProgramReqEn=0;
unsigned short DiagProgramReqTimer=0;
void DiagApp_ProgramReq_Start(unsigned char delaytime)
{
    DiagProgramReqEn = 1;
    DiagProgramReqTimer = delaytime;
}
void DiagApp_ProgramReq_Process(void)
{
    if(DiagProgramReqEn==1)
    {
        if(DiagProgramReqTimer>0)
        {
            DiagProgramReqTimer--;
        }
        if(DiagProgramReqTimer==0)
        {
            DiagProgramReqEn=0;
            API_Can_MainHost_Reset(0x03);
        }
    }
}
# 988 "../LinUds/LinSUds.c"
void Uds_ClearDtc(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char Nrc_Code=0;
     unsigned long DtcGroup=0;

    sid=data[0];
    DtcGroup=data[1]<<16|data[2]<<8|data[3]<<0;


     if(dataLen!=4)
   {
    Nrc_Code=0x13;
   }
   else if(DtcGroup!=0XFFFFFF)
   {
    Nrc_Code=0x31;
   }
   else
   {

   }

   if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x01;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
   else
   {


    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 1052 "../LinUds/LinSUds.c"
   }
}
# 1062 "../LinUds/LinSUds.c"
void Uds_ReadDtc(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char Nrc_Code=0;
     unsigned char Dtctype=0;

    sid=data[0];
    Dtctype=data[1];
# 1083 "../LinUds/LinSUds.c"
      Nrc_Code=0x11;

      if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;
# 1101 "../LinUds/LinSUds.c"
   }
   else
   {



    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 1129 "../LinUds/LinSUds.c"
      }

}







unsigned char SA_Compare(unsigned char* source,unsigned char* target,unsigned char length )
{
    unsigned char i;
    unsigned char compresult;
    compresult = 1;
    for(i=0;i<length;i++)
    {
        if(target[i]!=source[i])
        {
            compresult=0;
            break;
        }
    }
    return compresult;
}

void Uds_SetProtect(unsigned char u_protected)
{
    u_Msg_Cont_Info.IsProtected=u_protected;
}


void Uds_SecurityAccess(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char parm;
      unsigned char TargetKey[4];
     unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char i;




      sid=data[0];
     parm=data[1];
     currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);

     if(currSession==0x01)
   {
     Nrc_Code= 0x7F;
   }
     else if(dataLen<2)
   {
    Nrc_Code=0x13;
   }
   else if((parm!=0x01)&&(parm!=0x02))
   {
     Nrc_Code=0x12;
   }
   else
   {
     switch(parm)
    {
      case 0x01:
      if(dataLen!=0x02)
            {
                Nrc_Code=0x13;
                break;
            }
            else if(SecurityAccessSuccess==1)
            {
                u_Msg_Cont_Info.DataContext.resDataPtr[1]=0x01;
                for(i=0;i<4;i++)
                {
                    u_Msg_Cont_Info.DataContext.resDataPtr[2+i]=0;
                }
                u_Msg_Cont_Info.DataContext.resDataLenField=0x04;
            }
            else if((u_UDS_SecurityAccessDelay.RequestDelaySwitch==1)
                 ||(u_UDS_SecurityAccessDelay.AttemptsDelaySwitch==1))
            {
                Nrc_Code=0x37;
                break;
            }
            else
            {
                u_Msg_Cont_Info.DataContext.resDataPtr[1]=0x01;

                SEEDREQFLAG=1;
                SA_Random(seedlocal);




                for(i=0;i<4;i++)
                {
                    u_Msg_Cont_Info.DataContext.resDataPtr[2+i]=seedlocal[i];
                }
                u_Msg_Cont_Info.DataContext.resDataLenField=0x04;

                SA_GenerateKey(seedlocal, GenerateKey);
                u_UDS_SecurityAccessDelay.RequestDelaySwitch=0;
                u_UDS_SecurityAccessDelay.RequestDelayTime=0;

            }
      break;

     case 0x02:

             if(dataLen!=0x04)
             {
                Nrc_Code=0x13;
                break;
             }
             else
             {
                if(SEEDREQFLAG)
                {
                    SEEDREQFLAG=0;
                    if( u_UDS_SecurityAccessDelay.AttemptsDelaySwitch==1)
                    {
                        Nrc_Code=0x36;
                        break;
                    }
                    else
                    {
                        TargetKey[0]=data[2];
                        TargetKey[1]=data[3];
                        TargetKey[2]=data[4];
                        TargetKey[3]=data[5];
                        if(SA_Compare(GenerateKey,TargetKey,2))
                        {
                            u_Msg_Cont_Info.DataContext.resDataPtr[1]=0x02;
                            u_Msg_Cont_Info.DataContext.resDataLenField=0x02;
                            Uds_SetProtect(0x00);
                            SecurityAccessSuccess=1;
                            u_UDS_SecurityAccessDelay.AttemptsDelaySwitch=0;
                            u_UDS_SecurityAccessDelay.RequestDelayTime=0;
                            u_UDS_SecurityAccessDelay.RequestDelaySwitch=0;
                            u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime=0;
                            u_UDS_SecurityAccessDelay.ContinuteSeedCNT=0;
                        }
                        else
                        {
                            u_UDS_SecurityAccessDelay.ContinuteSeedCNT=0;
                            Nrc_Code=0x35;

                            if(u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime<3)
                            {
                              u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime++;
                            }
                            if((u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime>=3))
                            {
                                Nrc_Code=0x36;
                                u_UDS_SecurityAccessDelay.AttemptsDelaySwitch=1;
                                u_UDS_SecurityAccessDelay.AttemptsDelayTime=0;
                                u_UDS_SecurityAccessDelay.RequestDelaySwitch=1;
                            }
                        }
                        Buf_SecurityAttCount[0]=u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime;
                        Buf_SecurityAttCount[1]=u_UDS_SecurityAccessDelay.ContinuteSeedCNT;

                 }
                }
                else
                {
                    Nrc_Code=0x24;
           break;
                }
            }

      break;

     default:
      break;
    }
   }


   if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;


    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;





   }
   else
   {


    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 1350 "../LinUds/LinSUds.c"
  }

}


unsigned long sacount=0x12;
void Creat_SA_Count(void)
{
  sacount++;
  if(sacount==0)sacount=0x89;
}
unsigned long SA_GetCounter(void)
{
  return sacount;
}
void SA_Random(unsigned char* ReqSeed)
{
    static unsigned char SA_Counter;
    unsigned char i;
    unsigned char rndcount;
    rndcount=(unsigned char)SA_GetCounter();
    rndcount=(unsigned char)(rndcount+SA_Counter);
    for(i=0;i<4;i++)
    {
        rndcount=((rndcount+1)* 0x4176 + 12345) % 255;
        *ReqSeed++=rndcount;
    }

    SA_Counter++;
    if(SA_Counter==100)
    {
        SA_Counter=0;
    }
}


void SA_GenerateKey(unsigned char* RndSeed,unsigned char* key)
{
    unsigned int KeyResult=0,SaccSeed=0,SaccKey=0;

    unsigned char flag=0;
    unsigned char rxapikey[4];
    unsigned char *pbuf;
# 1403 "../LinUds/LinSUds.c"
    unsigned int KeyK=0x01E8;
# 1413 "../LinUds/LinSUds.c"
    SaccSeed=(RndSeed[0]<<8)|RndSeed[1];
    KeyResult= ((((SaccSeed >> 1) ^ SaccSeed) <<3) ^ (SaccSeed >>2));
    SaccKey = KeyResult ^ KeyK;
    key[0]=(SaccKey>>8)&0xff;
    key[1]=SaccKey&0xff;


 flag=Get_API_Security_Unlock();
 if( flag==0)
 {

 }
 else
 {
  pbuf=API_Security_Unlock(RndSeed);
  key[0]=pbuf[0];
  key[1]=pbuf[1];
 }
# 1500 "../LinUds/LinSUds.c"
}
# 1511 "../LinUds/LinSUds.c"
void Uds_CommunictionCtrl(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char ControlType;
      unsigned char CommunicationType;

      sid=data[0];
     ControlType=data[1];
     CommunicationType=data[2];
     currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);

     if(currSession==0x01)
   {
     Nrc_Code= 0x7F;
   }
     else if(dataLen<2)
   {
    Nrc_Code=0x13;
   }
   else if((ControlType!=0x00)&&(ControlType!=0x03))
   {
     Nrc_Code=0x12;
   }
   else
   {
     switch(ControlType)
        {
        case 0x00:
        case 0x80:
       if(dataLen!=3)
      {
       Nrc_Code=0x13;
       break;
      }
            else if(CommunicationType>0x03||CommunicationType<0x01)
            {
               Nrc_Code=0x31;
        break;
            }
            else
            {

            }
            break;

        case 0x03:
        case 0x83:
        if(dataLen!=3)
      {
       Nrc_Code=0x13;
       break;
      }
            else if(CommunicationType>0x03||CommunicationType<0x01)
            {
               Nrc_Code=0x31;
        break;
            }
            else
            {

            }
            break;

        case 0x01:
        case 0x81:
       if(dataLen!=3)
      {
       Nrc_Code=0x13;
       break;
      }
            else if(CommunicationType>0x03||CommunicationType<0x01)
            {
               Nrc_Code=0x31;
        break;
            }
            else
            {

            }
            break;
        case 0x02:
        case 0x82:
       if(dataLen!=3)
      {
       Nrc_Code=0x13;
       break;
      }
            else if(CommunicationType>0x03||CommunicationType<0x01)
            {
               Nrc_Code=0x31;
        break;
            }
            else
            {

            }
            break;
        default:
            break;
        }
   }


   if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x02;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=ControlType;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
      else
   {


    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 1657 "../LinUds/LinSUds.c"
      }

}
# 1668 "../LinUds/LinSUds.c"
void Uds_IOCtrlByIdentifier(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char Nrc_Code;

       sid=data[0];

      Nrc_Code=0x11;

      if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
   else
   {


     u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

     u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
     u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
     u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
     u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
     u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
     u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
     u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 1719 "../LinUds/LinSUds.c"
   }

}
# 1735 "../LinUds/LinSUds.c"
unsigned char FirstReadFromEEPAttCnt;

unsigned long int CRC32CheckSum=0xffffffff;
unsigned long CRC32CheckSumRx=0x00000000;

unsigned long XGFBLFISHEDFLG=0x00000000;


unsigned long RxNoLast4ByteCRC32Checksum=0x00000000;
unsigned long NoLast4ByteCRC32Checksum=0x00000000;



unsigned long int crc32Cal(unsigned long int crc, unsigned char * buffer, unsigned int size);

 unsigned char flashdownloadflag=0;

 unsigned char RxOkFlashDriverFlag=0;
 unsigned char ActiveFlashDriverOkFlag=0;
 unsigned char RunEraseFlashFlow=0;
 unsigned char flashdrvskipflag=0;

 unsigned char AppCheckFailFor8Byte=0;
 unsigned char AppCheckSumOK=0;



SecurityAccessDelayTime u_UDS_SecurityAccessDelay;
# 1821 "../LinUds/LinSUds.c"
unsigned long int crc_table[256]={0};

void init_crc_table(void)
{
    unsigned long int c;
    unsigned long int i, j;

    for (i = 0; i < 256; i++) {
        c = (unsigned int)i;
        for (j = 0; j < 8; j++) {
            if (c & 1)
                c = 0xedb88320L ^ (c >> 1);
            else
                c = c >> 1;
        }
        crc_table[i] = c;
    }

}

 unsigned long int crc32Cal(unsigned long int crc,unsigned char *buffer, unsigned int size)
{
    unsigned long int crc0=crc;
    unsigned long int tmp;
    unsigned long int i,j;

    for(i=0;i<size;i++)
    {
       crc0 = crc_table[(crc0 ^ buffer[i]) & 0xff] ^ (crc0>> 8);
    }



    return crc0 ;
}
# 1865 "../LinUds/LinSUds.c"
unsigned long FlashIndex =0;
unsigned long SectorAddr =0;
unsigned long int eraseaddr=0xffffffff;
unsigned char ValidAppCheckConfirm=0;

unsigned char s31reqstartflag=0;

void Uds_RoutineControl(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
            unsigned char sid;
     unsigned char Nrc_Code=0;
     unsigned char currSession=0;


            unsigned char state;
            unsigned char EraseFailFlag=0;
            unsigned char RoutineControlType;
            unsigned short RoutineID;

            unsigned char DLC1;

            unsigned char RCOR;

            unsigned char pdata[4];

            unsigned long int rxchecksum=0;
            unsigned long int rxappsize=0;
     unsigned char runresult=0;

            unsigned int erasetime=0;
            unsigned int checktime=0;

     sid=data[0];
     currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);

            RoutineControlType=data[1];
            RoutineID=((unsigned short)data[2]<<8)+(unsigned short)data[3];

            RCOR=data[4];
            eraseaddr=data[5]<<24;
            eraseaddr=eraseaddr|data[6]<<16;
            eraseaddr=eraseaddr|data[7]<<8;
            eraseaddr=eraseaddr|data[8]<<0;

            rxchecksum=data[4]<<24;
            rxchecksum=rxchecksum|data[5]<<16;
            rxchecksum=rxchecksum|data[6]<<8;
            rxchecksum=rxchecksum|data[7]<<0;

            rxappsize=data[9]<<24;
            rxappsize=rxappsize|data[10]<<16;
            rxappsize=rxappsize|data[11]<<8;
            rxappsize=rxappsize|data[12]<<0;
# 1936 "../LinUds/LinSUds.c"
                  {
                          switch(RoutineID)
                          {
                                  case 0xDFFF:

                                    if(currSession!=0x02)
                                    {
                                                    Nrc_Code=0x7F;
                                    }
                                    else if(dataLen<4)
                                    {
                                                    Nrc_Code=0x13;
                                    }
                                    else if((RoutineControlType!=01)&&(RoutineControlType!=03))
                                    {
                                                    Nrc_Code=0x12;
                                    }
# 1977 "../LinUds/LinSUds.c"
                                    else

                                    {
                                      if(RoutineControlType==01)
                                      {







                                         {
                                                RunEraseFlashFlow=0;
                                                EarsyFlashFlag=0;
                                                CRC32CheckSum=0xffffffff;
                                                CRC32CheckSumRx=0x00000000;

                                                XGFBLFISHEDFLG=0x00000000;


                                                RxNoLast4ByteCRC32Checksum=0x00000000;
                                                NoLast4ByteCRC32Checksum=0x00000000;

                                                if(Start_EraseFlash==0)
                                                {

                                                        FlashDrv_WriteJust3Flag(0xABCD1234);

                                                        Start_EraseFlash=1;
                                                }
                                                 Nrc_Code=0x78;
                                                 runresult=0;
                                                 Ser31eraseBusy=1;
                                                 Ser31erasestep=1;
# 2022 "../LinUds/LinSUds.c"
                                                 Nrc_Code=0;
                                                 erasetime=0X0FA0;
                                                 RunEraseFlashFlow=1;
                                                 Ser313DRESOK=0;
# 2072 "../LinUds/LinSUds.c"
                                                }
                                              }
                                              else if(RoutineControlType==03)
                                              {
                                                Nrc_Code=3;

                                              }
                                          }
                                          break;
# 2119 "../LinUds/LinSUds.c"
                                  case 0xDFFE:
                                        flashdrvskipflag=0;
                                        if((dataLen!=0x04)&&(dataLen!=0x08))
                                        {
                                                        Nrc_Code=0x13;
                                        }
                                        else if((RoutineControlType!=01)&&(RoutineControlType!=03))
                                        {
                                                        Nrc_Code=0x12;
                                        }
# 2137 "../LinUds/LinSUds.c"
                                        else
                                        {
                                            if(RoutineControlType==01)
                                            {

            if(flashdownloadflag==1)
            {

              if((CRC32CheckSum==0x0F6A8AE1)&&(CRC32CheckSum==rxchecksum))
              {

              ActiveFlashDriverOkFlag=1;
              checktime=0x64;
              Nrc_Code=1;
              }
              else
              {

               ActiveFlashDriverOkFlag=0;
               checktime=0x64;
               Nrc_Code=1;
              }
            }

              else
              {


              if((CRC32CheckSumRx==0x485A5451)&&(XGFBLFISHEDFLG==0X5347464C))







             {
# 2184 "../LinUds/LinSUds.c"
                                                     Nrc_Code=1;
                                                     checktime=0x64;

                                                        if((CRC32CheckSum==rxchecksum)&&(RxNoLast4ByteCRC32Checksum==NoLast4ByteCRC32Checksum))
                                                        {
                                                           runresult=0x00;
                                                           AppCheckSumOK=1;
                                                           AppCheckFailFor8Byte=1;

                                                           checktime=0x64;
                                                           Nrc_Code=1;
                                                        }
                                                        else
                                                        {


                                                         checktime=0x64;
                                                         Nrc_Code=1; Nrc_Code=1;
                                                        }



                                                }
                                                else
                                                {


                                                     checktime=0x64;
                                                        Nrc_Code=1;
                                                }
                                              }

                                            }
                                            else if(RoutineControlType==03)
                                            {
                                             if(flashdownloadflag==1)
                                             {
                                              flashdownloadflag=0;
                                              if(ActiveFlashDriverOkFlag==0)
                                              {
                                                Nrc_Code=0x22;
                                              }
                                              else
                                              {
                                                 Nrc_Code=3;
                                              }
                                             }
                                             else
                                             {
             if(AppCheckFailFor8Byte==1)
             {
               Nrc_Code=3;
             }
             else
             {
              Nrc_Code=0x22;
             }
                                             }
                                            }
                                        }

                                break;

                                  case 0x0202:
         if(flashdownloadflag==1)
         {
           flashdownloadflag=0;
           if((CRC32CheckSum==0x0F6A8AE1)&&(CRC32CheckSum==rxchecksum))
           {



           Nrc_Code=4;
           }
           else
           {



            Nrc_Code=0x22;
           }
         }
                                  break;

                              default:
                                break;
                          }
     }

    if(Nrc_Code==0)
                  {



                          u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

                          u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
                          u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
                          u_Msg_Cont_Info.DataContext.resDataPtr[1]=RoutineControlType;
                          u_Msg_Cont_Info.DataContext.resDataPtr[2]=RoutineID>>8;
                          u_Msg_Cont_Info.DataContext.resDataPtr[3]=RoutineID&0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[4]=(erasetime>>8)&0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[5]=erasetime&0xff;
                  }
                  else if(Nrc_Code==1)
                  {
                          u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

                          u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
                          u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
                          u_Msg_Cont_Info.DataContext.resDataPtr[1]=RoutineControlType;
                          u_Msg_Cont_Info.DataContext.resDataPtr[2]=RoutineID>>8;
                          u_Msg_Cont_Info.DataContext.resDataPtr[3]=RoutineID&0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[4]=(checktime>>8)&0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[5]=checktime&0xff;
                  }
                  else if(Nrc_Code==3)
                  {
                          u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

                          u_Msg_Cont_Info.DataContext.resDataLenField=0x04;
                          u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
                          u_Msg_Cont_Info.DataContext.resDataPtr[1]=RoutineControlType;
                          u_Msg_Cont_Info.DataContext.resDataPtr[2]=RoutineID>>8;
                          u_Msg_Cont_Info.DataContext.resDataPtr[3]=RoutineID&0xff;
                  }
                  else if(Nrc_Code==4)
                  {
                          u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

                          u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
                          u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
                          u_Msg_Cont_Info.DataContext.resDataPtr[1]=RoutineControlType;
                          u_Msg_Cont_Info.DataContext.resDataPtr[2]=RoutineID>>8;
                          u_Msg_Cont_Info.DataContext.resDataPtr[3]=RoutineID&0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[4]=0;
                          u_Msg_Cont_Info.DataContext.resDataPtr[5]=0;
                  }
# 2337 "../LinUds/LinSUds.c"
                  else
                  {


                          u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

                          u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
                          u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
                          u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
                          u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
                          u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
                          u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;

                  }

}


unsigned char eratimer=0;

unsigned char SER31DATA[8];
unsigned char EraseFailFlag=0;
void Run_S31_EraseFlash_Task(void)
{
  unsigned char state;

  unsigned short result=0;
  unsigned char Nrc_Code;

 if(eratimer>0)eratimer--;

 switch(Ser31erasestep)
 {
  case 1:
    eratimer=100;
    Ser31erasestep=2;
   break;

  case 2:
   if((Ser313DRESOK>=2)&&(eratimer>0))
   {
    Ser313DRESOK=0;
    Ser31eraseBusy=3;
    eratimer=0;
     Ser31erasestep=3;

    for(FlashIndex=0;FlashIndex<200/4;)
    {

      SectorAddr = (unsigned long)use_set_flash_start_app_add + (unsigned long)(FlashIndex*512);
      state = FlashDrv_EraseSector(SectorAddr);
      if(state == 0x00)
      {
        EraseFailFlag=0;
        FlashIndex++;
        RunEraseFlashFlow=1;
        result=0;
      }
      else
      {
        EraseFailFlag=1;
        Nrc_Code=0x72;
        result=1;
        break;
      }

     if((FlashIndex%10)==0x00)
     {

     }
    }
        eratimer=100;

   }
   break;


  case 3:
   if((Ser313DRESOK>=3)&&(eratimer>=0))
   {
    Ser313DRESOK=0;
    Ser31eraseBusy=4;
    eratimer=0;
     Ser31erasestep=4;

    for(FlashIndex=200/4;FlashIndex<200/4*2;)
    {

      SectorAddr = (unsigned long)use_set_flash_start_app_add + (unsigned long)(FlashIndex*512);
      state = FlashDrv_EraseSector(SectorAddr);
      if(state == 0x00)
      {
        EraseFailFlag=0;
        FlashIndex++;
        RunEraseFlashFlow=1;
        result=0;
      }
      else
      {
        EraseFailFlag=1;
        Nrc_Code=0x72;
        result=1;
        break;
      }

     if((FlashIndex%10)==0x00)
     {

     }
    }
    eratimer=100;
   }
   break;

  case 4:
   if((Ser313DRESOK>=3)&&(eratimer>=0))
   {
    Ser313DRESOK=0;
    Ser31eraseBusy=5;
    eratimer=0;
     Ser31erasestep=5;

    for(FlashIndex=200/4*2;FlashIndex<200/4*3;)
    {

      SectorAddr = (unsigned long)use_set_flash_start_app_add + (unsigned long)(FlashIndex*512);
      state = FlashDrv_EraseSector(SectorAddr);
      if(state == 0x00)
      {
        EraseFailFlag=0;
        FlashIndex++;
        RunEraseFlashFlow=1;
        result=0;
      }
      else
      {
        EraseFailFlag=1;
        Nrc_Code=0x72;
        result=1;
        break;
      }

     if((FlashIndex%10)==0x00)
     {

     }
    }
    eratimer=100;
   }
   break;

  case 5:
   if((Ser313DRESOK>=3)&&(eratimer>=0))
   {
    Ser313DRESOK=0;
    Ser31eraseBusy=6;
    eratimer=0;
     Ser31erasestep=6;

    for(FlashIndex=200/4*3;FlashIndex<200/4*4;)
    {

      SectorAddr = (unsigned long)use_set_flash_start_app_add + (unsigned long)(FlashIndex*512);
      state = FlashDrv_EraseSector(SectorAddr);
      if(state == 0x00)
      {
        EraseFailFlag=0;
        FlashIndex++;
        RunEraseFlashFlow=1;
        result=0;
      }
      else
      {
        EraseFailFlag=1;
        Nrc_Code=0x72;
        result=1;
        break;
      }

     if((FlashIndex%10)==0x00)
     {

     }
    }
    eratimer=100;
   }
   break;

  case 6:
   if((Ser313DRESOK>=3)&&(eratimer>=0))
   {
    Ser313DRESOK=0;
    Ser31eraseBusy=7;
    eratimer=1;
     Ser31erasestep=7;
   }
   break;

  case 7:
    eratimer=100;
     Ser31erasestep=8;
    Ser31eraseBusy=8;
    if(EraseFailFlag==0)
    {

      if( FlashDrv_GetJust3Flag()!=0xABCD1234 )
      {
        EraseFailFlag=1;
        result=0x01;
      }
      else
      {
        result=0x00;
      }
    }


       if(result==0)
    {
     u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

     u_Msg_Cont_Info.DataContext.resDataLenField=0x05;
     u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x31+0x40;
     u_Msg_Cont_Info.DataContext.resDataPtr[1]=0x01;
     u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xDFFF>>8;
     u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xDFFF&0xff;
     u_Msg_Cont_Info.DataContext.resDataPtr[4]=result;
     u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;

      SER31DATA[0]=INIT_LINS_NAD_ADDR;
      SER31DATA[1]=0x05;
      SER31DATA[2]=0x71;
     SER31DATA[3]=0x01;
     SER31DATA[4]=0xFF;
     SER31DATA[5]=0x00;
     SER31DATA[6]=0x00;
     SER31DATA[7]=0xFF;

    }
    else
    {

     u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

     u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
     u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
     u_Msg_Cont_Info.DataContext.resDataPtr[1]=0x31;
     u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
     u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
     u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
     u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
    }

   break;

  case 8:
        if((Ser313DRESOK==0xaa)&&(eratimer>=0))
    {
     Ser313DRESOK=0;
       Ser31eraseBusy=0;
      eratimer=0;
    }
   break;


  default:
   break;


 }
# 2693 "../LinUds/LinSUds.c"
}


unsigned char echipondelay=0;
void Run_S31_EraseFlash_Task_chipon(void)
{
 unsigned int i;
 if(Ser31erasestep==1)
 {
  if(Ser313DRESOK==1)
  {
   echipondelay=5;
   Ser313DRESOK=0;
  }
  if(echipondelay>0)
  {
   echipondelay--;
   if(echipondelay==0)
   {
     for(i=0;i<200;)
     {

       SectorAddr = (unsigned long)use_set_flash_start_app_add + (unsigned long)(i*1024);
       FlashDrv_EraseSector(SectorAddr);
       i++;
     }
     Ser31erasestep=0;
   }
  }

 }
}
# 2733 "../LinUds/LinSUds.c"
void Uds_DtcCtrl(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;

     unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char ControlDTCType;

     sid=data[0];
     ControlDTCType=data[1];
     currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);

     if(currSession==0x01)
   {
     Nrc_Code= 0x7F;
   }
     else if(dataLen!=2)
   {
    Nrc_Code=0x13;
   }
   else if((ControlDTCType!=0x01)&&(ControlDTCType!=0x02))
   {
     Nrc_Code=0x12;
   }
   else
   {

   }


   if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x02;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=ControlDTCType;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
   else
   {

    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 2803 "../LinUds/LinSUds.c"
  }

}
# 2814 "../LinUds/LinSUds.c"
void Uds_TestPresent(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char subFunc;
     unsigned char Nrc_Code=0;
     unsigned char notres=0;

       sid=data[0];
      subFunc=data[1];

     if(dataLen!=0x02)
      {
        Nrc_Code=0x13;
      }
      else if((subFunc!=0x00)&&(subFunc!=0x080))
      {
    Nrc_Code=0x12;
   }
   else
   {
    if(subFunc==0x80)
    {
     notres=1;
    }

   }


   if(notres==1)
   {
      u_Msg_Cont_Info.ResType=uUsdtResponseNone;
   }
   else if(Nrc_Code==0)
   {



    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x02;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=subFunc;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
      else
   {


    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 2887 "../LinUds/LinSUds.c"
  }

}







unsigned int CurrBlockSn=0;
unsigned int RxRealDLC=0;

unsigned int curBlockSize=128;

unsigned char resdata[4];
void Uds_ReqDownLoad(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
    unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char dlc,DataFormat,AddressAndLengthFormat;
     unsigned char MemoryAddress[4],MemorySize[4];
     unsigned char resdata[4];
     unsigned char reslen=0;

     curBlockSize=FlashBlockSize;

      sid=data[0];
     currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);

    DataFormat=data[1];
     AddressAndLengthFormat=data[2];

    if(currSession!=0X02)
   {
     Nrc_Code= 0x7F;
   }
   else if(u_Msg_Cont_Info.IsProtected!=0)
   {
     Nrc_Code=0x33;
   }
   else if(dataLen!=11)
   {
    Nrc_Code=0x13;
   }
   else if((DataFormat!=0x00)||(AddressAndLengthFormat!=0x44))
   {
    Nrc_Code=0x31;
   }
   else
   {
    MemoryAddress[0]=data[3];
    MemoryAddress[1]=data[4];
    MemoryAddress[2]=data[5];
    MemoryAddress[3]=data[6];

    MemorySize[0]=data[7];
    MemorySize[1]=data[8];
    MemorySize[2]=data[9];
    MemorySize[3]=data[10];

    FBL.MemoryAddress = ((unsigned long)MemoryAddress[0]<<24)
                + ((unsigned long)MemoryAddress[1]<<16)
                + ((unsigned long)MemoryAddress[2]<<8)
                + (unsigned long)MemoryAddress[3];
    FBL.MemorySize = ((unsigned long)MemorySize[0]<<24)
                + ((unsigned long)MemorySize[1]<<16)
                + ((unsigned long)MemorySize[2]<<8)
                + (unsigned long)MemorySize[3];


     if(FBL.MemoryAddress==0x08000000UL)
     {
      if(FBL.MemorySize>0x3000)
      {
       Nrc_Code=0x31;
      }
      else
      {
       flashdownloadflag=1;
       FBL.DownloadFlashDriverFlag =1;
       FBL.RequestDownloadFlg =1;
       FBL.FlashPackageIndex =0;
       FBL.FlashBlockCounter =0;
       resdata[1] =0x20;
       resdata[2] =(curBlockSize>>8)&0xff;
       resdata[3] =(curBlockSize&0xff)+2;
       reslen=4;

       CRC32CheckSum=0xffffffff;


       NoLast4ByteCRC32Checksum=0xffffffff;
       RxNoLast4ByteCRC32Checksum=0;

       flashdrvskipflag=1;

       CurrBlockSn=1;
       RxRealDLC=0;
      }
     }
     else

     if(FBL.MemoryAddress==use_set_flash_start_app_add)
     {
      if(FBL.MemorySize>(200*1024))
      {
        Nrc_Code=0x31;
      }
      else if(RunEraseFlashFlow!=1)
      {
        Nrc_Code=0x70;
      }
      else
      {
       FBL.DownloadFlashDriverFlag =0;
       FBL.RequestDownloadFlg =1;
       FBL.FlashPackageIndex =0;
       FBL.FlashBlockCounter =0;

       resdata[1] =0x20;

       resdata[2] =(curBlockSize>>8)&0xff;
       resdata[3] =(curBlockSize&0xff)+2;
       reslen=4;

       CRC32CheckSum=0xffffffff;


       NoLast4ByteCRC32Checksum=0xffffffff;
       RxNoLast4ByteCRC32Checksum=0;

       CurrBlockSn=1;
       RxRealDLC=0;

      }
     }
     else
     {
       Nrc_Code=0x31;
     }
    }

    if(Nrc_Code!=0x00)
    {
     FBL.RequestDownloadFlg =0;
     FBL.DownloadFlashDriverFlag =0;
     FBL.EraseFlashNGFlag =0;
     FBL.WritedataNGFlag =0;
     FBL.ReceiveHeadInfoFlag =0;
     FBL.MemoryAddress =0;
     FBL.MemorySize =0;
     FBL.ReveiceBytes =0;
     FBL.FlashPackageIndex =0;
     FBL.FlashBlockCounter =0;
     FBL.SoftwareVersion[0] =0;
     FBL.SoftwareVersion[1] =0;
     FBL.SoftwareVersion[2] =0;


    }
     FBL.TransferExitFlag=0;


     if(Nrc_Code==0)
     {



      u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

      u_Msg_Cont_Info.DataContext.resDataLenField=reslen;
      u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
      u_Msg_Cont_Info.DataContext.resDataPtr[1]=resdata[1];
      u_Msg_Cont_Info.DataContext.resDataPtr[2]=resdata[2];
      u_Msg_Cont_Info.DataContext.resDataPtr[3]=resdata[3];
      u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
      u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
     }
     else
     {


      u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

      u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
      u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
      u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
      u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
      u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
      u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
      u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 3093 "../LinUds/LinSUds.c"
    }
}
# 3103 "../LinUds/LinSUds.c"
unsigned char BlockSequenceCounter,LastBlcokSequenceCounter;
unsigned short ReceiveCounter=0,awdUpdata=0,NumberCnt=0;
unsigned long CurrFlashwriteAddr;
unsigned long CurrFlashwritecnt;
unsigned char writestate;

unsigned char RxAppDataFlag=0;
unsigned int DLC_before=0;
unsigned int DLC_before_back=0;

void Uds_TransData(unsigned char nad, unsigned short dataLen,unsigned char* data)
{
      unsigned char sid;
   unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char resdata[4];
     unsigned char reslen=0;

   unsigned short i;
   unsigned short DLC1;
   unsigned long long temp=0x00000000;
   unsigned long long temp1=0x00000000;
   unsigned char ign_vol_low1_high2_value=0;

      sid=data[0];

    currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);





  ign_vol_low1_high2_value=ign_vol();
  DLC1=dataLen-2;

  BlockSequenceCounter = data[1];
  LastBlcokSequenceCounter = FBL.BlcokSequenceCounter;
  LastBlcokSequenceCounter++;


                if(LastBlcokSequenceCounter>=0x100)
                {
                        LastBlcokSequenceCounter=0;
                }

  if(currSession!=0X02)
  {
   Nrc_Code= 0x7F;
  }
  else if(DLC1<1)
  {
   Nrc_Code=0x13;
  }
  else if(u_Msg_Cont_Info.IsProtected!=0)
  {
   Nrc_Code=0x33;
  }

  else if(DLC1>FlashBlockSize)
  {
   Nrc_Code=0x13;
  }
  else if((FBL.WriteFlashBlockFlag==1)||(FBL.FlashBlockCounter>FlashBlockSize))
  {
   Nrc_Code=0x70;
  }
  else if((FBL.EraseFlashNGFlag==1)||(FBL.WritedataNGFlag==1))
  {
   Nrc_Code=(0x72);
  }
  else if(FBL.RequestDownloadFlg==0)
  {
   Nrc_Code=(0x24);
  }
  else if(((LastBlcokSequenceCounter!=BlockSequenceCounter)&&(BlockSequenceCounter!=(LastBlcokSequenceCounter-1)))||((BlockSequenceCounter==0)&&(LastBlcokSequenceCounter!=0x00)))
  {
   Nrc_Code=(0x73);
  }
# 3191 "../LinUds/LinSUds.c"
  else
  {
     FBL.ReceiveDataFlishFlag =1;
     FBL.BlcokSequenceCounter =BlockSequenceCounter;
    if(FBL.DownloadFlashDriverFlag==0)
    {
     WritePrintIDFlag=0;
     RxAppDataFlag=1;


                                        if(BlockSequenceCounter==0)
                                        {
                                          CurrBlockSn=0;
                                        }

     if(((BlockSequenceCounter-CurrBlockSn)>=1)||((BlockSequenceCounter==0)&&(CurrBlockSn==0)))
     {
                                                if(BlockSequenceCounter!=0)
                                                {
                                                  CurrBlockSn++;
                                                }
      for(ReceiveCounter=0;ReceiveCounter<DLC_before;ReceiveCounter++)
      {
       CAN_IapDataBuffer[FBL.FlashBlockCounter]=CAN_IapDataBuffer_temp[ReceiveCounter];
       FBL.FlashBlockCounter++;
       FBL.ReveiceBytes++;
       RxRealDLC++;
      }
      for(ReceiveCounter=0;ReceiveCounter<DLC1;ReceiveCounter++)
      {
       CAN_IapDataBuffer_temp[ReceiveCounter]=data[2+ReceiveCounter];
      }
      DLC_before_back=DLC_before;
      DLC_before=DLC1;
      if((RxRealDLC+DLC1)>=FBL.MemorySize)
      {
       for(ReceiveCounter=0;ReceiveCounter<DLC1;ReceiveCounter++)
       {
        CAN_IapDataBuffer[FBL.FlashBlockCounter]=CAN_IapDataBuffer_temp[ReceiveCounter];
        FBL.FlashBlockCounter++;
        FBL.ReveiceBytes++;
       }



         RxNoLast4ByteCRC32Checksum=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-1])));
         RxNoLast4ByteCRC32Checksum|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-2])<<8));
         RxNoLast4ByteCRC32Checksum|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-3])<<16));
         RxNoLast4ByteCRC32Checksum|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-4])<<24));


         XGFBLFISHEDFLG=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-5])));
         XGFBLFISHEDFLG|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-6])<<8));
         XGFBLFISHEDFLG|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-7])<<16));
         XGFBLFISHEDFLG|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-8])<<24));

         CRC32CheckSumRx=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-9])));
         CRC32CheckSumRx|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-10])<<8));
         CRC32CheckSumRx|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-11])<<16));
         CRC32CheckSumRx|=(((unsigned long int)(CAN_IapDataBuffer[FBL.FlashBlockCounter-12])<<24));


      }

     }
     else
     {
      for(ReceiveCounter=0;ReceiveCounter<DLC1;ReceiveCounter++)
      {
       CAN_IapDataBuffer_temp[ReceiveCounter]=data[2+ReceiveCounter];
      }
      DLC_before_back=DLC_before;
      DLC_before=DLC1;

      reslen=2;
      FBL.TransferExitFlag=0;


      goto finish;
     }
# 3289 "../LinUds/LinSUds.c"
     if(FBL.FlashBlockCounter>=FlashBlockSize)
     {



       CRC32CheckSum=crc32Cal(CRC32CheckSum, CAN_IapDataBuffer,FlashBlockSize);


       if((FBL.MemorySize-RxRealDLC)>=4)
       {
        NoLast4ByteCRC32Checksum=crc32Cal(NoLast4ByteCRC32Checksum, CAN_IapDataBuffer,FlashBlockSize);
       }
       else
       {
        NoLast4ByteCRC32Checksum=crc32Cal(NoLast4ByteCRC32Checksum, CAN_IapDataBuffer,FlashBlockSize-(4-(FBL.MemorySize-RxRealDLC)));
       }
# 3315 "../LinUds/LinSUds.c"
      FBL.WriteFlashBlockFlag=1;
      NumberCnt=FlashBlockSize;

      CurrFlashwriteAddr = (unsigned long)use_set_flash_start_app_add
                + (unsigned long)FBL.FlashPackageIndex*FlashBlockSize;
          for(i=0;i<NumberCnt;)
          {
            temp=0x00000000;
            temp1=CAN_IapDataBuffer[i+0];
            temp+=temp1;

            temp1=CAN_IapDataBuffer[i+1];
            temp1<<=8;
            temp+=temp1;

            temp1=CAN_IapDataBuffer[i+2];
            temp1<<=16;
            temp+=temp1;

            temp1=CAN_IapDataBuffer[i+3];
            temp1<<=24;
            temp+=temp1;


            temp1=CAN_IapDataBuffer[i+4];
            temp1<<=32;
            temp+=temp1;

            temp1=CAN_IapDataBuffer[i+5];
            temp1<<=40;
            temp+=temp1;

            temp1=CAN_IapDataBuffer[i+6];
            temp1<<=48;
            temp+=temp1;

            temp1=CAN_IapDataBuffer[i+7];
            temp1<<=56;
            temp+=temp1;

            writestate = FLASH_Program1LongWord((CurrFlashwriteAddr+i),temp);

            if(writestate == 0)
            {
              FBL.WritedataNGFlag=0;
              i=i+8;
            }
            else
            {

              FBL.WritedataNGFlag =1;
              FBL.FlashPackageIndex =0;
              FBL.ReveiceBytes =0;
              FBL.FlashBlockCounter =0;
              FBL.ReceiveHeadInfoFlag =0;
              FBL.RequestDownloadFlg =0;
              FBL.WriteFlashBlockFlag =0;
              Nrc_Code=(0x72);


               goto finish;
            }
          }

      FBL.FlashBlockCounter = FBL.FlashBlockCounter-FlashBlockSize;
      for(ReceiveCounter=0;ReceiveCounter<FBL.FlashBlockCounter;ReceiveCounter++)
      {
       CAN_IapDataBuffer[ReceiveCounter]=CAN_IapDataBuffer[FlashBlockSize+ReceiveCounter];
      }
      FBL.FlashPackageIndex++;

      if( FBL.FlashPackageIndex>((FBL.MemorySize/FlashBlockSize)+1) )
      {
       FBL.EraseFlashNGFlag=1;
       FBL.FlashPackageIndex=0;
       FBL.ReveiceBytes=0;
       FBL.ReceiveHeadInfoFlag=0;
       FBL.RequestDownloadFlg=0;
       FBL.WriteFlashBlockFlag=0;
       Nrc_Code=(0x72);


       goto finish;
      }
      FBL.EraseFlashNGFlag=0;
     }


     if(FBL.ReveiceBytes>=FBL.MemorySize)
     {

        FBL.ReceiveAllDataFlag=1;


         CRC32CheckSum=crc32Cal(CRC32CheckSum, CAN_IapDataBuffer,FBL.FlashBlockCounter);


         if((FBL.MemorySize-RxRealDLC)>=4)
         {
          NoLast4ByteCRC32Checksum=crc32Cal(NoLast4ByteCRC32Checksum, CAN_IapDataBuffer,FBL.FlashBlockCounter-4);
          NoLast4ByteCRC32Checksum= NoLast4ByteCRC32Checksum^0xFFFFFFFF;
         }
         else
         {

          NoLast4ByteCRC32Checksum= NoLast4ByteCRC32Checksum^0xFFFFFFFF;
         }




      NumberCnt = FBL.FlashBlockCounter;
      if(NumberCnt!=0)
      {

        CurrFlashwriteAddr =(unsigned long)use_set_flash_start_app_add
                 + (unsigned long)(FBL.FlashPackageIndex)*FlashBlockSize;
        for(i=0;i<NumberCnt;)
        {
          temp=0x00000000;
          temp1=CAN_IapDataBuffer[i+0];
          temp+=temp1;

          temp1=CAN_IapDataBuffer[i+1];
          temp1<<=8;
          temp+=temp1;

          temp1=CAN_IapDataBuffer[i+2];
          temp1<<=16;
          temp+=temp1;

          temp1=CAN_IapDataBuffer[i+3];
          temp1<<=24;
          temp+=temp1;


          temp1=CAN_IapDataBuffer[i+4];
          temp1<<=32;
          temp+=temp1;

          temp1=CAN_IapDataBuffer[i+5];
          temp1<<=40;
          temp+=temp1;

          temp1=CAN_IapDataBuffer[i+6];
          temp1<<=48;
          temp+=temp1;

          temp1=CAN_IapDataBuffer[i+7];
          temp1<<=56;
          temp+=temp1;

          writestate = FLASH_Program1LongWord((CurrFlashwriteAddr+i),temp);
          if(writestate==0)
          {
          }
          else
          {

            FBL.FlashPackageIndex=0;
            FBL.ReveiceBytes=0;
            FBL.FlashBlockCounter=0;
            FBL.ReceiveHeadInfoFlag=0;
            FBL.RequestDownloadFlg=0;
            FBL.WriteFlashBlockFlag=0;
            Nrc_Code=(0x72);


                        goto finish;
          }
          i=i+8;
        }
      }

      FBL.FlashBlockCounter=0;
      FBL.ReceiveHeadInfoFlag=0;
      FBL.WriteFlashBlockFlag=0;
     }
     FBL.WriteFlashBlockFlag=0;
    }
    else
    {
                                        if(BlockSequenceCounter==0)
                                        {
                                          CurrBlockSn=0;
                                        }

     if(((BlockSequenceCounter-CurrBlockSn)>=1)||((BlockSequenceCounter==0)&&(CurrBlockSn==0)))
     {
                                                if(BlockSequenceCounter!=0)
                                                {
                                                  CurrBlockSn++;
                                                }
      for(ReceiveCounter=0;ReceiveCounter<DLC_before;ReceiveCounter++)
      {
       CAN_IapDataBuffer[FBL.FlashBlockCounter]=CAN_IapDataBuffer_temp[ReceiveCounter];
       FBL.FlashBlockCounter++;
       FBL.ReveiceBytes++;
       RxRealDLC++;
      }
      CRC32CheckSum=crc32Cal(CRC32CheckSum, CAN_IapDataBuffer,DLC_before);
      FBL.FlashBlockCounter=FBL.FlashBlockCounter-DLC_before;

      for(ReceiveCounter=0;ReceiveCounter<DLC1;ReceiveCounter++)
      {
       CAN_IapDataBuffer_temp[ReceiveCounter]=data[2+ReceiveCounter];
      }
      DLC_before_back=DLC_before;
      DLC_before=DLC1;
      if((RxRealDLC+DLC1)>=FBL.MemorySize)
      {
       for(ReceiveCounter=0;ReceiveCounter<DLC1;ReceiveCounter++)
       {
        CAN_IapDataBuffer[FBL.FlashBlockCounter]=CAN_IapDataBuffer_temp[ReceiveCounter];
        FBL.FlashBlockCounter++;
        FBL.ReveiceBytes++;
        FBL.ReceiveDataFlishFlag=1;
        FBL.ReceiveAllDataFlag=1;
       }
       CRC32CheckSum=crc32Cal(CRC32CheckSum, CAN_IapDataBuffer,DLC1);
      }

     }
     else
     {
      for(ReceiveCounter=0;ReceiveCounter<DLC1;ReceiveCounter++)
      {
       CAN_IapDataBuffer_temp[ReceiveCounter]=data[2+ReceiveCounter];

      }
      DLC_before_back=DLC_before;
      DLC_before=DLC1;

      reslen=2;
      FBL.TransferExitFlag=0;



      goto finish;
     }

   }
   reslen=2;
  }
  FBL.TransferExitFlag=0;






 finish:

 if(Nrc_Code==0)
 {




  u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

  u_Msg_Cont_Info.DataContext.resDataLenField=reslen;
  u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
  u_Msg_Cont_Info.DataContext.resDataPtr[1]=BlockSequenceCounter;
  u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;

 }
 else if(Nrc_Code==0x78)
  {


  u_Msg_Cont_Info.ResType=uUsdtResponseNegativeResPending;
  u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
  u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
  u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
  u_Msg_Cont_Info.DataContext.resDataPtr[2]=0x78;
  u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;

 }
 else
 {


  u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

  u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
  u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
  u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
  u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
  u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
  u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;

 }

}
# 3625 "../LinUds/LinSUds.c"
void Uds_ReqTransExit(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
    unsigned char Nrc_Code=0;
     unsigned char currSession;
     unsigned char c1,c2,c3,c4;

      sid=data[0];

     currSession=(u_Msg_Cont_Info.CurSessionState&0x7F);


    if(currSession!=0X02)
   {
     Nrc_Code= 0x7F;
   }
   else if(dataLen!=1)
   {
    Nrc_Code=0x13;
   }
   else if(u_Msg_Cont_Info.IsProtected!=0)
   {
     Nrc_Code=0x33;
   }
   else if(FBL.ReceiveDataFlishFlag==0)
   {
    Nrc_Code=0x24;
   }
   else if(FBL.ReceiveAllDataFlag==0)
   {
    Nrc_Code=0x24;
   }
   else
   {
    FBL.ReceiveAllDataFlag=0;
    {
# 3669 "../LinUds/LinSUds.c"
     FBL.TransferExitFlag =1;
     FBL.ReceiveDataFlishFlag =0;
     FBL.RequestDownloadFlg =0;
     FBL.DownloadFlashDriverFlag =0;
     FBL.BlcokSequenceCounter =0;
     FBL.ReveiceBytes =0;
     FBL.FlashPackageIndex =0;
     FBL.MemorySize =0;
     FBL.MemoryAddress =0;
    }

     u_Msg_Cont_Info.DataContext.resDataLenField=0x01;;




     CRC32CheckSum=CRC32CheckSum^0xFFFFFFFF;

     c1=(unsigned char)(CRC32CheckSum>>24);
     c2=(unsigned char)(CRC32CheckSum>>16);
     c3=(unsigned char)(CRC32CheckSum>>8);
     c4=(unsigned char)(CRC32CheckSum);

   }


    if(Nrc_Code==0)
   {



   u_Msg_Cont_Info.ResType=uUsdtResponsePositive;


   u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
   u_Msg_Cont_Info.DataContext.resDataPtr[1]=c1;
   u_Msg_Cont_Info.DataContext.resDataPtr[2]=c2;
   u_Msg_Cont_Info.DataContext.resDataPtr[3]=c3;
   u_Msg_Cont_Info.DataContext.resDataPtr[4]=c4;
   u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
   else
   {


   u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

   u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
   u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
   u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
   u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
   u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
   u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
   u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 3736 "../LinUds/LinSUds.c"
    }
}


void Uds_NotSuppSID(unsigned char nad, unsigned char dataLen,unsigned char* data)
{
      unsigned char sid;
     unsigned char Nrc_Code;

      sid=data[0];

     Nrc_Code=0x11;

    if(Nrc_Code==0)
   {




    u_Msg_Cont_Info.ResType=uUsdtResponsePositive;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x06;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=sid+0x40;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
   }
   else
   {


    u_Msg_Cont_Info.ResType=uUsdtResponseNegative;

    u_Msg_Cont_Info.DataContext.resDataLenField=0x03;
    u_Msg_Cont_Info.DataContext.resDataPtr[0]=0x7f;
    u_Msg_Cont_Info.DataContext.resDataPtr[1]=sid;
    u_Msg_Cont_Info.DataContext.resDataPtr[2]=Nrc_Code;
    u_Msg_Cont_Info.DataContext.resDataPtr[3]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[4]=0xff;
    u_Msg_Cont_Info.DataContext.resDataPtr[5]=0xff;
# 3792 "../LinUds/LinSUds.c"
  }

}







void Uds_PowerOnInit(void)
{
    u_Msg_Cont_Info.ResType =uUsdtResponseNone;
    u_Msg_Cont_Info.CurSessionState =UdsDiagSupportDefaultSessionState;
    u_Msg_Cont_Info.IsProtected =0x01;
    u_Msg_Cont_Info.IsSupPosResEnable =0x00;
    u_Msg_Cont_Info.DataContext.reqDataPtr =u_UdsBuf;
    u_Msg_Cont_Info.DataContext.resDataPtr =u_UdsBuf;

   DiagNad=Uds_GetEeproNad();

   if(DiagNad==0x00||DiagNad==0xff)
   {
     DiagNad=INIT_LINS_NAD_ADDR;
   }


   u_UDS_SecurityAccessDelay.AttemptsDelaySwitch =0;
    u_UDS_SecurityAccessDelay.RequestDelaySwitch =1;
    u_UDS_SecurityAccessDelay.AttemptsDelayTime =0;
    u_UDS_SecurityAccessDelay.RequestDelayTime =0;
    u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime =0;

  Can_FBLInit();

}

 void Uds_Task(void)
 {
  if(u_UdsP2Timer!=0)
  {
   u_UdsP2Timer--;
   if(u_UdsP2Timer==0)
   {
     Uds_RxPrcoessFinishedStartResp();
   }
  }

    if(u_UdsS3Timer!=0)
    {
   u_UdsS3Timer--;
   if(u_UdsS3Timer==0)
   {
     (u_UdsS3Timer = 0);
     Uds_SetState(1);


     SecurityAccessSuccess=0;
     Can_FBLInit();
   }
    }

  Uds_TimerTask();
  DiagApp_ResetDelay_Process();
  Creat_SA_Count();


 }


 void Uds_TimerTask(void)
{
    if(u_UDS_SecurityAccessDelay.RequestDelaySwitch==1)
    {
      u_UDS_SecurityAccessDelay.RequestDelayTime++;


   if(Buf_SecurityAttCount[0]>0)
   {
        if(u_UDS_SecurityAccessDelay.RequestDelayTime>=1)
            {
                u_UDS_SecurityAccessDelay.RequestDelayTime=0;
                u_UDS_SecurityAccessDelay.RequestDelaySwitch=0;
                SEEDREQFLAG=0;
         Buf_SecurityAttCount[0]=0;
            }
   }
   else
   {
            if(u_UDS_SecurityAccessDelay.RequestDelayTime>=1)
            {
                u_UDS_SecurityAccessDelay.RequestDelayTime=0;
                u_UDS_SecurityAccessDelay.RequestDelaySwitch=0;
                SEEDREQFLAG=0;
         Buf_SecurityAttCount[0]=0;

            }
   }

    }
    if(u_UDS_SecurityAccessDelay.AttemptsDelaySwitch==1)
    {
        u_UDS_SecurityAccessDelay.AttemptsDelayTime++;
        if(u_UDS_SecurityAccessDelay.AttemptsDelayTime>=1000)
        {
            u_UDS_SecurityAccessDelay.RequestDelaySwitch=0;
            u_UDS_SecurityAccessDelay.AttemptsDelayTime=0;
            u_UDS_SecurityAccessDelay.AttemptsDelaySwitch=0;
            if(u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime>0)u_UDS_SecurityAccessDelay.UnsuccessfulAttemptsTime=0;
       SEEDREQFLAG=0;

       Buf_SecurityAttCount[0]=0;

        }
    }
}



void Uds_SetState(unsigned char autoTransToDefSess)
{
 if((autoTransToDefSess>0)&&(autoTransToDefSess<=3))
 {
    u_Msg_Cont_Info.CurSessionState =autoTransToDefSess;
 }

}


unsigned char Uds_GetEeproNad(void)
{
   unsigned char pNad=0;
   pNad=0;
   return pNad;
}
# 3937 "../LinUds/LinSUds.c"
unsigned char* Uds_PhysFuncGetBuffer(unsigned char rawNad, unsigned short dataLength)
{
    unsigned char* returnValue=(void *)0;
    if(dataLength<=1024+2)
    {
        if(rawNad==0x7E)
        {
            u_Msg_Cont_Info.AddrType=0x02;
        }
        else
        {
            u_Msg_Cont_Info.AddrType=0x01;
        }
  u_Msg_Cont_Info.Nad=rawNad;

        u_Msg_Cont_Info.DataContext.reqDataLenField=dataLength;
        returnValue= u_Msg_Cont_Info.DataContext.reqDataPtr;
    }
    return returnValue;
}

void Uds_TransmitResPending(void)
{
   ISO17987_Transmit(u_Msg_Cont_Info.DataContext.resDataPtr,u_Msg_Cont_Info.DataContext.resDataLenField);

   (u_UdsP2Timer= 200);
}
void Uds_RxPrcoessFinishedStartResp(void)
{

       if(u_Msg_Cont_Info.AddrType!=0x02)
       {
          if(u_Msg_Cont_Info.ResType==uUsdtResponseNegativeResPending)
         {
             Uds_TransmitResPending();
   }
   else if((u_Msg_Cont_Info.ResType==uUsdtResponsePositive)||(u_Msg_Cont_Info.ResType==uUsdtResponseNegative))
   {
     u_Msg_Cont_Info.ResType=uUsdtResponseNone;
     ISO17987_Transmit(u_Msg_Cont_Info.DataContext.resDataPtr,u_Msg_Cont_Info.DataContext.resDataLenField);
   }
 }

}
# 3992 "../LinUds/LinSUds.c"
void rx_lin_mult_patch(void)
{
      ISO17987_RxResetBus();
   (u_UdsP2Timer= 5);
   (u_UdsS3Timer = 500);
}
void Uds_PhysReqInd(unsigned char nad,unsigned short dataLen)
{

    unsigned char SID;
    SID= u_UdsBuf[0];

    ISO17987_RxResetBus();
   (u_UdsP2Timer= 5);
   (u_UdsS3Timer = 500);

    switch(SID)
    {

         case 0xB0:
   Uds_AssignNad(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0xB1:
   Uds_AssignFrameIdentifier(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0xB2:
   Uds_ReadByIdentifier(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0xB3:
   Uds_ConditionalChangeNAD(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0xB4:
   Uds_DataDump(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0xB7:
   Uds_AssignFrameIdentifierRange(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x22:
   Uds_ReadDataByIdentifier(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x10:
   Uds_SessionControl(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0x11:
   Uds_ResetEcu(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x14:
   Uds_ClearDtc(nad,dataLen,&u_UdsBuf[0]);
   break;
         case 0x19:
   Uds_ReadDtc(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x2E:
   Uds_WriteDataByIdentifier(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x27:
   Uds_SecurityAccess(nad,dataLen,&u_UdsBuf[0]);
   break;


         case 0x2F:
   Uds_IOCtrlByIdentifier(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x3E:
   Uds_TestPresent(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x85:
   Uds_DtcCtrl(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x31:
   Uds_RoutineControl(nad,dataLen,&u_UdsBuf[0]);
   break;


         case 0x34:
   Uds_ReqDownLoad(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x36:
   Uds_TransData(nad,dataLen,&u_UdsBuf[0]);
   break;

         case 0x37:
   Uds_ReqTransExit(nad,dataLen,&u_UdsBuf[0]);
   break;


         default:
         Uds_NotSuppSID(nad,dataLen,&u_UdsBuf[0]);
   break;


    }



    lintxdeal_only_for_chipon();

}



unsigned short API_S3_Server_Timer(void)
{
  return u_UdsS3Timer;
}


unsigned char API_Get_Session_Sta(void)
{
  return u_Msg_Cont_Info.CurSessionState;
}

void Can_FBLInit(void)
{
 EarsyFlashFlag=0;
 FBL.DownloadFlashDriverFlag=0;
 FBL.RequestDownloadFlg=0;
 FBL.ReceiveDataFlishFlag=0;
 FBL.TransferExitFlag=0;
 FBL.ReceiveDataFlishFlag=0;
 FBL.WritedataNGFlag=0;
 FBL.EraseFlashNGFlag=0;
 FBL.ReceiveHeadInfoFlag=0;
 FBL.BlcokSequenceCounter=0;
 FBL.FlashBlockCounter=0;
 FBL.ReveiceBytes=0;
 FBL.MemoryAddress=0;
 FBL.MemorySize=0;
 FBL.FlashPackageIndex=0;
 FBL.ReceiveAllDataFlag=0;
}

void LIN_TASK(void)
{

 ISO17987_Task();
 Uds_Task();
 lin_res_timeout_deal();

 Run_S31_EraseFlash_Task_chipon();
}
# 4165 "../LinUds/LinSUds.c"
unsigned char lintxmutFrameNum=0;
void lintxdeal_only_for_chipon(void)
{
  unsigned char i;

  unsigned short int didtemp=0;
  didtemp=u_Msg_Cont_Info.DataContext.resDataPtr[1]<<8|
    u_Msg_Cont_Info.DataContext.resDataPtr[2];

 if(u_Msg_Cont_Info.DataContext.resDataPtr[0]==0x62)
 {

          if(didtemp==0xF8C0)







       {
        lintxbuf[0]=INIT_LINS_NAD_ADDR;
        lintxbuf[1]=0X10;
        lintxbuf[2]=0X0C;
        lintxbuf[3]=u_Msg_Cont_Info.DataContext.resDataPtr[0];
        lintxbuf[4]=u_Msg_Cont_Info.DataContext.resDataPtr[1];
        lintxbuf[5]=u_Msg_Cont_Info.DataContext.resDataPtr[2];
        lintxbuf[6]=u_Msg_Cont_Info.DataContext.resDataPtr[3];
        lintxbuf[7]=u_Msg_Cont_Info.DataContext.resDataPtr[4];

        lintxbuf[8]=INIT_LINS_NAD_ADDR;
        lintxbuf[9]=0X21;
        lintxbuf[10]=u_Msg_Cont_Info.DataContext.resDataPtr[5];
        lintxbuf[11]=u_Msg_Cont_Info.DataContext.resDataPtr[6];
        lintxbuf[12]=u_Msg_Cont_Info.DataContext.resDataPtr[7];
        lintxbuf[13]=u_Msg_Cont_Info.DataContext.resDataPtr[8];
        lintxbuf[14]=u_Msg_Cont_Info.DataContext.resDataPtr[9];
        lintxbuf[15]=u_Msg_Cont_Info.DataContext.resDataPtr[10];

        lintxbuf[16]=INIT_LINS_NAD_ADDR;
        lintxbuf[17]=0X22;
        lintxbuf[18]=u_Msg_Cont_Info.DataContext.resDataPtr[11];
        lintxbuf[19]=0XFF;
        lintxbuf[20]=0XFF;
        lintxbuf[21]=0XFF;
        lintxbuf[22]=0XFF;
        lintxbuf[23]=0XFF;

        lintxmutFrameNum=3;
       }

             if(didtemp==0xF8C4)







       {
             lintxbuf[0]=INIT_LINS_NAD_ADDR;
             lintxbuf[1]=0X10;
             lintxbuf[2]=0X0C;
             lintxbuf[3]=u_Msg_Cont_Info.DataContext.resDataPtr[0];
             lintxbuf[4]=u_Msg_Cont_Info.DataContext.resDataPtr[1];
             lintxbuf[5]=u_Msg_Cont_Info.DataContext.resDataPtr[2];
             lintxbuf[6]=u_Msg_Cont_Info.DataContext.resDataPtr[3];
             lintxbuf[7]=u_Msg_Cont_Info.DataContext.resDataPtr[4];

             lintxbuf[8]=INIT_LINS_NAD_ADDR;
             lintxbuf[9]=0X21;
             lintxbuf[10]=u_Msg_Cont_Info.DataContext.resDataPtr[5];
             lintxbuf[11]=u_Msg_Cont_Info.DataContext.resDataPtr[6];
             lintxbuf[12]=u_Msg_Cont_Info.DataContext.resDataPtr[7];
             lintxbuf[13]=u_Msg_Cont_Info.DataContext.resDataPtr[8];
             lintxbuf[14]=u_Msg_Cont_Info.DataContext.resDataPtr[9];
             lintxbuf[15]=u_Msg_Cont_Info.DataContext.resDataPtr[10];

             lintxbuf[16]=INIT_LINS_NAD_ADDR;
             lintxbuf[17]=0X22;
             lintxbuf[18]=u_Msg_Cont_Info.DataContext.resDataPtr[11];
             lintxbuf[19]=0XFF;
             lintxbuf[20]=0XFF;
             lintxbuf[21]=0XFF;
             lintxbuf[22]=0XFF;
             lintxbuf[23]=0XFF;

             lintxmutFrameNum=3;
       }

     if(didtemp==0xF8C3)







            {
             lintxbuf[0]=INIT_LINS_NAD_ADDR;
             lintxbuf[1]=0X10;
             lintxbuf[2]=0X08;
             lintxbuf[3]=u_Msg_Cont_Info.DataContext.resDataPtr[0];
             lintxbuf[4]=u_Msg_Cont_Info.DataContext.resDataPtr[1];
             lintxbuf[5]=u_Msg_Cont_Info.DataContext.resDataPtr[2];
             lintxbuf[6]=u_Msg_Cont_Info.DataContext.resDataPtr[3];
             lintxbuf[7]=u_Msg_Cont_Info.DataContext.resDataPtr[4];

             lintxbuf[8]=INIT_LINS_NAD_ADDR;
             lintxbuf[9]=0X21;
             lintxbuf[10]=u_Msg_Cont_Info.DataContext.resDataPtr[5];
             lintxbuf[11]=u_Msg_Cont_Info.DataContext.resDataPtr[6];
             lintxbuf[12]=u_Msg_Cont_Info.DataContext.resDataPtr[7];
             lintxbuf[13]=0xff;
             lintxbuf[14]=0xff;
             lintxbuf[15]=0xff;

             lintxmutFrameNum=2;

            }


     if(didtemp==0xF8C5)







      {
       lintxbuf[0]=INIT_LINS_NAD_ADDR;
       lintxbuf[1]=0X10;
       lintxbuf[2]=0X09;
       lintxbuf[3]=u_Msg_Cont_Info.DataContext.resDataPtr[0];
       lintxbuf[4]=u_Msg_Cont_Info.DataContext.resDataPtr[1];
       lintxbuf[5]=u_Msg_Cont_Info.DataContext.resDataPtr[2];
       lintxbuf[6]=u_Msg_Cont_Info.DataContext.resDataPtr[3];
       lintxbuf[7]=u_Msg_Cont_Info.DataContext.resDataPtr[4];

       lintxbuf[8]=INIT_LINS_NAD_ADDR;
       lintxbuf[9]=0X21;
       lintxbuf[10]=u_Msg_Cont_Info.DataContext.resDataPtr[5];
       lintxbuf[11]=u_Msg_Cont_Info.DataContext.resDataPtr[6];
       lintxbuf[12]=u_Msg_Cont_Info.DataContext.resDataPtr[7];
       lintxbuf[13]=u_Msg_Cont_Info.DataContext.resDataPtr[8];
       lintxbuf[14]=0xff;
       lintxbuf[15]=0xff;

       lintxmutFrameNum=2;

      }
 }
 else
 {
  lintxbuf[0]=INIT_LINS_NAD_ADDR;
  lintxbuf[1]=u_Msg_Cont_Info.DataContext.resDataLenField;
  lintxbuf[2]=u_Msg_Cont_Info.DataContext.resDataPtr[0];
  lintxbuf[3]=u_Msg_Cont_Info.DataContext.resDataPtr[1];
  lintxbuf[4]=u_Msg_Cont_Info.DataContext.resDataPtr[2];
  lintxbuf[5]=u_Msg_Cont_Info.DataContext.resDataPtr[3];
  lintxbuf[6]=u_Msg_Cont_Info.DataContext.resDataPtr[4];
  lintxbuf[7]=u_Msg_Cont_Info.DataContext.resDataPtr[5];

  if(lintxbuf[1]<6)
  {
   for(i=lintxbuf[1];i<8;i++)
   {
    lintxbuf[i+2]=0xff;
   }
  }

  lintxmutFrameNum=0;
 }





}



unsigned char lin_res_timeout_timer=0;
void lin_res_timeout_deal(void)
{
 if(lin_res_timeout_timer>0)
 {
  lin_res_timeout_timer--;
  if(lin_res_timeout_timer==0)
  {
   LIN_App_Diagnosis_Init();
  }
 }

}

void set_lin_res_timeout_timer(unsigned char va)
{
 lin_res_timeout_timer=va;
}
