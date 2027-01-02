	.include "asm/macros.inc"
	.include "include/_ll_mul.inc"

	.text

	arm_func_start _ll_mul
	.global _ull_mul
	.type _ull_mul, @function
_ull_mul:
_ll_mul: ; 0x0208FE84
	stmdb sp!, {r4, r5, lr}
	umull r5, r4, r0, r2
	mla r4, r0, r3, r4
	mla r4, r2, r1, r4
	mov r1, r4
	mov r0, r5
	ldmia sp!, {r4, r5, lr}
	bx lr
	arm_func_end _ll_mul
