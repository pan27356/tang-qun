
/*****************************************************************************************************************************
*
* 文件名称	：System_Flash.c
* 文件描述	：系统Flash读写驱动
* 开发环境	：KungFu32 IDE  V1.0.19.1
* 编译器	：自带
* 注意事项	：无
*
*****************************************************************************************************************************/

#include "include.h"

INT32U Write_Buf[256];

/*******************************************************************************
*函数名  	：System_Flash_Read_INT8U
*函数功能  	：Flash读取数据(按字节读)
*函数参数	：Base_Addr - 读取的起始地址
*函数参数	：Len		- 读取的长度
*函数参数	：Buf		- 读取数据缓冲区
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Flash_Read_INT8U(INT32U Base_Addr, INT32U Len, INT8U* Buf)
{
	for (INT32U i = 0; i < Len; i++)
	{
		Buf[i] = *(INT8U*)(Base_Addr + i);
	}
}

/*******************************************************************************
*函数名      	：System_Flash_Erase_Page
*函数功能  	：Flash擦除(按页擦除)
*函数参数	：Page 		- 首页的地址
*函数参数	：Amount	- 页的数量
*函数返回值	：CMD_SUCCESS								0x00
*函数返回值	：INVALID_SECTOR 							0x07
*函数返回值	：SECTOR_NOT_PREPARED_FOR_WRITE_OPERATION 	0x09
*函数返回值	：BUSY 										0x0B
*说明		：无
*******************************************************************************/
INT32U System_Flash_Erase_Page(INT16U Page, INT16U Amount)
{
	INT32U Address = SYSTEM_FLASH_PAGE_SIZE_BYTE * Page;
	INT32U Length  = SYSTEM_FLASH_PAGE_SIZE_BYTE * Amount;

	return FlashEraseNPage(Address, Length);
}


/*******************************************************************************
*函数名      	：System_Flash_Read_aPage_ByteMode
*函数功能  	：Flash读1页数据
*函数参数    	：Page - 首页的地址
*函数参数    	：Buf  - 数据缓冲区
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Flash_Read_aPage_ByteMode(INT16U Page, INT8U *Buf)
{
	System_Flash_Read_INT8U(SYSTEM_FLASH_PAGE_SIZE_BYTE * Page, SYSTEM_FLASH_PAGE_SIZE_BYTE, Buf);
}


/*******************************************************************************
*函数名      	：System_Flash_Write_8NByte
*函数功能  	：Flash写8*N字节数据
*函数参数    	：Addr - 写地址
*函数参数    	：Len  - 写长度
*函数参数    	：Buf  - 写入数据缓冲区
*函数返回值	：见 System_Flash_Write_Page
*说明		：无
*******************************************************************************/
INT32U System_Flash_Write_8NByte(INT32U Addr, INT32U Len, INT8U* Buf)
{
	INT8U  Step;
	INT32U Data;
	INT32U Index;
	INT32U i=0;
	INT32U W_Len = (Len + 7) & 0xFFFFFFF8;

	for(i=0; i<W_Len; i++)
	{
		Step  = i%4;
		Index = i/4;

		if (i < Len)
		{
			Data = Buf[i];
		}
		else
		{
			Data = 0xFF;
		}

		if (Step == 0)
		{
			Write_Buf[Index] = Data;
		}
		else
		{
			Write_Buf[Index]  |= (Data << (8*Step));
		}
	}

	return FlashWrite8NBytesNoErase(Addr, W_Len, (INT8U*)Write_Buf);
}


/*******************************************************************************
*函数名  	：System_Flash_Read_INT32U
*函数功能  	：Flash读取数据
*函数参数	：Base_Addr - 读取的起始地址
*函数参数	：Len		- 读取的长度
*函数参数	：Buf		- 读取数据缓冲区
*函数返回值	：无
*说明		：无
*******************************************************************************/
void System_Flash_Read_INT32U(INT32U Base_Addr, INT32U Len, INT32U* Buf)
{
	for (INT32U i = 0; i < Len; i++)
	{
		Buf[i] = *(INT32U*)(Base_Addr + 4*i);
	}
}




/*******************************************************************************
*函数名   	：System_Flash_Write_Page
*函数功能  	：Flash写数据(按页写)
*函数参数 	：Page 		- 首页的地址
*函数参数 	：Amount	- 页的数量
*函数参数 	：Buf		- 写入数据缓冲区
*函数返回值	：CMD_SUCCESS								0x00
*函数返回值	：SRC_ADDR_ERROR								0x02
*函数返回值	：DST_ADDR_ERROR								0x03
*函数返回值	：SRC_ADDR_NOT_MAPPED 						0x04
*函数返回值	：DST_ADDR_NOT_MAPPED 						0x05
*函数返回值	：COUNT_ERROR(not bytes 1K 2K 3K 4K)			0x06
*函数返回值	：INVALID_SECTOR 							0x07
*函数返回值	：SECTOR_NOT_PREPARED_FOR_WRITE_OPERATION 	0x09
*函数返回值	：BUSY 										0x0B
*说明		：无
*******************************************************************************/
INT32U System_Flash_Write_Page(INT16U Page, INT16U Amount, INT32U *Buf)
{
	INT32U Address = SYSTEM_FLASH_PAGE_SIZE_BYTE * Page;
	INT32U Length  = SYSTEM_FLASH_PAGE_SIZE_BYTE * Amount;

	return FlashWriteNKBytes(Address, Length, (INT8U*)Buf);
}


/*******************************************************************************
*函数名		：System_Flash_Erase_And_Write_Page
*函数功能  	：Flash写数据(按页写),写数据前先进行擦除
*函数参数 	：Page 		- 首页的地址
*函数参数 	：Amount	- 页的数量
*函数参数 	：Buf		- 写入数据缓冲区
*函数返回值	：CMD_SUCCESS								0x00
*函数返回值	：SRC_ADDR_ERROR								0x02
*函数返回值	：DST_ADDR_ERROR								0x03
*函数返回值	：SRC_ADDR_NOT_MAPPED 						0x04
*函数返回值	：DST_ADDR_NOT_MAPPED 						0x05
*函数返回值	：COUNT_ERROR(not bytes 1K 2K 3K 4K)			0x06
*函数返回值	：INVALID_SECTOR 							0x07
*函数返回值	：SECTOR_NOT_PREPARED_FOR_WRITE_OPERATION 	0x09
*函数返回值	：BUSY 										0x0B
*说明		：无
*******************************************************************************/
INT32U System_Flash_Erase_And_Write_Page(INT16U Page, INT16U Amount, INT32U *Buf)
{
	System_Flash_Erase_Page(Page, Amount);
	System_Flash_Write_Page(Page, Amount, Buf);
}

//===================================================================
//一次至少写8个byte
//INT32U System_Flash_Write_8Byte(INT32U Address, INT32U Length, INT32U *Buf)
INT32U System_Flash_Write_8Byte(INT32U Address,  INT32U *Buf)
{
	Write_Buf[0] = Buf[0];
	Write_Buf[1] = Buf[1];

	return FlashWrite8NBytesNoErase(Address, 8, (INT8U*)Write_Buf);
}


void System_Flash_Read_byte(INT32U Base_Addr, INT32U Len, INT8U* Buf)
{
	INT32U i = 0;
	for (i = 0; i < Len; i++)
	{
		Buf[i] = *(INT8U*)(Base_Addr + 1*i);
	}
}


unsigned int WRbuffer[2];
void Flash_WriteWord(unsigned long Base_Addr,unsigned long long rawdata)
{
	WRbuffer[0]=rawdata&0xffffffff;
	WRbuffer[1]=rawdata>>32;

	System_WatchDog_Free();

	System_Flash_Write_8Byte(Base_Addr,WRbuffer);
}


void Flash_EraseSector(unsigned long Base_Addr)
{
	unsigned short page;
	page=Base_Addr/1024;

	System_WatchDog_Free();

	if (page <= 5)
	{
		#define LED_PORT	GPIOG_SFR
		#define LED_PIN		GPIO_PIN_MASK_15

		PCLK_CTL0_Peripheral_Clock_Enable(PCLK_CTL0_GPIOGCLKEN, TRUE);

		// 配置 Pxy作为输出模式参数
		GPIO_InitTypeDef GPIO_InitStructure;
		GPIO_Struct_Init(&GPIO_InitStructure);
		GPIO_InitStructure.m_Pin = LED_PIN;
		GPIO_InitStructure.m_Speed = GPIO_LOW_SPEED;          	//初始化 GPIO输出速度
		GPIO_InitStructure.m_Mode  = GPIO_MODE_OUT;           	//初始化 GPIO方向为输出
		GPIO_InitStructure.m_PullUp = GPIO_NOPULL;            	//初始化 GPIO是否上拉
		GPIO_InitStructure.m_PullDown = GPIO_NOPULL;          	//初始化 GPIO是否下拉
		GPIO_Configuration(LED_PORT, &GPIO_InitStructure);

		GPIO_Set_Output_Data_Bits(LED_PORT, LED_PIN, Bit_RESET);//设置为低电平

		while(1)
		{
			System_WatchDog_Free();
			GPIO_Set_Output_Data_Bits(LED_PORT, LED_PIN, Bit_SET); // 设置为高电平
		}
	}

	System_Flash_Erase_Page(page,1);



}

