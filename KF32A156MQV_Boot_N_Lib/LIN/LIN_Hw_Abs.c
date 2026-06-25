
/*****************************************************************************************************************************
*
* 文件名称：LIN_Hw_Abs.c
* 文件描述：LIN功能(硬件抽象层)
* 开发环境：KungFu32 IDE  V1.0.19.1
* 编译器  ： 自带
* 注意事项：无
*
*****************************************************************************************************************************/

#include "include.h"



const LIN_HW_ABS LIN_Hw_Abs =
{
	.Hw_Init                = LIN_Hw_Drv_Init,
	.Hw_Is_Sending          = LIN_Hw_Drv_Is_Sending,
	.Hw_Send                = LIN_Hw_Drv_Send,
	.Hw_Transceiver_Normal  = LIN_Hw_Drv_Transceiver_Normal_Mode,
	.Hw_Transceiver_LowPow  = LIN_Hw_Drv_Transceiver_LowPow_Mode,
	.Drv_Rx_Frame_Err_Irq_Handler    = LIN_Drv_Rx_Frame_Err_Irq_Handler,
	.Drv_Rx_Overflow_Err_Irq_Handler = LIN_Drv_Rx_Overflow_Err_Irq_Handler,
	.Drv_Rx_Irq_Handler     = LIN_Drv_Rx_Irq_Handler,
};
