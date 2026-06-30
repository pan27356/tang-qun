
#ifndef __USERCONFIG_H__
#define __USERCONFIG_H__

#define PWM_INTERRUPT_ENABLE		0			// PWM中断是否使能
#define DEBUG_PRINT_ENABLE			1			// 打印调试信息是否使能


/* 优先级分组
 * (GROUP) == INT_PRIORITY_GROUP_3VS1时：Preemption取值范围为：0~7，SubPriority取值范围为：0~1
 * (GROUP) == INT_PRIORITY_GROUP_2VS2时：Preemption取值范围为：0~3，SubPriority取值范围为：0~3
 * (GROUP) == INT_PRIORITY_GROUP_1VS3时：Preemption取值范围为：0~1，SubPriority取值范围为：0~7
 * (GROUP) == INT_PRIORITY_GROUP_0VS4时：Preemption取值范围为：0~0，SubPriority取值范围为：0~15
 */
#define INT_PRIORITY_GROUP_TYPE		INT_PRIORITY_GROUP_0VS4


// 中断优先级设置，数值越小，优先级越高
#define LIN_IRQ_PRIORITY 			0, 12		// LIN_BUS 中断优先级设置
#define ADC0_IRQ_PRIORITY 			0, 13		// ADC 中断优先级设置
#define DEBUG_PRINT_IRQ_PRIORITY   	0, 14		// 调试信息打印 中断优先级设置




#endif /* __USERCONFIG_H__ */
