
#ifndef __SYSTEM_FLASH_H__
#define __SYSTEM_FLASH_H__

#include "type.h"

#define SYSTEM_FLASH_PAGE_SIZE_BYTE		1024

extern void   System_Flash_Read_INT8U(INT32U Base_Addr, INT32U Len, INT8U* Buf);
extern INT32U System_Flash_Erase_Page(INT16U Page, INT16U Amount);
extern void   System_Flash_Read_aPage_ByteMode(INT16U Page, INT8U *Buf);
extern INT32U System_Flash_Write_8NByte(INT32U Addr, INT32U Len, INT8U *Buf);

void System_Flash_Read_INT32U(INT32U Base_Addr, INT32U Len, INT32U* Buf);
extern INT32U System_Flash_Write_Page(INT16U Page, INT16U Amount, INT32U *Buf);
extern INT32U System_Flash_Erase_And_Write_Page(INT16U Page, INT16U Amount, INT32U *Buf);
//-----
extern INT32U System_Flash_Write_8NBytes(INT32U Address, INT32U Length, INT32U *Buf);
extern INT32U System_Flash_Write_8Byte(INT32U Address,  INT32U *Buf);
extern void System_Flash_Read_byte(INT32U Base_Addr, INT32U Len, INT8U* Buf);

extern void Flash_WriteWord(unsigned long Base_Addr,unsigned long long rawdata);
extern void Flash_EraseSector(unsigned long Base_Addr);

#endif /* __SYSTEM_FLASH_H__ */
