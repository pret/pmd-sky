	.include "asm/macros.inc"
	.include "include/MSL_Common_Embedded_s_fabs.inc"

	.text

	arm_func_start fabs
fabs: ; 0x0208C5B4
	stmdb sp!, {r0, r1, r2, r3}
	add r2, sp, #0
	ldr r1, [r2, #4]
	ldr r0, [sp]
	bic r1, r1, #0x80000000
	str r1, [r2, #4]
	add sp, sp, #0x10
	bx lr
	arm_func_end fabs
