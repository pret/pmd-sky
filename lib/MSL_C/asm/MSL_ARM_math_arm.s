	.include "asm/macros.inc"
	.include "include/MSL_ARM_math_arm.inc"

	.text

    arm_func_start nan
nan: ; 0x02086450
	ldr r0, _02086460 ; =__float_nan
	ldr ip, _02086464 ; =_f2d
	ldr r0, [r0]
	bx ip
	.align 2, 0
_02086460: .word __float_nan
_02086464: .word _f2d
	arm_func_end nan
	exception nan, 0x0019, 0x00000000
