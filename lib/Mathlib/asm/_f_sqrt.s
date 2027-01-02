	.include "asm/macros.inc"
	.include "include/_f_sqrt.inc"

	.text

	arm_func_start _fsqrt
_fsqrt: ; 0x0208F914
	stmdb sp!, {lr}
	mov r2, #0xff
	cmp r0, r2, lsl #23
	bhs _0208F9B8
	movs ip, r0, lsr #0x17
	beq _0208F998
	bic r0, r0, r2, lsl #23
	orr r0, r0, #0x800000
_0208F934:
	movs ip, ip, asr #1
	bhs _0208F944
	sub ip, ip, #1
	mov r0, r0, lsl #1
_0208F944:
	movs r1, r0, lsl #1
	mov r0, #0
	mov r2, #0
	mov lr, #0x1000000
_0208F954:
	add r3, r2, lr
	cmp r3, r1
	addle r2, r3, lr
	suble r1, r1, r3
	addle r0, r0, lr
	mov r1, r1, lsl #1
	movs lr, lr, lsr #1
	bne _0208F954
	cmp r1, #0
	biceq r0, r0, #1
	movs r0, r0, lsr #1
	adc r0, r0, #0
	add r0, r0, #0x20000000
	sub r0, r0, #0x800000
	add r0, r0, ip, lsl #23
	ldmia sp!, {lr}
	bx lr
_0208F998:
	cmp r0, #0
	ldmeqia sp!, {lr}
	bxeq lr
	clz ip, r0
	movs r0, r0, lsl ip
	rsb ip, ip, #9
	mov r0, r0, lsr #8
	b _0208F934
_0208F9B8:
	ldmeqia sp!, {lr}
	bxeq lr
	tst r0, #0x80000000
	beq _0208F9D4
	bics r3, r0, #0x80000000
	ldmeqia sp!, {lr}
	bxeq lr
_0208F9D4:
	ldr r2, _0208F9F0 ; =0x7FC00000
	orr r0, r0, r2
	ldr r3, _0208F9F4 ; =errno
	mov r4, #0x21
	str r4, [r3]
	ldmia sp!, {lr}
	bx lr
	.align 2, 0
_0208F9F0: .word 0x7FC00000
_0208F9F4: .word errno
	arm_func_end _fsqrt
