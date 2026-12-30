	.include "asm/macros.inc"
	.include "include/ieee_status.inc"

	.text

	arm_func_start _fp_init
_fp_init: ; 0x020907F0
	bx lr
	arm_func_end _fp_init
