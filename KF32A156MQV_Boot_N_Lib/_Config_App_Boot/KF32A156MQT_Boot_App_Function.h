#ifndef  __BOOT_APP_FUNCTION_H__
#define  __BOOT_APP_FUNCTION_H__


#define  BootApp_INT32U  	unsigned int
#define  BootApp_INT8U  	unsigned char


extern void Boot_App_SetVectorTable(BootApp_INT32U VectTab);
extern BootApp_INT8U Boot_App_Jump_To_BootLoderAddress(void);
extern BootApp_INT8U Boot_App_Jump_To_Application(void);
extern BootApp_INT8U Boot_App_Get_Version(VERSION_SEL Version_Sel, INT8U* Ver);


#endif	// __BOOT_APP_FUNCTION_H__

