################################################################################
# 自动生成的文件。不要编辑！
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../LIN/LIN_App.c \
../LIN/LIN_App_Diagnosis.c \
../LIN/LIN_App_Msg_Tbl.c \
../LIN/LIN_App_Update.c \
../LIN/LIN_Drv.c \
../LIN/LIN_Drv_Lib.c \
../LIN/LIN_Hw_Abs.c \
../LIN/LIN_Hw_Drv.c 

OBJS += \
./LIN/LIN_App.o \
./LIN/LIN_App_Diagnosis.o \
./LIN/LIN_App_Msg_Tbl.o \
./LIN/LIN_App_Update.o \
./LIN/LIN_Drv.o \
./LIN/LIN_Drv_Lib.o \
./LIN/LIN_Hw_Abs.o \
./LIN/LIN_Hw_Drv.o 

C_DEPS += \
./LIN/LIN_App.d \
./LIN/LIN_App_Diagnosis.d \
./LIN/LIN_App_Msg_Tbl.d \
./LIN/LIN_App_Update.d \
./LIN/LIN_Drv.d \
./LIN/LIN_Drv_Lib.d \
./LIN/LIN_Hw_Abs.d \
./LIN/LIN_Hw_Drv.d 


# Each subdirectory must supply rules for building sources it contributes
LIN/%.o: ../LIN/%.c
	@echo 'Building file: $<'
#	@echo 'Invoking: C Compiler Release'
	-@mkdir -p "_static_code_analysis"
	@kf32-gcc  -MMD -MP -I"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib" -I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include" -I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include/Sys" -I"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib\Peripheral_Driver\inc" -save-temps=obj -fno-builtin-printf -fno-builtin-fprintf -fno-builtin-fputs -c -funsigned-char -fsigned-bitfields -Wa,--kf32-arch=kf32r,-I"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/include" -ffunction-sections -fdata-sections -D"KF32A156MQV" -D"__RELEASE__" -Wno-packed-bitfield-compat -std=gnu99 -gstabs+ -Os $< -o "$@"
	@echo 'Finished building: $<'

