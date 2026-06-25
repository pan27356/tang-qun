################################################################################
# 自动生成的文件。不要编辑！
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../System/System_Tick/System_Tick_Drv.c \
../System/System_Tick/System_Tick_Hw_Abs.c \
../System/System_Tick/System_Tick_Hw_Drv.c 

OBJS += \
./System/System_Tick/System_Tick_Drv.o \
./System/System_Tick/System_Tick_Hw_Abs.o \
./System/System_Tick/System_Tick_Hw_Drv.o 

C_DEPS += \
./System/System_Tick/System_Tick_Drv.d \
./System/System_Tick/System_Tick_Hw_Abs.d \
./System/System_Tick/System_Tick_Hw_Drv.d 


# Each subdirectory must supply rules for building sources it contributes
System/System_Tick/%.o: ../System/System_Tick/%.c
	@echo 'Building file: $<'
#	@echo 'Invoking: C Compiler Release'
	-@mkdir -p "_static_code_analysis"
	@kf32-gcc  -MMD -MP -I"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib" -I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include" -I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys" -I"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib\Peripheral_Driver\inc" -save-temps=obj -fno-builtin-printf -fno-builtin-fprintf -fno-builtin-fputs -c -funsigned-char -fsigned-bitfields -Wa,--kf32-arch=kf32r,-I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include" -ffunction-sections -fdata-sections -D"KF32A156MQV" -D"__RELEASE__" -Wno-packed-bitfield-compat -std=gnu99 -gstabs+ -Os $< -o "$@"
	@echo 'Finished building: $<'

