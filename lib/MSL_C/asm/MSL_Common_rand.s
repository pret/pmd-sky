	.include "asm/macros.inc"
	.include "include/MSL_Common_rand.inc"

	.text

	arm_func_start rand
rand: ; 0x020895B0
	ldr r2, _020895D8 ; =random_next
	ldr r0, _020895DC ; =0x41C64E6D
	ldr r3, [r2]
	ldr r1, _020895E0 ; =0x00007FFF
	mul r0, r3, r0
	add r0, r0, #0x39
	add r0, r0, #0x3000
	str r0, [r2]
	and r0, r1, r0, lsr #16
	bx lr
	.align 2, 0
_020895D8: .word random_next
_020895DC: .word 0x41C64E6D
_020895E0: .word 0x00007FFF
	arm_func_end rand

	arm_func_start srand
srand: ; 0x020895E4
	ldr r1, _020895F0 ; =random_next
	str r0, [r1]
	bx lr
	.align 2, 0
_020895F0: .word random_next
	arm_func_end srand

	.data
random_next:
	.byte 0x01, 0x00, 0x00, 0x00
