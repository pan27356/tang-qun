
#ifndef __TYPE_H__
#define __TYPE_H__

typedef unsigned char  		INT8U;
typedef   signed char  		INT8S;
typedef unsigned short 		INT16U;
typedef   signed short 		INT16S;
typedef unsigned int   		INT32U;
typedef   signed int   		INT32S;
typedef unsigned long long	INT64U;
typedef   signed long long 	INT64S;
typedef          float 		FP32;
typedef          double 	FP64;

#define	INT8U_MAX			0xFF
#define	INT16U_MAX			0xFFFF
#define	INT32U_MAX			0xFFFFFFFF

#define BOOL        		INT8U
#define bool        		INT8U
#define false       		0
#define true        		!false
/*
#define FALSE       		0
#define TRUE        		!FALSE
*/

#define NULL				(void*)0
#define null				(void*)0



#endif /* __TYPE_H__ */
