

#ifndef __LIN_HW_ABS_H__
#define __LIN_HW_ABS_H__

typedef struct
{
	void(*Hw_Init)(void);							// 硬件初始化
	BOOL(*Hw_Is_Sending)(void);						// 是否正在发送数据
	BOOL(*Hw_Send)(INT8U*, INT8U);					// 发送数据
	void(*Hw_Transceiver_Normal)(void);				// 收发器正常工作模式
	void(*Hw_Transceiver_LowPow)(void);				// 收发器低工耗模式
	void(*Drv_Rx_Frame_Err_Irq_Handler)(void);		// 接收帧错误中断处理
	void(*Drv_Rx_Overflow_Err_Irq_Handler)(void);	// 接收过载错误中断处理
	void(*Drv_Rx_Irq_Handler)(BOOL, INT8U);			// 接收中断处理

}LIN_HW_ABS;


extern const LIN_HW_ABS LIN_Hw_Abs;


#endif /* __LIN_HW_ABS_H__ */
