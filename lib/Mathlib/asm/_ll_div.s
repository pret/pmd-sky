	.include "asm/macros.inc"
	.include "include/_ll_div.inc"

	.text

	arm_func_start _ll_mod
_ll_mod: ; 0x0208FC7C
	stmdb sp!, {r4, r5, r6, r7, fp, ip, lr}
	mov r4, r1
	orr r4, r4, #1
	b _0208FC9C
	arm_func_end _ll_mod

	; Other names: _ll_div
	arm_func_start _ll_sdiv
_ll_sdiv: ; 0x0208FC8C
	stmdb sp!, {r4, r5, r6, r7, fp, ip, lr}
	eor r4, r1, r3
	mov r4, r4, asr #1
	mov r4, r4, lsl #1
_0208FC9C:
	orrs r5, r3, r2
	bne _0208FCAC
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
_0208FCAC:
	mov r5, r0, lsr #0x1f
	add r5, r5, r1
	mov r6, r2, lsr #0x1f
	add r6, r6, r3
	orrs r6, r5, r6
	bne _0208FCE0
	mov r1, r2
	bl _s32_div_f
	ands r4, r4, #1
	movne r0, r1
	mov r1, r0, asr #0x1f
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
_0208FCE0:
	cmp r1, #0
	bge _0208FCF0
	rsbs r0, r0, #0
	rsc r1, r1, #0
_0208FCF0:
	cmp r3, #0
	bge _0208FD00
	rsbs r2, r2, #0
	rsc r3, r3, #0
_0208FD00:
	orrs r5, r1, r0
	beq _0208FE24
	mov r5, #0
	mov r6, #1
	cmp r3, #0
	bmi _0208FD2C
_0208FD18:
	add r5, r5, #1
	adds r2, r2, r2
	adcs r3, r3, r3
	bpl _0208FD18
	add r6, r6, r5
_0208FD2C:
	cmp r1, #0
	blt _0208FD4C
_0208FD34:
	cmp r6, #1
	beq _0208FD4C
	sub r6, r6, #1
	adds r0, r0, r0
	adcs r1, r1, r1
	bpl _0208FD34
_0208FD4C:
	mov r7, #0
	mov ip, #0
	mov fp, #0
	b _0208FD74
_0208FD5C:
	orr ip, ip, #1
	subs r6, r6, #1
	beq _0208FDCC
	adds r0, r0, r0
	adcs r1, r1, r1
	adcs r7, r7, r7
_0208FD74:
	subs r0, r0, r2
	sbcs r1, r1, r3
	sbcs r7, r7, #0
	adds ip, ip, ip
	adc fp, fp, fp
	cmp r7, #0
	bge _0208FD5C
_0208FD90:
	subs r6, r6, #1
	beq _0208FDC4
	adds r0, r0, r0
	adcs r1, r1, r1
	adc r7, r7, r7
	adds r0, r0, r2
	adcs r1, r1, r3
	adc r7, r7, #0
	adds ip, ip, ip
	adc fp, fp, fp
	cmp r7, #0
	bge _0208FD5C
	b _0208FD90
_0208FDC4:
	adds r0, r0, r2
	adc r1, r1, r3
_0208FDCC:
	ands r7, r4, #1
	moveq r0, ip
	moveq r1, fp
	beq _0208FE04
	subs r7, r5, #0x20
	movge r0, r1, lsr r7
	bge _0208FE28
	rsb r7, r5, #0x20
	mov r0, r0, lsr r5
	orr r0, r0, r1, lsl r7
	mov r1, r1, lsr r5
	b _0208FE04
_0208FDFC:
	mov r0, r1, lsr r7
	mov r1, #0
_0208FE04:
	cmp r4, #0
	blt _0208FE14
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
_0208FE14:
	rsbs r0, r0, #0
	rsc r1, r1, #0
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
_0208FE24:
	mov r0, #0
_0208FE28:
	mov r1, #0
	cmp r4, #0
	blt _0208FE14
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
	arm_func_end _ll_sdiv

	; Other names: _ull_div
	arm_func_start _ll_udiv
_ll_udiv: ; 0x0208FE3C
	stmdb sp!, {r4, r5, r6, r7, fp, ip, lr}
	mov r4, #0
	b _0208FE50
	arm_func_end _ll_udiv

	arm_func_start _ull_mod
_ull_mod: ; 0x0208FE48
	stmdb sp!, {r4, r5, r6, r7, fp, ip, lr}
	mov r4, #1
_0208FE50:
	orrs r5, r3, r2
	bne _0208FE60
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
_0208FE60:
	orrs r5, r1, r3
	bne _0208FD00
	mov r1, r2
	bl _u32_div_not_0_f
	cmp r4, #0
	movne r0, r1
	mov r1, #0
	ldmia sp!, {r4, r5, r6, r7, fp, ip, lr}
	bx lr
	arm_func_end _ull_mod

	; Other names: _ull_mul
