

#ifndef __LIN_DRV_LIB_H__
#define __LIN_DRV_LIB_H__


INT8U Lin_Drv_Lib_Cal_Pid(INT8U Id);
BOOL  Lin_Drv_Lib_Check_Pid(INT8U Pid);
INT8U Lin_Drv_Lib_Cal_CheckSum_Classic(INT8U* Data, INT8U Len);
INT8U Lin_Drv_Lib_Cal_CheckSum_Enhance(INT8U Pid, INT8U* Data, INT8U Len);


#endif /* __LIN_DRV_LIB_H__ */
