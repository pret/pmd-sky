	.include "asm/macros.inc"
	.include "include/staticinitialize.inc"

	.text

	arm_func_start __call_static_initializers
__call_static_initializers: ; 0x020908A8
	stmdb sp!, {r4, lr}
	ldr r4, _020908D0 ; =__sinit__
	b _020908BC
_020908B4:
	blx r0
	add r4, r4, #4
_020908BC:
	cmp r4, #0
	ldrne r0, [r4]
	cmpne r0, #0
	bne _020908B4
	ldmia sp!, {r4, pc}
	.align 2, 0
_020908D0: .word __sinit__
	arm_func_end __call_static_initializers
	exception __call_static_initializers, 0x002D, 0x00100100
	; 0x020908D4

	.bss
	.global __global_destructor_chain
__global_destructor_chain:
	.space 0x4
