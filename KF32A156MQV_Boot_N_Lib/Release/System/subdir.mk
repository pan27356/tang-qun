################################################################################
# 自动生成的文件。不要编辑！
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../System/System_Bkp.c \
../System/System_Check_Failed.c \
../System/System_Check_Tout.c \
../System/System_Clock_Init.c \
../System/System_Crc.c \
../System/System_Flash.c \
../System/System_Init.c \
../System/System_Running.c \
../System/System_Sleep.c \
../System/System_Sleep_Safety.c \
../System/System_Usart_Calculate_Brgr.c \
../System/System_WatchDog.c 

OBJS += \
./System/System_Bkp.o \
./System/System_Check_Failed.o \
./System/System_Check_Tout.o \
./System/System_Clock_Init.o \
./System/System_Crc.o \
./System/System_Flash.o \
./System/System_Init.o \
./System/System_Running.o \
./System/System_Sleep.o \
./System/System_Sleep_Safety.o \
./System/System_Usart_Calculate_Brgr.o \
./System/System_WatchDog.o 

C_DEPS += \
./System/System_Bkp.d \
./System/System_Check_Failed.d \
./System/System_Check_Tout.d \
./System/System_Clock_Init.d \
./System/System_Crc.d \
./System/System_Flash.d \
./System/System_Init.d \
./System/System_Running.d \
./System/System_Sleep.d \
./System/System_Sleep_Safety.d \
./System/System_Usart_Calculate_Brgr.d \
./System/System_WatchDog.d 


# Each subdirectory must supply rules for building sources it contributes
System/%.o: ../System/%.c
	@echo 'Building file: $<'
#	@echo 'Invoking: C Compiler Release'
	-@mkdir -p "_static_code_analysis"
	@kf32-gcc  -MMD -MP -I"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib" -I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include" -I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys" -I"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib\Peripheral_Driver\inc" -save-temps=obj -fno-builtin-printf -fno-builtin-fprintf -fno-builtin-fputs -c -funsigned-char -fsigned-bitfields -Wa,--kf32-arch=kf32r,-I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include" -ffunction-sections -fdata-sections -D"KF32A156MQV" -D"__RELEASE__" -Wno-packed-bitfield-compat -std=gnu99 -gstabs+ -Os $< -o "$@"
	@echo 'Finished building: $<'

