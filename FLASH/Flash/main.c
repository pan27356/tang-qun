/****************************************************************************************
 *
 * 文件名: main.c
 * 项目名: Flash
 * 版 本:  V2.3
 * 日 期:  2019年11月16日
 * 作  者:  ChipON_AE/FAE_Group
 * 描  述  该文件提供了flash读写的应用例程参考
 *
 ****************************************************************************************/
#include "system_init.h"
#include "flash.h"



#define			FLASH_BUFFER_MAX	    256         //整页的数据个数
#define			FLASH_BUFFER_Halfpage	128         //半页的数据个数
uint32_t     	FLASH_BUFFER[FLASH_BUFFER_MAX];     //程序区整页写时用到数组
uint32_t     	FLASH_BUFFER_CFG[FLASH_BUFFER_MAX];  //信息区整页读写时用到数组
uint32_t     	FLASH_BUFFER_HALFPAGE[FLASH_BUFFER_Halfpage];   //半页写用到的数组
uint32_t     	FLASH_BUFFER_Read[FLASH_BUFFER_MAX];            //整页读时用到数组




//延时函数 局部变量用volatile声明，否则可能会被优化
void delay_ms(volatile uint32_t nms)
{
	volatile uint32_t i,j;
	for(i=0;i<nms;i++)
	{
		j=7000;
		while(j--);
	}

}




/**
  * 描述  GPIOx 输出初始化配置。
  * 输入 : GPIOx: 指向GPIO内存结构的指针，取值为GPIOA_SFR~GPIOH_SFR。
  *       GpioPin: 端口引脚掩码，取值为GPIO_PIN_MASK_0~GPIO_PIN_MASK_15中的一个或多个组合。
  * 返回  无。
  */
void GPIOInit_Output_Config(GPIO_SFRmap* GPIOx,uint16_t GpioPin)
{
	/*初始化复位GPIOx外设，使能GPIOx外设时钟*/
		GPIO_Reset(GPIOx);

	/* 配置 Pxy作为输出模式参数 */
	GPIO_InitTypeDef GPIO_InitStructure;
	GPIO_Struct_Init(&GPIO_InitStructure);
	GPIO_InitStructure.m_Pin = GpioPin;
	GPIO_InitStructure.m_Speed = GPIO_LOW_SPEED;          //初始化 GPIO输出速度
	GPIO_InitStructure.m_Mode = GPIO_MODE_OUT;            //初始化 GPIO方向为输出
	GPIO_InitStructure.m_PullUp = GPIO_NOPULL;            //初始化 GPIO是否上拉
	GPIO_InitStructure.m_PullDown = GPIO_NOPULL;          //初始化 GPIO是否下拉
	GPIO_Configuration(GPIOx,&GPIO_InitStructure);

	GPIO_Set_Output_Data_Bits(GPIOx,GpioPin,Bit_RESET);	  //先设置为低电平

}


/**
  * 描述  读出的数据与写入的数据对比
  * 输入 : 无
  *
  * 返回  Flash_OK：数据匹配
  *   Flash_FAIL：数据不匹配
  */
uint8_t flash_test (void)
{
	volatile uint16_t j;
    for(j = 0;j < FLASH_BUFFER_MAX;j++)
    {
        if(FLASH_BUFFER_Read[j]!= FLASH_BUFFER[j])
        {
           return Flash_FAIL;
        }
    }
    return Flash_OK;
}


//主函数
void main()
{

	/*用户可参考该例程在KF32A151_demo板上实现flash读写的配置功能。
	 * 例程中写功能：在程序区：0x32000地址读写字节数据0XAA,在0x32400地址所在的页读写半字数据0x0100~0x7F00,
	 *              在0x32800地址所在页读写半字数据0x1000~0x90000,在0x32C00地址所在的页写入数组a与数组b。
	 *              在0x7000地址写入半页数据，在0x8000地址写入整页数据
	 *              在信息用户区：0x1C00写入整页数据
	 *
	 *       读功能： 指定用户信息区 的0x1C04地址读出一个数据与原写入的数据对比匹配后PB13翻转，
	 *               指定程序区 的0x8000地址读出一页数组与原写入的数组对比匹配后PB13翻转，D4灯闪烁
	 *     除了通过读取数据判断的方式确认写入的数据是否正确，也可以通过KF32 PRO工具查找出flash里的
	 *     程序区数据是否正确(前提是flash不能加密，否则KF32 PRO读出数据全为零)。
	 *
	 *     注：所指定的flash地址区域 必须通过PRO软件确认是否所写程序代码区，否则会给擦除，程序运行不正常。
	 */

	uint32_t i=0;
    uint32_t temp=0;
    uint32_t temp1=0;
    uint32_t temp2=0;


    //系统时钟120M,外设高频时钟16M
	SystemInit();//系统时钟初始化


	//初始化PB13，并输出低电平
	GPIOInit_Output_Config(GPIOB_SFR,GPIO_PIN_MASK_13);


	//读写字节Byte
	uint32_t addrtest=0x00032000;
	FLASH_Wipe_Configuration_RAM(FLASH_WIPE_CODE_PAGE,addrtest);//程序区页擦划分1K 空间  page200=200*1024=0x0003 2000;
	uint8_t num8=0;
	uint8_t read_byte=0;

	FLASH_WriteByte(addrtest,0xAA);
	delay_ms(10);
	addrtest=0x00032000;
	FLASH_ReadByte(addrtest,&read_byte);


	//读写半字halword
	addrtest=0x00032400;
	FLASH_Wipe_Configuration_RAM(FLASH_WIPE_CODE_PAGE,addrtest);//程序区页擦划分1K 空间  page201=201*1024=0x0003 2400;
	uint16_t num16=0;
	uint16_t read_halword=0;
	for(i=0;i<128;i++)//一页1024byte，缓冲一次写64bit=8byte，128个缓冲块
	{
		FLASH_WriteHalfWord(addrtest,num16);//
		FLASH_ReadHalWord(addrtest,&read_halword);
		num16+=256;
		addrtest+=8;
	}


	//读写一个字word数据
	addrtest=0x00032800;
	FLASH_Wipe_Configuration_RAM(FLASH_WIPE_CODE_PAGE,addrtest);//程序区页擦划分1K 空间  page202=202*1024=0x0003 2800;
	uint32_t num32=0;
	uint32_t read_word=0;
	for(i=0;i<128;i++)//一页1024byte，缓冲一次写64bit=8byte，128个缓冲块
	{
		FLASH_WriteWord(addrtest,num32);//

		FLASH_ReadWord(addrtest,&read_word);
		num32+=65536;
		addrtest+=8;


	}


	//多字节读写
    addrtest=0x00032C00;   //指定flash程序区地址
	FLASH_Wipe_Configuration_RAM(FLASH_WIPE_CODE_PAGE,addrtest);//程序区页擦划分1K 空间  page203=203*1024=0x0003 2C00;
	uint8_t a[10]={0,1,2,3,4,5,6,7,8,9};
	uint8_t b[10]={0,0,0,0,0,0,0,0,0,0};
	FLASH_WriteNByte(addrtest,a,10);
	FLASH_ReadNByte(addrtest,b,10);




//--- 准备待写入的128个数据0x0000 0x1111 0x2222...0xFFFF  0x11110  0x12221  0x13332 ...0x1FFFE ... 0x8776F
	for (i = 0; i < FLASH_BUFFER_Halfpage; i++)
	{
		FLASH_BUFFER_HALFPAGE[i] = temp;
		temp += 0x1111;
	}
	//半页写入数据
	FLASH_HALFPAGE_WRITECODE_fun(0x7000,FLASH_BUFFER_HALFPAGE,63); //把半页的数据写入0x7000 所在程序区的flash

//--- 准备待写入的256个数据0x0000 0x1111 0x2222...0xFFFF  0x1110  0x12221  0x13332 ...0x1FFFE ...0x10FFEF
	for (i = 0; i < FLASH_BUFFER_MAX; i++)
	{
		FLASH_BUFFER[i] = temp1;
		temp1 += 0x1111;
	}
	//程序区整页写入数据
	FLASH_PageWrite_fun(0x8000,FLASH_BUFFER,128);     //把一页的数据写入0x8000 所在程序区的flash PAGE

//********************用户区操作*******************///
//--- 准备待写入的256个数据0x0000 0x1111 0x2222...0xFFFF  0x1110  0x12221  0x13332 ...0x1FFFE ...0x10FFEF
	for (i = 0; i < FLASH_BUFFER_MAX; i++)
	{
		FLASH_BUFFER_CFG[i] = temp2;
		temp2 += 0x1111;
	}
	//信息用户区整页写入数据
	FLASH_PageWrite_CFG_fun(0x1C00,FLASH_BUFFER_CFG,128); //把一页的数据写入0x1C00 所在用户区的flash PAGE


	delay_ms(200);   //延时200ms
	//读整页数据
	FLASH_READCODE_fun(0x8000,FLASH_BUFFER_Read,256); //读程序区0x8000一页数据

	while(1)
    {
		 /*读信息用户区地址为0x1C04的数据并比较*/
		if(Read_Flash_or_CFR_RAM(0x1C04,FLASH_PROGRAM_CFG)==0x00001111)
		{
			delay_ms(100);
		}

		/*把读到程序区地址为0x8000的整页数据并比较*/
		if(Flash_OK == flash_test())//检测写入flash与读出数据是否匹配
		{
			GPIO_Toggle_Output_Data_Config(GPIOB_SFR,GPIO_PIN_MASK_13);  //PB13翻转,D4灯闪烁
			delay_ms(200);
		}

    }

}



/**
  * 描述   报告校验发生错误的文件和行
  * 输入   file: 指向文件名称的指针
  *      line： 校验错误的行
  * 返回  无。
  */
void check_failed(uint8_t* file, uint32_t line)
{
	  /* 用户可以添加自己的代码实现报告文件名和行号,
	             例如: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */

	  while(1)
	  {
		  ;
	  }
}

