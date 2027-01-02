	.include "asm/macros.inc"
	.include "include/MSL_Common_mem.inc"

	.text

	arm_func_start memcpy
memcpy: ; 0x0208729C
	mov ip, r0
	cmp r2, #0
	bxeq lr
_020872A8:
	ldrsb r3, [r1], #1
	subs r2, r2, #1
	strb r3, [ip], #1
	bne _020872A8
	bx lr
	arm_func_end memcpy

	arm_func_start memmove
memmove: ; 0x020872BC
	cmp r1, r0
	blo _020872E4
	mov ip, r0
	cmp r2, #0
	bxeq lr
_020872D0:
	ldrsb r3, [r1], #1
	subs r2, r2, #1
	strb r3, [ip], #1
	bne _020872D0
	bx lr
_020872E4:
	cmp r2, #0
	add r3, r1, r2
	add ip, r0, r2
	bxeq lr
_020872F4:
	ldrsb r1, [r3, #-1]!
	subs r2, r2, #1
	strb r1, [ip, #-1]!
	bne _020872F4
	bx lr
	arm_func_end memmove

	arm_func_start memset
memset: ; 0x02087308
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl __fill_mem
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end memset
	exception memset, 0x0015, 0x00100100

	arm_func_start memchr
memchr: ; 0x0208731C
	cmp r2, #0
	and r3, r1, #0xff
	beq _02087340
_02087328:
	ldrb r1, [r0], #1
	cmp r1, r3
	subeq r0, r0, #1
	bxeq lr
	subs r2, r2, #1
	bne _02087328
_02087340:
	mov r0, #0
	bx lr
	arm_func_end memchr

	arm_func_start memcmp
memcmp: ; 0x02087348
	cmp r2, #0
	beq _02087380
_02087350:
	ldrb ip, [r0], #1
	ldrb r3, [r1], #1
	cmp ip, r3
	beq _02087378
	ldrb r2, [r0, #-1]
	ldrb r0, [r1, #-1]
	cmp r2, r0
	mvnlo r0, #0
	movhs r0, #1
	bx lr
_02087378:
	subs r2, r2, #1
	bne _02087350
_02087380:
	mov r0, #0
	bx lr
	arm_func_end memcmp
