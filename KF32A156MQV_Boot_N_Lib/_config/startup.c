#include "include.h"

#ifndef HWREG
#define HWREG(x) (*((volatile unsigned int *)(x)))
#endif
//#################     auto value variable from tool 	 #############//
extern unsigned int __text_end__;
extern unsigned int __bss_start__;
extern unsigned int __bss_end__;
extern unsigned int __data_start__;

//#define Project_Type__cplusplus
#ifdef  Project_Type__cplusplus
extern unsigned int __init_class_start;
extern unsigned int __init_class_end;
#endif
//####################################################################//
extern int main();
//####################################################################//
void startup()
{
	unsigned int *s,*begin,*end;	
#ifdef  Project_Type__cplusplus
	void (*pf)(void);
#endif
//############# 		init work for the chip 		    #############//
//	HWREG(0x40000000)=1;
	HWREG(0x40000000)=0;
	
//-----------------------为解决BCI导致死机而增-------------------------//
	System_WatchDog_StartUp();

	/*  20230901  tq remand comment
	GPIOA_PMOD=0x55555555;
	GPIOB_PMOD=0x55555515;	// PB3为输入模式(ISP)
	GPIOC_PMOD=0x95555555;	// PC15为重映射IO口功能模式(SPCLK)
	GPIOD_PMOD=0x5555555B;	// PD1为重映射IO 口功能模式(SPDATA),PD0为模拟模式(RESET)
	GPIOE_PMOD=0x55555555;
	GPIOF_PMOD=0x55555555;
	GPIOG_PMOD=0x55555555;
	GPIOH_PMOD=0x55555555;
	*/
//-----------------------为解决BCI导致死机而增-------------------------//

//############# init variable who have initialization	#############//
	s = (unsigned int*)&__text_end__;		
	begin = (unsigned int*)&__data_start__;
	end = (unsigned int*)&__bss_start__;
	while(begin < end)
		*begin++ = *s++;
//############# init class who have initialization(C++)	#############//
#ifdef Project_Type__cplusplus
	begin = (unsigned int*)&__init_class_start;
	end = (unsigned int*)&__init_class_end;
	while(begin<end)
	{
		pf=(void *)(*begin++);
		pf();
	}
#endif		
//############# init variable who have no initialization	#############//
#if 1	 //  0 not init this type variable
	begin = (unsigned int*)&__bss_start__;
	end = (unsigned int*)&__bss_end__;
	while(begin < end)
		*begin++ = 0;
#endif		
//############# begin to run main function	#############//		
	main();
}
//####################################################################//
