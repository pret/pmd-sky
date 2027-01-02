	.include "asm/macros.inc"
	.include "include/MSL_Common_scanf.inc"

	.text

	arm_func_start __StringRead
__StringRead: ; 0x020895F4
	cmp r2, #0
	beq _02089610
	cmp r2, #1
	beq _02089640
	cmp r2, #2
	beq _02089668
	b _02089670
_02089610:
	ldr r1, [r0]
	ldrsb r2, [r1]
	cmp r2, #0
	bne _02089630
	mov r1, #1
	str r1, [r0, #4]
	sub r0, r1, #2
	bx lr
_02089630:
	add r1, r1, #1
	str r1, [r0]
	and r0, r2, #0xff
	bx lr
_02089640:
	ldr r2, [r0, #4]
	cmp r2, #0
	movne r2, #0
	strne r2, [r0, #4]
	bne _02089660
	ldr r2, [r0]
	sub r2, r2, #1
	str r2, [r0]
_02089660:
	mov r0, r1
	bx lr
_02089668:
	ldr r0, [r0, #4]
	bx lr
_02089670:
	mov r0, #0
	bx lr
	arm_func_end __StringRead
