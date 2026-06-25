#ifndef  __Boot_App_Config_H__
#define  __Boot_App_Config_H__

/*
 注1： FLASH_BASE_ADDRESS应和 KF32A156MQT_Boot.ld中MEMORY定义的flash字段的ORIGIN一致
 注2： BOOT_SIZE         应和 KF32A156MQT_Boot.ld中MEMORY定义的flash字段的LENGTH一致
 注3： BOOT_SIZE         应和 KF32A156MQT_App.ld 中MEMORY定义的flash字段的ORIGIN一致
 注4：  KF32A156MQT_App.ld中MEMORY定义的flash字段的LENGTH应等于 flash大小减去 BOOT_SIZE
*/

// 定义FLASH起始地址
#define    FLASH_BASE_ADDRESS     	0x00000000

// 定义BOOTLOADER大小
#define    BOOT_SIZE              	(50 * 1024)//(48 * 1024)//(32 * 1024)

// 启动加载程序的入口地址
#define    BootLoderAddress       	(FLASH_BASE_ADDRESS)

// 应用程序的入口地址
#define    ApplicationAddress     	(FLASH_BASE_ADDRESS + BOOT_SIZE)

// 定义版本信息最大长度
#define    Version_Max_Size			50


#endif
