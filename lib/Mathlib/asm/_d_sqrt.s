	.include "asm/macros.inc"
	.include "include/_d_sqrt.inc"

	.text

	arm_func_start _dsqrt
_dsqrt: ; 0x0208E750
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _0208E8E0 ; =0x7FF00000
	cmp r1, r2
	bhs _0208E89C
	movs ip, r1, lsr #0x14
	beq _0208E848
	bic r1, r1, r2
	orr r1, r1, #0x100000
_0208E770:
	movs ip, ip, asr #1
	bhs _0208E784
	sub ip, ip, #1
	movs r0, r0, lsl #1
	adc r1, r1, r1
_0208E784:
	movs r3, r0, lsl #1
	adc r1, r1, r1
	mov r2, #0
	mov r4, #0
	mov lr, #0x200000
_0208E798:
	add r6, r4, lr
	cmp r6, r1
	addle r4, r6, lr
	suble r1, r1, r6
	addle r2, r2, lr
	movs r3, r3, lsl #1
	adc r1, r1, r1
	movs lr, lr, lsr #1
	bne _0208E798
	mov r0, #0
	mov r5, #0
	cmp r1, r4
	cmpeq r3, #0x80000000
	blo _0208E7E0
	subs r3, r3, #0x80000000
	sbc r1, r1, r4
	add r4, r4, #1
	mov r0, #0x80000000
_0208E7E0:
	movs r3, r3, lsl #1
	adc r1, r1, r1
	mov lr, #0x40000000
_0208E7EC:
	add r6, r5, lr
	cmp r4, r1
	cmpeq r6, r3
	bhi _0208E80C
	add r5, r6, lr
	subs r3, r3, r6
	sbc r1, r1, r4
	add r0, r0, lr
_0208E80C:
	movs r3, r3, lsl #1
	adc r1, r1, r1
	movs lr, lr, lsr #1
	bne _0208E7EC
	orrs r1, r1, r3
	biceq r0, r0, #1
	movs r1, r2, lsr #1
	movs r0, r0, rrx
	adcs r0, r0, #0
	adc r1, r1, #0
	add r1, r1, #0x20000000
	sub r1, r1, #0x100000
	add r1, r1, ip, lsl #20
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
_0208E848:
	cmp r1, #0
	bne _0208E878
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, lr}
	bxeq lr
	mvn ip, #0x13
	clz r5, r0
	movs r0, r0, lsl r5
	sub ip, ip, r5
	mov r1, r0, lsr #0xb
	mov r0, r0, lsl #0x15
	b _0208E770
_0208E878:
	clz r2, r1
	movs r1, r1, lsl r2
	rsb r2, r2, #0x2b
	mov r1, r1, lsr #0xb
	orr r1, r1, r0, lsr r2
	rsb r2, r2, #0x20
	mov r0, r0, lsl r2
	rsb ip, r2, #1
	b _0208E770
_0208E89C:
	tst r1, #0x80000000
	beq _0208E8B8
	bics r3, r1, #0x80000000
	cmpeq r0, #0
	ldmeqia sp!, {r4, r5, r6, lr}
	bxeq lr
	b _0208E8C4
_0208E8B8:
	orrs r2, r0, r1, lsl #12
	ldmeqia sp!, {r4, r5, r6, lr}
	bxeq lr
_0208E8C4:
	ldr r2, _0208E8E4 ; =0x7FF80000
	orr r1, r1, r2
	ldr r3, _0208E8E8 ; =errno
	mov r4, #0x21
	str r4, [r3]
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_0208E8E0: .word 0x7FF00000
_0208E8E4: .word 0x7FF80000
_0208E8E8: .word errno
	arm_func_end _dsqrt
