################################################################################
# 自动生成的文件。不要编辑！
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include _config/subdir.mk
-include _Config_App_Boot/subdir.mk
-include System/System_Tick/subdir.mk
-include System/subdir.mk
-include Peripheral_Driver/src/subdir.mk
-include LIN/subdir.mk
-include subdir.mk
-include objects.mk

-include $(C_DEPS)

-include ../makefile.defs

# Add inputs and outputs from these tool invocations to the build variables 
OBJCOPY_TARGET += \
KF32A156MQV_Boot_Lib.s19 \

OBJDUMP_LIST += \
KF32A156MQV_Boot_Lib.lst \


LD_SRCS =../_Config_App_Boot/KF32A156MQT_Boot.ld

EXECUTABLES	= KF32A156MQV_Boot_Lib.elf
# 所有目标
all: KF32A156MQV_Boot_Lib.elf secondary-outputs

# 工具调用
KF32A156MQV_Boot_Lib.elf: $(OBJS) $(USER_RELS) $(LD_SRCS)
	@echo 'Building target: $@'
#	@echo 'Invoking: C Linker Release'
	@kf32-ld $(OBJS) $(USER_RELS) $(LIBS) -L"C:/Program Files (x86)/ChipON IDE/KungFu32/ChipONCC32/ccr1_issue/lib" -L"E:\SVN_WORK\xiangwenhua\EHY26\output\KF32A156MQV_Boot_FYL_N_Lib" -lIQmath-R1 -lSeriesDIServices -lmath -lio -lstring -lstdlib -lctype -lcrtv2 -T"../_Config_App_Boot/KF32A156MQT_Boot.ld" --kf32-autoihex --kf32-arch=kf32r --kf32-nodisassemble --with-checksum-fill=0xFF --gc-sections -o  "KF32A156MQV_Boot_Lib.elf" -Map "KF32A156MQV_Boot_Lib.map"
	@echo 'Finished building target: $@'
#	@echo ' '

KF32A156MQV_Boot_Lib.s19: $(OBJS) $(EXECUTABLES) $(USER_RELS) $(LD_SRCS)
#	@echo 'Invoking: ChipON ObjCopy'
	@kf32-objcopy -O srec --srec-len 16 --srec-forceS3 "KF32A156MQV_Boot_Lib.elf"   "KF32A156MQV_Boot_Lib.s19"
	@echo 'Finished building: $@'
#	@echo ' '

KF32A156MQV_Boot_Lib.lst: $(OBJS) $(EXECUTABLES) $(USER_RELS) $(LD_SRCS)
#	@echo 'Invoking: ChipON ObjDump'
	@kf32-objdump -S -l --section=.text --section=.data --section=.bss --kf32-arch=kf32r --section=.text.core0 --section=.text.core1 --section=.text.core2 --section=.data.core0 --section=.data.core1 --section=.data.core2 --section=.bss.core0 --section=.bss.core1 --section=.bss.core2 "KF32A156MQV_Boot_Lib.elf"   > "KF32A156MQV_Boot_Lib.lst"
	@echo 'Finished building: $@'
#	@echo ' '

# 其他目标
clean:
	-$(RM)  $(OBJS) $(EXECUTABLES) $(C_DEPS) KF32A156MQV_Boot_Lib.elf '$(basename $(OBJDUMP_LIST)).lst' '$(basename $(OBJCOPY_TARGET)).hex'   '$(basename $(OBJCOPY_TARGET)).bin'  '$(basename $(OBJCOPY_TARGET)).s19' '$(basename $(OBJCOPY_TARGET)).map'
#	-@echo ' '

secondary-outputs: KF32A156MQV_Boot_Lib.lst KF32A156MQV_Boot_Lib.s19

.PHONY: all clean dependents
.SECONDARY:

-include ../makefile.targets
