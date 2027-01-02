	.include "asm/macros.inc"
	.include "include/MSL_Common_mem_funcs.inc"

	.text

	arm_func_start __fill_mem
__fill_mem: ; 0x02087388
	cmp r2, #0x20
	and r3, r1, #0xff
	blo _0208741C
	rsb r1, r0, #0
	ands ip, r1, #3
	beq _020873B4
	sub r2, r2, ip
	and r1, r3, #0xff
_020873A8:
	strb r1, [r0], #1
	subs ip, ip, #1
	bne _020873A8
_020873B4:
	cmp r3, #0
	beq _020873CC
	mov r1, r3, lsl #0x10
	orr r1, r1, r3, lsl #24
	orr r1, r1, r3, lsl #8
	orr r3, r3, r1
_020873CC:
	movs r1, r2, lsr #5
	beq _02087400
_020873D4:
	str r3, [r0]
	str r3, [r0, #4]
	str r3, [r0, #8]
	str r3, [r0, #0xc]
	str r3, [r0, #0x10]
	str r3, [r0, #0x14]
	str r3, [r0, #0x18]
	str r3, [r0, #0x1c]
	add r0, r0, #0x20
	subs r1, r1, #1
	bne _020873D4
_02087400:
	and r1, r2, #0x1f
	movs r1, r1, lsr #2
	beq _02087418
_0208740C:
	str r3, [r0], #4
	subs r1, r1, #1
	bne _0208740C
_02087418:
	and r2, r2, #3
_0208741C:
	cmp r2, #0
	bxeq lr
	and r1, r3, #0xff
_02087428:
	strb r1, [r0], #1
	subs r2, r2, #1
	bne _02087428
	bx lr
	arm_func_end __fill_mem
