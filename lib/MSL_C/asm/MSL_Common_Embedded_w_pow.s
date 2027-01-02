	.include "asm/macros.inc"
	.include "include/MSL_Common_Embedded_w_pow.inc"

	.text

	arm_func_start pow
pow: ; 0x0208C8DC
	ldr ip, _0208C8E4 ; =__ieee754_pow
	bx ip
	.align 2, 0
_0208C8E4: .word __ieee754_pow
	arm_func_end pow
	exception pow, 0x000D, 0x00000000
