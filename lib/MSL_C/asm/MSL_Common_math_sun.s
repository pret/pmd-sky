	.include "asm/macros.inc"
	.include "include/MSL_Common_math_sun.inc"

	.text

	arm_func_start scalbn
scalbn: ; 0x0208DE1C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r2
	add r2, sp, #0
	bl frexp
	ldr r2, [sp]
	add r2, r2, r4
	str r2, [sp]
	bl ldexp
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end scalbn
	exception scalbn, 0x002D, 0x00200100
