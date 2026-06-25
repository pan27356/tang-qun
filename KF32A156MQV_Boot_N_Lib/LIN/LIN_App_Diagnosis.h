
#ifndef __LIN_APP_NORMAL_DIAG_H__
#define __LIN_APP_NORMAL_DIAG_H__


// PDU——打包数据单元(Packet Data Unit)
// NAD——从节点地址(Node Address)
// PCI——协议控制信息(Protocol Control Information)
// SID - 服务标识符(ServiceIdentifier)
// RSID- 对应于SID的响应服务标识符RSID(ResponseService Identifier)
// RSID = SID + 0x40
// SF  - 只用一帧传输的诊断报文
// FF  - 多包报文传输时，最先被发送的第一包数据帧
// CF  - 多包报文传输时，在第一帧发送后，紧接着发送的数据帧


#define	NAD_SLEEP				0x00	// 睡眠指令
#define	NAD_PHY_ADDR_STRRT 		0x01	// 物理地址:范围0x01~0x7D,访问一个特定节点
#define	NAD_PHY_ADDR_END 		0x7D	 
#define	NAD_FUNC_ADDR 			0x7E	// 功能地址:访问所有从节点,从节点不允许响应
#define	NAD_BROADCAST_ADDR 		0x7F	// 广播地址:访问所有从节点,从节点将0x7F解析为本地物理地址,允许响应——可能导致冲突
#define	NAD_USER_ADDR_STRRT 	0x80	// 用户自定义:范围0x80~0xFF
#define	NAD_USER_ADDR_END 		0xFF	 
	
#define	PCI_TYPE_SF				0x00	// 单帧传输
#define	PCI_TYPE_FF				0x01	// 多帧传输(首帧)
#define	PCI_TYPE_CF				0x02	// 多帧传输(连续帧)

#define	SID_RESERVED1_STRRT					0x00	// 保留 
#define	SID_RESERVED1_END					0xAF	// 保留
#define	SID_ASSIGN_NAD						0xB0	// 分配从节点NAD服务
#define	SID_ASSIGN_FRAME_IDENTIFIER			0xB1	// 分配帧标识符
#define	SID_READ_BY_IDENTIFIER				0xB2	// 读标识符
#define	SID_CONDITIONAL_CHANGE_NAD			0xB3	// 根据条件改变NAD服务
#define	SID_DATA_DUMP						0xB4	// 数据转储
#define	SID_ASSIGN_NAD_VIA_SNPD				0xB5	// 
#define	SID_SAVE_CONFIGURATION				0xB6	// 保存设置服务
#define	SID_ASSIGN_FRAME_IDENTIFIER_RANGE	0xB7	// 设置帧ID服务
#define	SID_RESERVED2_STRRT					0xB8	// 保留
#define	SID_RESERVED2_END					0xFF	// 保留


// ----------------------------- 诊断请求 ----------------------------------- //
typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	SID;	// Byte2
    INT8U 	D1;		// Byte3	
	INT8U 	D2;		// Byte4
	INT8U 	D3;		// Byte5
 	INT8U 	D4;		// Byte6
	INT8U 	D5;		// Byte7

}DIAG_REQ_SF;		// 单帧请求

typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	LEN;	// Byte2
    INT8U 	SID;	// Byte3	
	INT8U 	D1;		// Byte4
	INT8U 	D2;		// Byte5
 	INT8U 	D3;		// Byte6
	INT8U 	D4;		// Byte7

}DIAG_REQ_FF;		// 首帧请求(连续帧)

typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	D1;		// Byte2
    INT8U 	D2;		// Byte3	
	INT8U 	D3;		// Byte4
	INT8U 	D4;		// Byte5
 	INT8U 	D5;		// Byte6
	INT8U 	D6;		// Byte7

}DIAG_REQ_CF;		// 连续帧请求(连续帧)

// ----------------------------- 诊断请求 ----------------------------------- //
typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	RSID;	// Byte2
    INT8U 	D1;		// Byte3	
	INT8U 	D2;		// Byte4
	INT8U 	D3;		// Byte5
 	INT8U 	D4;		// Byte6
	INT8U 	D5;		// Byte7

}DIAG_RESP_SF;		// 单帧响应

typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	LEN;	// Byte2
    INT8U 	RSID;	// Byte3	
	INT8U 	D1;		// Byte4
	INT8U 	D2;		// Byte5
 	INT8U 	D3;		// Byte6
	INT8U 	D4;		// Byte7

}DIAG_RESP_FF;		// 首帧响应(连续帧)
	
typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	D1;		// Byte2
    INT8U 	D2;		// Byte3	
	INT8U 	D3;		// Byte4
	INT8U 	D4;		// Byte5
 	INT8U 	D5;		// Byte6
	INT8U 	D6;		// Byte7

}DIAG_RESP_CF;		// 连续帧响应(连续帧)


// ----------------------------- 0xB2请求/响应 ----------------------------------- //
typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	SID;	// Byte2
    INT8U 	DID;	// Byte3	
	INT8U 	D1;		// Byte4
	INT8U 	D2;		// Byte5
 	INT8U 	D3;		// Byte6
	INT8U 	D4;		// Byte7

}DIAG_REQ_0xB2;		// 单帧响应

typedef struct
{
	INT8U   NAD;	// Byte0
    INT8U   PCI;	// Byte1
    INT8U	RSID;	// Byte2
    INT8U 	DID;	// Byte3	
	INT8U 	D1;		// Byte4
	INT8U 	D2;		// Byte5
 	INT8U 	D3;		// Byte6
	INT8U 	D4;		// Byte7

}DIAG_RESP_0xB2;		// 单帧响应



typedef union
{
	INT8U Value;
	
	struct
    {
    	INT8U Additi_Info	: 4;	// Bit0-3	附加信息  
		INT8U Type 			: 4;	// Bit4-7	PCI类型信息
		
    }Bit;	
	
	struct
    {
    	INT8U Len			: 4;	// Bit0-3	有效数据长度
		INT8U Type 			: 4;	// Bit4-7	PCI类型信息
		
    }SF;	

	struct
    {
    	INT8U Len_Upper_Bit	: 4;	// Bit0-3	有效数据长度高4位
		INT8U Type 			: 4;	// Bit4-7	PCI类型信息
		
    }FF;	

	struct
    {
    	INT8U Package		: 4;	// Bit0-3	包编号
		INT8U Type 			: 4;	// Bit4-7	PCI类型信息
		
    }CF;
	
}PCI_TYPE;


typedef union
{
	INT8U 		Byte[8];

	struct
    {
		INT8U   	NAD;		// Byte0
		PCI_TYPE	PCI;		// Byte1
		INT8U   	Byte2;		// Byte2
		INT8U   	Byte3;		// Byte3
		INT8U   	Byte4;		// Byte4
		INT8U   	Byte5;		// Byte5
		INT8U   	Byte6;		// Byte6
		INT8U   	Byte7;		// Byte7
    }Bit;
	
}DIAGNOSTIC_REQUEST;


typedef union
{
	INT8U 		Byte[8];
	
	struct
    {
		INT8U   Byte0;		// Byte0
		INT8U 	Byte1;		// Byte1
		INT8U   Byte2;		// Byte2
		INT8U   Byte3;		// Byte3
		INT8U   Byte4;		// Byte4
		INT8U   Byte5;		// Byte5
		INT8U   Byte6;		// Byte6
		INT8U   Byte7;		// Byte7
    }Bit;

}DIAGNOSTIC_RESPOND;

extern void LIN_App_Diagnosis_Init(void);
extern void LIN_App_Diagnosis_Set_Respond_Flg(BOOL En);
extern void LIN_App_Diagnosis_Respond(LIN_BUS_SEND_TYPE* Send_Msg);
extern void LIN_App_Diagnosis_Request(LIN_BUS_RECV_TYPE* Recv_Msg);


#endif /* __LIN_APP_NORMAL_DIAG_H__ */
