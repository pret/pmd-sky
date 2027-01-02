	.include "asm/macros.inc"
	.include "include/_d_add.inc"

	.text

	arm_func_start _dadd
_dadd: ; 0x0208DEC8
	stmdb sp!, {r4, lr}
	eors ip, r1, r3
	eormi r3, r3, #0x80000000
	bmi __dsub_start
	.global __dadd_start
__dadd_start:
	subs ip, r0, r2
	sbcs lr, r1, r3
	bhs _0208DEF4
	adds r2, r2, ip
	adc r3, r3, lr
	subs r0, r0, ip
	sbc r1, r1, lr
_0208DEF4:
	mov lr, #0x80000000
	mov ip, r1, lsr #0x14
	orr r1, lr, r1, lsl #11
	orr r1, r1, r0, lsr #21
	mov r0, r0, lsl #0xb
	movs r4, ip, lsl #0x15
	cmnne r4, #0x200000
	beq _0208DFF0
	mov r4, r3, lsr #0x14
	orr r3, lr, r3, lsl #11
	orr r3, r3, r2, lsr #21
	mov r2, r2, lsl #0xb
	movs lr, r4, lsl #0x15
	beq _0208E038
_0208DF2C:
	subs r4, ip, r4
	beq _0208DF84
	cmp r4, #0x20
	ble _0208DF68
	cmp r4, #0x38
	movge r4, #0x3f
	sub r4, r4, #0x20
	rsb lr, r4, #0x20
	orrs lr, r2, r3, lsl lr
	mov r2, r3, lsr r4
	orrne r2, r2, #1
	adds r0, r0, r2
	adcs r1, r1, #0
	blo _0208DFAC
	b _0208DF90
_0208DF68:
	rsb lr, r4, #0x20
	movs lr, r2, lsl lr
	rsb lr, r4, #0x20
	mov r2, r2, lsr r4
	orr r2, r2, r3, lsl lr
	mov r3, r3, lsr r4
	orrne r2, r2, #1
_0208DF84:
	adds r0, r0, r2
	adcs r1, r1, r3
	blo _0208DFAC
_0208DF90:
	add ip, ip, #1
	and r4, r0, #1
	movs r1, r1, rrx
	orr r0, r4, r0, rrx
	mov lr, ip, lsl #0x15
	cmn lr, #0x200000
	beq _0208E1BC
_0208DFAC:
	movs r2, r0, lsl #0x15
	mov r0, r0, lsr #0xb
	orr r0, r0, r1, lsl #21
	add r1, r1, r1
	mov r1, r1, lsr #0xc
	orr r1, r1, ip, lsl #20
	tst r2, #0x80000000
	ldmeqia sp!, {r4, lr}
	bxeq lr
	movs r2, r2, lsl #1
	andeqs r2, r0, #1
	ldmeqia sp!, {r4, lr}
	bxeq lr
	adds r0, r0, #1
	adc r1, r1, #0
	ldmia sp!, {r4, lr}
	bx lr
_0208DFF0:
	cmp ip, #0x800
	movge lr, #0x80000000
	movlt lr, #0
	bics ip, ip, #0x800
	beq _0208E05C
	orrs r4, r0, r1, lsl #1
	bne _0208E198
	mov r4, r3, lsr #0x14
	mov r3, r3, lsl #0xb
	orr r3, r3, r2, lsr #21
	mov r2, r2, lsl #0xb
	movs r4, r4, lsl #0x15
	beq _0208E184
	cmn r4, #0x200000
	bne _0208E184
	orrs r4, r2, r3, lsl #1
	beq _0208E184
	b _0208E198
_0208E038:
	cmp r4, #0x800
	movge lr, #0x80000000
	movlt lr, #0
	bic ip, ip, #0x800
	bics r4, r4, #0x800
	beq _0208E0C8
	orrs r4, r2, r3, lsl #1
	bne _0208E198
	b _0208E184
_0208E05C:
	orrs r4, r0, r1, lsl #1
	beq _0208E09C
	mov ip, #1
	bic r1, r1, #0x80000000
	mov r4, r3, lsr #0x14
	mov r3, r3, lsl #0xb
	orr r3, r3, r2, lsr #21
	mov r2, r2, lsl #0xb
	movs r4, r4, lsl #0x15
	cmnne r4, #0x200000
	mov r4, r4, lsr #0x15
	orr r4, r4, lr, lsr #20
	beq _0208E038
	orr r3, r3, #0x80000000
	orr ip, ip, lr, lsr #20
	b _0208DF2C
_0208E09C:
	mov ip, r3, lsr #0x14
	mov r1, r3, lsl #0xb
	orr r1, r1, r2, lsr #21
	mov r0, r2, lsl #0xb
	movs r4, ip, lsl #0x15
	beq _0208E150
	cmn r4, #0x200000
	bne _0208E150
	orrs r4, r0, r1, lsl #1
	beq _0208E184
	b _0208E19C
_0208E0C8:
	orrs r4, r2, r3, lsl #1
	beq _0208E160
	mov r4, #1
	bic r3, r3, #0x80000000
	cmp r1, #0
	bpl _0208E0EC
	orr ip, ip, lr, lsr #20
	orr r4, r4, lr, lsr #20
	b _0208DF2C
_0208E0EC:
	adds r0, r0, r2
	adcs r1, r1, r3
	blo _0208E10C
	add ip, ip, #1
	and r4, r0, #1
	movs r1, r1, rrx
	mov r0, r0, rrx
	orr r0, r0, r4
_0208E10C:
	cmp r1, #0
	subges ip, ip, #1
	movs r2, r0, lsl #0x15
	mov r0, r0, lsr #0xb
	orr r0, r0, r1, lsl #21
	add r1, r1, r1
	orr r1, lr, r1, lsr #12
	orr r1, r1, ip, lsl #20
	ldmeqia sp!, {r4, lr}
	bxeq lr
	tst r2, #0x80000000
	ldmeqia sp!, {r4, lr}
	bxeq lr
	movs r2, r2, lsl #1
	andeqs r2, r0, #1
	ldmeqia sp!, {r4, lr}
	bxeq lr
_0208E150:
	mov r1, r3
	mov r0, r2
	ldmia sp!, {r4, lr}
	bx lr
_0208E160:
	cmp r1, #0
	subges ip, ip, #1
	mov r0, r0, lsr #0xb
	orr r0, r0, r1, lsl #21
	add r1, r1, r1
	orr r1, lr, r1, lsr #12
	orr r1, r1, ip, lsl #20
	ldmia sp!, {r4, lr}
	bx lr
_0208E184:
	ldr r1, _0208E1DC ; =0x7FF00000
	orr r1, lr, r1
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
_0208E198:
	mov r1, r3
_0208E19C:
	mvn r0, #0
	bic r1, r0, #0x80000000
	ldmia sp!, {r4, lr}
	bx lr
_0208E1AC:
	mvn r0, #0
	bic r1, r0, #0x80000000
	ldmia sp!, {r4, lr}
	bx lr
_0208E1BC:
	cmp ip, #0x800
	movge lr, #0x80000000
	movlt lr, #0
	ldr r1, _0208E1DC ; =0x7FF00000
	orr r1, lr, r1
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_0208E1DC: .word 0x7FF00000
	arm_func_end _dadd

	; Other names: _d_dtof, _f_qtof
