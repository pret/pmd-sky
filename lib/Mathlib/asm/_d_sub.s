	.include "asm/macros.inc"
	.include "include/_d_sub.inc"

	.text

	arm_func_start _drsb
_drsb: ; 0x0208E8EC
	.byte 0x03, 0x10, 0x21, 0xE0
	.byte 0x03, 0x30, 0x21, 0xE0, 0x03, 0x10, 0x21, 0xE0, 0x02, 0x00, 0x20, 0xE0, 0x02, 0x20, 0x20, 0xE0
	.byte 0x02, 0x00, 0x20, 0xE0
	arm_func_end _drsb

	; Other names: _d_sub
	arm_func_start _dsub
_dsub: ; 0x0208E904
	stmdb sp!, {r4, lr}
	eors ip, r1, r3
	eormi r3, r3, #0x80000000
	bmi __dadd_start
	.global __dsub_start
__dsub_start:
	subs ip, r0, r2
	sbcs lr, r1, r3
	bhs _0208E934
	eor lr, lr, #0x80000000
	adds r2, r2, ip
	adc r3, r3, lr
	subs r0, r0, ip
	sbc r1, r1, lr
_0208E934:
	mov lr, #0x80000000
	mov ip, r1, lsr #0x14
	orr r1, lr, r1, lsl #11
	orr r1, r1, r0, lsr #21
	mov r0, r0, lsl #0xb
	movs r4, ip, lsl #0x15
	cmnne r4, #0x200000
	beq _0208EB38
	mov r4, r3, lsr #0x14
	orr r3, lr, r3, lsl #11
	orr r3, r3, r2, lsr #21
	mov r2, r2, lsl #0xb
	movs lr, r4, lsl #0x15
	beq _0208EB80
_0208E96C:
	subs r4, ip, r4
	beq _0208EA14
	cmp r4, #0x20
	ble _0208E9A8
	cmp r4, #0x38
	movge r4, #0x3f
	sub r4, r4, #0x20
	rsb lr, r4, #0x20
	orrs lr, r2, r3, lsl lr
	mov r2, r3, lsr r4
	orrne r2, r2, #1
	subs r0, r0, r2
	sbcs r1, r1, #0
	bmi _0208E9D0
	b _0208EAC0
_0208E9A8:
	rsb lr, r4, #0x20
	movs lr, r2, lsl lr
	rsb lr, r4, #0x20
	mov r2, r2, lsr r4
	orr r2, r2, r3, lsl lr
	mov r3, r3, lsr r4
	orrne r2, r2, #1
	subs r0, r0, r2
	sbcs r1, r1, r3
	bpl _0208EAC0
_0208E9D0:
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
_0208EA14:
	subs r0, r0, r2
	sbc r1, r1, r3
	orrs lr, r1, r0
	beq _0208ECA4
	mov lr, ip, lsl #0x14
	and lr, lr, #0x80000000
	bic ip, ip, #0x800
	cmp r1, #0
	bmi _0208EA9C
	bne _0208EA4C
	sub ip, ip, #0x20
	movs r1, r0
	mov r0, #0
	bmi _0208EA68
_0208EA4C:
	clz r4, r1
	movs r1, r1, lsl r4
	rsb r4, r4, #0x20
	orr r1, r1, r0, lsr r4
	rsb r4, r4, #0x20
	mov r0, r0, lsl r4
	sub ip, ip, r4
_0208EA68:
	cmp ip, #0
	bgt _0208EAA4
	rsb ip, ip, #0xc
	cmp ip, #0x20
	movge r0, r1
	movge r1, #0
	subge ip, ip, #0x20
	rsb r4, ip, #0x20
	mov r0, r0, lsr ip
	orr r0, r0, r1, lsl r4
	orr r1, lr, r1, lsr ip
	ldmia sp!, {r4, lr}
	bx lr
_0208EA9C:
	cmp r1, #0
	subges ip, ip, #1
_0208EAA4:
	mov r0, r0, lsr #0xb
	orr r0, r0, r1, lsl #21
	add r1, r1, r1
	orr r1, lr, r1, lsr #12
	orr r1, r1, ip, lsl #20
	ldmia sp!, {r4, lr}
	bx lr
_0208EAC0:
	mov lr, ip, lsl #0x14
	and lr, lr, #0x80000000
	bic ip, ip, #0x800
	cmp r1, #0
	bne _0208EAE4
	sub ip, ip, #0x20
	movs r1, r0
	mov r0, #0
	bmi _0208EB00
_0208EAE4:
	clz r4, r1
	movs r1, r1, lsl r4
	rsb r4, r4, #0x20
	orr r1, r1, r0, lsr r4
	rsb r4, r4, #0x20
	mov r0, r0, lsl r4
	sub ip, ip, r4
_0208EB00:
	cmp ip, #0
	orrgt ip, ip, lr, lsr #20
	bgt _0208E9D0
	rsb ip, ip, #0xc
	cmp ip, #0x20
	movge r0, r1
	movge r1, #0
	subge ip, ip, #0x20
	rsb r4, ip, #0x20
	mov r0, r0, lsr ip
	orr r0, r0, r1, lsl r4
	orr r1, lr, r1, lsr ip
	ldmia sp!, {r4, lr}
	bx lr
_0208EB38:
	cmp ip, #0x800
	movge lr, #0x80000000
	movlt lr, #0
	bics ip, ip, #0x800
	beq _0208EBA4
	orrs r4, r0, r1, lsl #1
	bne _0208EC80
	mov r4, r3, lsr #0x14
	mov r3, r3, lsl #0xb
	orr r3, r3, r2, lsr #21
	mov r2, r2, lsl #0xb
	movs r4, r4, lsl #0x15
	beq _0208EC6C
	cmn r4, #0x200000
	bne _0208EC6C
	orrs r4, r2, r3, lsl #1
	beq _0208EC94
	b _0208EC80
_0208EB80:
	cmp r4, #0x800
	movge lr, #0x80000000
	movlt lr, #0
	bic ip, ip, #0x800
	bics r4, r4, #0x800
	beq _0208EC1C
	orrs r4, r2, r3, lsl #1
	bne _0208EC80
	b _0208EC6C
_0208EBA4:
	orrs r4, r0, r1, lsl #1
	beq _0208EBE4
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
	beq _0208EB80
	orr r3, r3, #0x80000000
	orr ip, ip, lr, lsr #20
	b _0208E96C
_0208EBE4:
	mov ip, r3, lsr #0x14
	mov r1, r3, lsl #0xb
	orr r1, r1, r2, lsr #21
	mov r0, r2, lsl #0xb
	movs r4, ip, lsl #0x15
	beq _0208EC10
	cmn r4, #0x200000
	bne _0208EC38
	orrs r4, r0, r1, lsl #1
	bne _0208EC84
	b _0208EC6C
_0208EC10:
	orrs r4, r0, r1, lsl #1
	beq _0208ECA4
	b _0208EC38
_0208EC1C:
	orrs r4, r2, r3, lsl #1
	beq _0208EC48
	mov r4, #1
	bic r3, r3, #0x80000000
	orr ip, ip, lr, lsr #20
	orr r4, r4, lr, lsr #20
	b _0208E96C
_0208EC38:
	mov r1, r3
	mov r0, r2
	ldmia sp!, {r4, lr}
	bx lr
_0208EC48:
	cmp r1, #0
	subges ip, ip, #1
	mov r0, r0, lsr #0xb
	orr r0, r0, r1, lsl #21
	add r1, r1, r1
	orr r1, lr, r1, lsr #12
	orr r1, r1, ip, lsl #20
	ldmia sp!, {r4, lr}
	bx lr
_0208EC6C:
	ldr r1, _0208ECB4 ; =0x7FF00000
	orr r1, lr, r1
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
_0208EC80:
	mov r1, r3
_0208EC84:
	mvn r0, #0
	bic r1, r0, #0x80000000
	ldmia sp!, {r4, lr}
	bx lr
_0208EC94:
	mvn r0, #0
	bic r1, r0, #0x80000000
	ldmia sp!, {r4, lr}
	bx lr
_0208ECA4:
	mov r1, #0
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_0208ECB4: .word 0x7FF00000
	arm_func_end _dsub

	; Other names: _f_add
