# 1 "../LinUds/LinS17987_2.c"
# 1 "E:\\03_Projects\\16_HZTQ\\01_SG\\KF32A156MQV_Boot_FYL_N_Lib\\Release//"
# 1 "<command-line>"
# 1 "../LinUds/LinS17987_2.c"



# 1 "../LinUds/lin_drv.h" 1
# 39 "../LinUds/lin_drv.h"
enum LIN_COMM_STEP{
    LIN_COMM_STEP_IDLE = (unsigned char)0x00,
    LIN_COMM_STEP_SYNC,
    LIN_COMM_STEP_PID,
    LIN_COMM_STEP_DATA,
    LIN_COMM_STEP_CHKSUM,
    LIN_COMM_STEP_MAX
};



typedef struct
{
    unsigned char MessageID;
    unsigned char ProtectID;
   unsigned char DataLength;
    unsigned char Data[8];
    unsigned char CheckSum;
    unsigned char RespType;
}LIN_MSG_INFO;



extern LIN_MSG_INFO RxLinDiagMessageObject;
extern LIN_MSG_INFO TxLinDiagMessageObject;



typedef struct
{

    unsigned char RxStep;
    unsigned short RxIndex;
    unsigned short RxDataLen;
    unsigned char RxCalSum;
    LIN_MSG_INFO RxFrame;

    unsigned char TxFrmIndex;
    unsigned char TxFrmLength;
    unsigned char TxFrame[12];
}LIN_COMM_STRUCT;

extern LIN_COMM_STRUCT gLinComm;



typedef struct{
    unsigned char Index;
    unsigned char MessageID;

    unsigned char RespType;
}LIN_SCHEDULE_STRUCT;
# 101 "../LinUds/lin_drv.h"
void LinDrv_RxStep_Proc(unsigned char RxData);
unsigned char LinDrv_GetPID(unsigned char MessageID);
unsigned char LinDrv_GetParity(unsigned char MessageID);
unsigned char LinDrv_GetLength(unsigned char MessageID);
unsigned char LinDrv_GetChkSum(unsigned char MessageID,unsigned char *Data);
void LinDrv_UartSendMessage(LIN_MSG_INFO LinMessage);
unsigned char Lin_GetRespType(unsigned char MsgID);
void LinDrv_MessageReceive(LIN_MSG_INFO LinRxMsg);
void LinDrv_MessageReceiveErr(LIN_MSG_INFO LinRxMsg);
unsigned char Lin_GetIndexByID(unsigned char MsgID);
void LinDrv_IRQ_Handler(void);
void Slave_LinDrv_UartSendMessage(LIN_MSG_INFO LinMessage);



void USART_LIN_Configuration(void);
void USART_LIN_Configuration_dis(void);


void PORT_TJ1020_NLSP_SET(void);
void PORT_TJ1020_NLSP_RESET(void);



void Lin_TxRxCommInit(void);

void LIN_Schedule_TX(void);

extern unsigned char MissingACPFlag;
extern unsigned char LIN_PHY_ERROR_Flag;
extern unsigned char LIN_COM_ERROR_Flag;





void Slave_Rx_Timer_Deal_USART0(void);

extern unsigned char Ser31eraseBusy;
extern unsigned char Ser31erasestep;
# 5 "../LinUds/LinS17987_2.c" 2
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
# 6 "../LinUds/LinS17987_2.c" 2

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



 void ISO17987_IntMemCpy( void *pDest, void* pSrc, unsigned short nCnt);
 void ISO17987_InitPowerOn(void);
 void ISO17987_Init(void);
 void ISO17987_Rx3C(void );
 unsigned char ISO17987_Rx3DHeader(void);
 unsigned char ISO17987_Rx3DHeader_ForSpe(void);
 unsigned char ISO17987_Transmit( unsigned char *pdata, unsigned short count);
 void ISO17987_Task(void);
 void ISO17987_TxTask(void);
 void ISO17987_RxTask(void);
 void ISO17987_RxResetBus(void);
 void ISO17987_TxResetBus(void);
 unsigned char Uds_CopyToLIN(tCopyDataToLinInfoStructPtr infoStruct);
# 8 "../LinUds/LinS17987_2.c" 2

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
# 10 "../LinUds/LinS17987_2.c" 2
# 53 "../LinUds/LinS17987_2.c"
typedef enum {
    tRxState_IsIdle = 0,
    tRxState_IsReceived,
    tRxState_IsWaittingCF,
} tRxStateInfo;

typedef enum {
    tTxState_IsIdle = 0,
    tTxState_IsWaittingForTxSFFinished,
    tTxState_IsWaittingForTxFFFinished,
    tTxState_IsWaittingForTxCFFinished,
    tTxState_IsWaittingForTxLastCFFinished,
} tTxStateInfo;

typedef struct
{
    tRxTxTimer Timer;
    tTxStateInfo tTxRxState;
} tTxStateSturct;
typedef volatile tTxStateSturct* tLINTxState;
static tTxStateSturct tTxStateGlobal;
tTxInfoStruct tTxInfoStructGlobal;

typedef struct
{
    tRxTxTimer Timer;
    tRxStateInfo tTxRxState;
} tRxStateSturct;
typedef volatile tRxStateSturct* tLINRxState;
static tRxStateSturct tRxStateGlobal;
tRxInfoStruct tRxInfoStructGlobal;



static void ISO17987_TxInit( void);
static void ISO17987_RxInit(void);
static unsigned char ISO17987_PreLINTransmit(void);
static void ISO17987_TransmitOfCF(void);


LIN_MSG_INFO RxLinDiagMessageObject;


void API_Lin_MessageUpdate(unsigned char msgID,unsigned char len,unsigned char* pMsgData)
{
    unsigned char i;
    RxLinDiagMessageObject.MessageID= msgID;
    if((RxLinDiagMessageObject.MessageID!=0x3C)&&(RxLinDiagMessageObject.MessageID!=0x3D))
    {
        return ;
    }
  if(len<8)
  {
    return;
  }
    RxLinDiagMessageObject.DataLength= len;
    for(i=0;i<8;i++)
    {
        RxLinDiagMessageObject.Data[i]=pMsgData[i];
    }
     ISO17987_Rx3C();

}
# 124 "../LinUds/LinS17987_2.c"
void ISO17987_IntMemCpy( void *pDest, void* pSrc, unsigned short nCnt)
{
    while(nCnt)
    {
        nCnt--;
        (( unsigned char*)pDest)[nCnt] = (( unsigned char*)pSrc)[nCnt];
    }
}
# 143 "../LinUds/LinS17987_2.c"
void ISO17987_InitPowerOn(void)
{
    tRxStateGlobal.tTxRxState = tRxState_IsIdle;
    tTxStateGlobal.tTxRxState = tTxState_IsIdle;
    ISO17987_Init();
}
# 161 "../LinUds/LinS17987_2.c"
void ISO17987_Init(void)
{
    ISO17987_RxInit();
    ISO17987_TxInit();
}
# 179 "../LinUds/LinS17987_2.c"
static void ISO17987_TxInit( void)
{
    if(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0]==0x36)
  {
   tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0]=tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0];
  }

    tTxStateGlobal.Timer= 0;
    tTxStateGlobal.tTxRxState=tTxState_IsIdle;

}
# 201 "../LinUds/LinS17987_2.c"
static void ISO17987_RxInit( void)
{
   if(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0]==0x36)
  {
   tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0]=tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0];
  }

    tRxStateGlobal.Timer = 0;
    tRxStateGlobal.tTxRxState = tRxState_IsIdle;

    tRxInfoStructGlobal.SNum = 0;

}
# 227 "../LinUds/LinS17987_2.c"
unsigned short testcnt=0;
void ISO17987_Rx3C(void)
{

    unsigned char counter;
    unsigned char tCanRxActualDLC;

    tCanRxActualDLC = (unsigned char)RxLinDiagMessageObject.DataLength;

   if((RxLinDiagMessageObject.Data[0]!=DiagNad)&&(RxLinDiagMessageObject.Data[0]!=0x7F))
   {
     return;
   }
    switch (*(unsigned char*)(1 + RxLinDiagMessageObject.Data) & 0xF0)
    {
        case 0x10:
        case 0x00:
        {


            tRxStateGlobal.tTxRxState = tRxState_IsReceived;
            tRxInfoStructGlobal.DataIndex = 0;

            switch(*(unsigned char*)(1 + RxLinDiagMessageObject.Data) & 0xF0)
            {
                case 0x00:
   if((RxLinDiagMessageObject.Data[0]==0x7E)&&( tRxStateGlobal.tTxRxState!=tRxState_IsIdle)&&( tTxStateGlobal.tTxRxState!=tTxState_IsIdle))
   {
    return;

   }



                    tRxInfoStructGlobal.DataLength = *(unsigned char*)(1 + RxLinDiagMessageObject.Data);
                    if (tCanRxActualDLC >= (tRxInfoStructGlobal.DataLength + 2))
                    {
                        if ( (tRxInfoStructGlobal.DataLength <= (8 - 2))&& (tRxInfoStructGlobal.DataLength != 0) )
                        {

                            tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf = (unsigned char*)Uds_PhysFuncGetBuffer(RxLinDiagMessageObject.Data[0], tRxInfoStructGlobal.DataLength);

                            if( (tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf != (void*)0) )
                            {
     for (counter =0; counter<=(unsigned char)(tRxInfoStructGlobal.DataLength-1); counter++)
     {
     *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + counter) = *((unsigned char*)(2 + RxLinDiagMessageObject.Data) + counter);
     }
     Uds_PhysReqInd(RxLinDiagMessageObject.Data[0],tRxInfoStructGlobal.DataLength);
                            }
                            else
                            {
                                tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                                ISO17987_Init();
                            }
                        }
                        else
                        {
                            tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                            ISO17987_Init();
                        }
                    }
                    else
                    {
                        tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                        ISO17987_Init();
                    }
                    return ;
                case 0x10:
   if(RxLinDiagMessageObject.Data[0]==0x7E)
   {
   return;
   }

                    if (tCanRxActualDLC == 8)
                    {

                        tRxInfoStructGlobal.DataLength = (unsigned short)(((unsigned short)(*(unsigned char*)(1 + RxLinDiagMessageObject.Data) & 0x0F))<<8);
                        tRxInfoStructGlobal.DataLength |= (unsigned short)(*(unsigned char*)(2 + RxLinDiagMessageObject.Data));

                        if (tRxInfoStructGlobal.DataLength > ((unsigned short)(8 -2)))
                        {
                            tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf = Uds_PhysFuncGetBuffer(RxLinDiagMessageObject.Data[0], tRxInfoStructGlobal.DataLength);

                 if(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf != (void*)0)
                                    {
                                        *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + 0) = *(unsigned char*)(3 + RxLinDiagMessageObject.Data + 0);
                                        *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + 1) = *(unsigned char*)(3 + RxLinDiagMessageObject.Data + 1);
                                        *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + 2) = *(unsigned char*)(3 + RxLinDiagMessageObject.Data + 2);
                                        *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + 3) = *(unsigned char*)(3 + RxLinDiagMessageObject.Data + 3);
                                        *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + 4) = *(unsigned char*)(3 + RxLinDiagMessageObject.Data + 4);
                                        tRxInfoStructGlobal.DataIndex = (unsigned short)(8 -3);
                                        tRxInfoStructGlobal.SNum = 1;

                              tRxStateGlobal.Timer = 100;
                              tRxStateGlobal.tTxRxState = tRxState_IsWaittingCF;

                                    }

                        }
                        else
                        {
                            tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                            ISO17987_Init();
                        }
                    }
                    else
                    {
                            tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                            ISO17987_Init();
                    }

                return;

                default:
                    tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                    ISO17987_Init();
                    break;
            }
        }
        break;

        case 0x20:
        {
  if(RxLinDiagMessageObject.Data[0]==0x7E)
  {
  return;
  }

            if(tRxStateGlobal.tTxRxState == tRxState_IsWaittingCF )
            {
                if( (tRxInfoStructGlobal.DataIndex + ((unsigned short)(8 - 2)) ) >= tRxInfoStructGlobal.DataLength )
                {
         if(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0]==0x36)
         {
           tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0]=tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf[0];
         }
                    if (tCanRxActualDLC >= (tRxInfoStructGlobal.DataLength - tRxInfoStructGlobal.DataIndex + 2))
                    {
                        if( ((*(unsigned char*)(1 + RxLinDiagMessageObject.Data)) & 0x0F) != (unsigned char)(tRxInfoStructGlobal.SNum) )
                        {
                            tRxStateGlobal.tTxRxState = tRxState_IsIdle;
                            ISO17987_Init();
                        }
                        else
                        {
                            for (counter =0; counter<=(unsigned char)(tRxInfoStructGlobal.DataLength - (tRxInfoStructGlobal.DataIndex + 1)); counter++)
                            {
                                *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + counter) = *((unsigned char*)(2 + RxLinDiagMessageObject.Data) + counter);
                            }

                             Uds_PhysReqInd(RxLinDiagMessageObject.Data[0],tRxInfoStructGlobal.DataLength);
                        }
                    }
                }
                else
                {
                    if (tCanRxActualDLC == 8)
                    {
                        if( ((*(unsigned char*)(1 + RxLinDiagMessageObject.Data)) & 0x0F) != (unsigned char)(tRxInfoStructGlobal.SNum) )
                        {
                            ISO17987_RxInit();
                        }
                        else
                        {
                            *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + 0) = *(unsigned char*)(2 + RxLinDiagMessageObject.Data + 0);
                            *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + 1) = *(unsigned char*)(2 + RxLinDiagMessageObject.Data + 1);
                            *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + 2) = *(unsigned char*)(2 + RxLinDiagMessageObject.Data + 2);
                            *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + 3) = *(unsigned char*)(2 + RxLinDiagMessageObject.Data + 3);
                            *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + 4) = *(unsigned char*)(2 + RxLinDiagMessageObject.Data + 4);
                            *(tRxInfoStructGlobal.DataBufferPtr.PtrUdsLayerDataBuf + tRxInfoStructGlobal.DataIndex + 5) = *(unsigned char*)(2 + RxLinDiagMessageObject.Data + 5);

                            tRxInfoStructGlobal.DataIndex = tRxInfoStructGlobal.DataIndex + (unsigned short)(8 - (2));

                            tRxInfoStructGlobal.SNum = (tRxInfoStructGlobal.SNum + 1);
                            testcnt++;
               if((RxLinDiagMessageObject.Data[1]==0x2A)&&(RxLinDiagMessageObject.Data[2]==0X8E))
              {
                RxLinDiagMessageObject.Data[1]=RxLinDiagMessageObject.Data[1];
              }
                            tRxStateGlobal.Timer = 100;
                            tRxStateGlobal.tTxRxState = tRxState_IsWaittingCF;
                        }
                    }
                }

                return ;
            }
        }
        break;
        default:
            break;
    }
    return ;


}


unsigned char ISO17987_Rx3DHeader(void)
{
   unsigned char returnValue;
   returnValue = 0;
   if(tTxStateGlobal.tTxRxState !=tTxState_IsIdle)
   {
   returnValue=ISO17987_PreLINTransmit();
   }


   return returnValue;

}

unsigned char ISO17987_Rx3DHeader_ForSpe(void)
{
   unsigned char returnValue;
   returnValue = 0;

   {
   returnValue=ISO17987_PreLINTransmit();
   }


   return returnValue;

}
# 467 "../LinUds/LinS17987_2.c"
unsigned char ISO17987_Transmit( unsigned char *pdata, unsigned short count)
{
 if (count == 0)
 {
  return 0;
 }

 if(tTxStateGlobal.tTxRxState != tTxState_IsIdle)
 {
  return 0;
 }
 if((count) <= ((unsigned short)(8 -2)))
 {
  tTxStateGlobal.tTxRxState = tTxState_IsWaittingForTxSFFinished;
 }
 else
 {
  tTxStateGlobal.tTxRxState = tTxState_IsWaittingForTxFFFinished;
 }
 tTxStateGlobal.Timer = 100;

 tTxInfoStructGlobal.DataBufferPtr = pdata;
 tTxInfoStructGlobal.DataIndex = 0;
 tTxInfoStructGlobal.DataLength = count;


 return 1;
}
# 507 "../LinUds/LinS17987_2.c"
void ISO17987_Task(void)
{
 ISO17987_RxTask();
 ISO17987_TxTask();
}
# 525 "../LinUds/LinS17987_2.c"
static unsigned char ISO17987_PreLINTransmit(void)
{
 unsigned char rc,i;
 tCopyDataToLinInfoStruct tCopyDataToLinInfoStruct;

 tCopyDataToLinInfoStruct.pSource = &tTxInfoStructGlobal.DataBufferPtr[tTxInfoStructGlobal.DataIndex];

 for(i=0;i<8;i++)
 {
   TxLinDiagMessageObject.Data[i]=0xff;
 }


 switch(tTxStateGlobal.tTxRxState)
 {
  case tTxState_IsWaittingForTxSFFinished:
   TxLinDiagMessageObject.Data[0] = DiagNad;
   TxLinDiagMessageObject.Data[1] = (unsigned char)(tTxInfoStructGlobal.DataLength);

   tCopyDataToLinInfoStruct.pDestination = (unsigned char*)(&(TxLinDiagMessageObject.Data[2]));
   tCopyDataToLinInfoStruct.Length = tTxInfoStructGlobal.DataLength;
   tTxStateGlobal.tTxRxState=tTxState_IsIdle;

  break;

  case tTxState_IsWaittingForTxFFFinished:
   TxLinDiagMessageObject.Data[0] = DiagNad;
   TxLinDiagMessageObject.Data[1] = 0x10;
   TxLinDiagMessageObject.Data[1] |= (unsigned char)((tTxInfoStructGlobal.DataLength & 0x0F00)>>8);
   TxLinDiagMessageObject.Data[2] = (unsigned char)( tTxInfoStructGlobal.DataLength & 0x00FF);

   tCopyDataToLinInfoStruct.pDestination = (unsigned char*)(&(TxLinDiagMessageObject.Data[3]));
   tCopyDataToLinInfoStruct.Length = (unsigned short)(8 -3);

   tTxInfoStructGlobal.DataIndex = (unsigned short)(8 -3);
   tTxInfoStructGlobal.SNum = 1;
   tTxStateGlobal.Timer = 100;
                     tTxStateGlobal.tTxRxState=tTxState_IsWaittingForTxCFFinished;
  break;

  case tTxState_IsWaittingForTxCFFinished:
   TxLinDiagMessageObject.Data[0] = DiagNad;
   TxLinDiagMessageObject.Data[1] = (unsigned char)0x20;
   TxLinDiagMessageObject.Data[1] |= (unsigned char)tTxInfoStructGlobal.SNum;
   tCopyDataToLinInfoStruct.pDestination = (unsigned char*)(&(TxLinDiagMessageObject.Data[2 ]));
   tCopyDataToLinInfoStruct.Length = (unsigned short)(8 - 2);
   tTxInfoStructGlobal.DataIndex = tTxInfoStructGlobal.DataIndex + (unsigned short)(8 -2 );

   if(tTxInfoStructGlobal.DataIndex >= tTxInfoStructGlobal.DataLength)
   {
    tTxStateGlobal.tTxRxState = tTxState_IsIdle;
   }
   else
   {
       ISO17987_TransmitOfCF();
   }

  break;
  case tTxState_IsWaittingForTxLastCFFinished:
   TxLinDiagMessageObject.Data[0] = DiagNad;
   TxLinDiagMessageObject.Data[1] = (unsigned char)0x20;
   TxLinDiagMessageObject.Data[1] |= (unsigned char)tTxInfoStructGlobal.SNum;
   tCopyDataToLinInfoStruct.pDestination = (unsigned char*)(&(TxLinDiagMessageObject.Data[2 ]));
   tCopyDataToLinInfoStruct.Length = (unsigned short)(tTxInfoStructGlobal.DataLength-tTxInfoStructGlobal.DataIndex);
   tTxInfoStructGlobal.DataIndex = tTxInfoStructGlobal.DataIndex + (unsigned short)(8 -2 );
                     tTxStateGlobal.tTxRxState=tTxState_IsIdle;


              break;
  default:
  return 0;
 }

 rc = Uds_CopyToLIN(&tCopyDataToLinInfoStruct);
 return rc;
}
# 613 "../LinUds/LinS17987_2.c"
static void ISO17987_TransmitOfCF(void)
{
 tTxInfoStructGlobal.SNum = tTxInfoStructGlobal.SNum + 1;
 if((tTxInfoStructGlobal.DataIndex + ((unsigned short)(8 -2)) ) >= tTxInfoStructGlobal.DataLength)
 {
  tTxStateGlobal.tTxRxState = tTxState_IsWaittingForTxLastCFFinished;
 }
 else
 {
  tTxStateGlobal.tTxRxState = tTxState_IsWaittingForTxCFFinished;
 }
 tTxStateGlobal.Timer = 100;

}
# 637 "../LinUds/LinS17987_2.c"
void ISO17987_TxTask(void)
{
 tLINTxState pCanTxState;
 if (tTxStateGlobal.Timer != 0)
 {
  pCanTxState = (tLINTxState)&tTxStateGlobal;
  if(pCanTxState->Timer != 0)
  {
   tTxStateGlobal.Timer--;

   if(tTxStateGlobal.Timer == 0)
   {
    switch(tTxStateGlobal.tTxRxState)
    {
     case tTxState_IsWaittingForTxSFFinished:
     case tTxState_IsWaittingForTxFFFinished:
     case tTxState_IsWaittingForTxCFFinished:
     case tTxState_IsWaittingForTxLastCFFinished:
      ISO17987_TxInit( );
     break;

     default:
     break;
    }
   }
  }
 }

}
# 677 "../LinUds/LinS17987_2.c"
void ISO17987_RxTask(void)
{
 tLINRxState pLINRxState;

 if (tRxStateGlobal.Timer != 0)
 {
  pLINRxState = (tLINRxState) &tRxStateGlobal;
  if(pLINRxState->Timer != 0)
  {
   tRxStateGlobal.Timer--;

   if(tRxStateGlobal.Timer == 0)
   {
    switch(tRxStateGlobal.tTxRxState)
    {
     case tRxState_IsWaittingCF:
      ISO17987_RxInit();
     break;
     default:
     break;
    }
   }
  }
 }
}
# 711 "../LinUds/LinS17987_2.c"
void ISO17987_RxResetBus(void)
{
 ISO17987_RxInit( );
}
# 725 "../LinUds/LinS17987_2.c"
void ISO17987_TxResetBus(void)
{
 ISO17987_TxInit( );
}
# 740 "../LinUds/LinS17987_2.c"
unsigned char Uds_CopyToLIN(tCopyDataToLinInfoStructPtr infoStruct)
{
    unsigned char returnValue=0;
    ISO17987_IntMemCpy(infoStruct->pDestination,infoStruct->pSource,infoStruct->Length);
    returnValue=1;
    return returnValue ;
}
