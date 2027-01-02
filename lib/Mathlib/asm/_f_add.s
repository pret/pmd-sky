	.include "asm/macros.inc"
	.include "include/_f_add.inc"

	.text

	arm_func_start _fadd
_fadd: ; 0x0208ECB8
	eors r2, r0, r1
	eormi r1, r1, #0x80000000
	bmi __fsub_start
	.global __fadd_start
__fadd_start:
	subs ip, r0, r1
	sublo r0, r0, ip
	addlo r1, r1, ip
	mov r2, #0x80000000
	mov r3, r0, lsr #0x17
	orr r0, r2, r0, lsl #8
	ands ip, r3, #0xff
	cmpne ip, #0xff
	beq _0208ED58
	mov ip, r1, lsr #0x17
	orr r1, r2, r1, lsl #8
	ands r2, ip, #0xff
	beq _0208ED98
_0208ECF8:
	subs ip, r3, ip
	beq _0208ED10
	rsb r2, ip, #0x20
	movs r2, r1, lsl r2
	mov r1, r1, lsr ip
	orrne r1, r1, #1
_0208ED10:
	adds r0, r0, r1
	blo _0208ED30
	and r1, r0, #1
	orr r0, r1, r0, rrx
	add r3, r3, #1
	and r2, r3, #0xff
	cmp r2, #0xff
	beq _0208EEA0
_0208ED30:
	ands r1, r0, #0xff
	add r0, r0, r0
	mov r0, r0, lsr #9
	orr r0, r0, r3, lsl #23
	tst r1, #0x80
	bxeq lr
	ands r1, r1, #0x7f
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
_0208ED58:
	cmp r3, #0x100
	movge r2, #0x80000000
	movlt r2, #0
	ands r3, r3, #0xff
	beq _0208EDBC
	movs r0, r0, lsl #1
	bne _0208EECC
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #9
	ands ip, ip, #0xff
	beq _0208EEC0
	cmp ip, #0xff
	blt _0208EEC0
	cmp r1, #0
	beq _0208EEC0
	b _0208EECC
_0208ED98:
	cmp r3, #0x100
	movge r2, #0x80000000
	movlt r2, #0
	and r3, r3, #0xff
	ands ip, ip, #0xff
	beq _0208EE18
_0208EDB0:
	movs r1, r1, lsl #1
	bne _0208EECC
	b _0208EEC0
_0208EDBC:
	movs r0, r0, lsl #1
	beq _0208EDF4
	mov r3, #1
	mov r0, r0, lsr #1
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #8
	ands ip, ip, #0xff
	beq _0208EE18
	cmp ip, #0xff
	beq _0208EDB0
	orr r1, r1, #0x80000000
	orr r3, r3, r2, lsr #23
	orr ip, ip, r2, lsr #23
	b _0208ECF8
_0208EDF4:
	mov r3, r1, lsr #0x17
	mov r0, r1, lsl #9
	ands r3, r3, #0xff
	beq _0208EE80
	cmp r3, #0xff
	blt _0208EE80
	cmp r0, #0
	beq _0208EEC0
	b _0208EEB8
_0208EE18:
	movs r1, r1, lsl #1
	beq _0208EE88
	mov r1, r1, lsr #1
	mov ip, #1
	orr r3, r3, r2, lsr #23
	orr ip, ip, r2, lsr #23
	cmp r0, #0
	bmi _0208ECF8
	adds r0, r0, r1
	blo _0208EE4C
	and r1, r0, #1
	orr r0, r1, r0, rrx
	add ip, ip, #1
_0208EE4C:
	cmp r0, #0
	subge ip, ip, #1
	ands r1, r0, #0xff
	add r0, r0, r0
	mov r0, r0, lsr #9
	orr r0, r0, ip, lsl #23
	bxeq lr
	tst r1, #0x80
	bxeq lr
	ands r1, r1, #0x7f
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
_0208EE80:
	mov r0, r1
	bx lr
_0208EE88:
	cmp r0, #0
	subges r3, r3, #1
	add r0, r0, r0
	orr r0, r2, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bx lr
_0208EEA0:
	cmp r3, #0x100
	movge r2, #0x80000000
	movlt r2, #0
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
_0208EEB8:
	mvn r0, #0x80000000
	bx lr
_0208EEC0:
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
_0208EECC:
	mvn r0, #0x80000000
	bx lr
_0208EED4:
	mvn r0, #0x80000000
	bx lr
	arm_func_end _fadd

	; Other names: _d_fgt
