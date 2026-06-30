
#ifndef __SYSTEM_CHECK_FAILED_H__
#define __SYSTEM_CHECK_FAILED_H__

#define Check_Failed() System_Check_Failed(__FILE__, __LINE__)

extern void System_Check_Failed(INT8U* file, INT32U line);


#endif /* __SYSTEM_CHECK_FAILED_H__ */
