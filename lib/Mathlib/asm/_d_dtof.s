	.include "asm/macros.inc"
	.include "include/_d_dtof.inc"

	.text

	arm_func_start _d2f
_d2f: ; 0x0208E1E0
	and r2, r1, #0x80000000
	mov ip, r1, lsr #0x14
	bics ip, ip, #0x800
	beq _0208E258
	mov r3, ip, lsl #0x15
	cmn r3, #0x200000
	bhs _0208E23C
	subs ip, ip, #0x380
	bls _0208E268
	cmp ip, #0xff
	bge _0208E2D8
	mov r1, r1, lsl #0xc
	orr r3, r2, r1, lsr #9
	orr r3, r3, r0, lsr #29
	movs r1, r0, lsl #3
	orr r0, r3, ip, lsl #23
	bxeq lr
	tst r1, #0x80000000
	bxeq lr
	movs r1, r1, lsl #1
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
_0208E23C:
	orrs r3, r0, r1, lsl #12
	bne _0208E250
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
_0208E250:
	mvn r0, #0x80000000
	bx lr
_0208E258:
	orrs r3, r0, r1, lsl #12
	bne __f_underflow
	.global __f_result_zero
__f_result_zero:
	mov r0, r2
	bx lr
_0208E268:
	cmn ip, #0x17
	beq _0208E2BC
	bmi __f_underflow
	mov r1, r1, lsl #0xb
	orr r1, r1, #0x80000000
	mov r3, r1, lsr #8
	orr r3, r3, r0, lsr #29
	rsb ip, ip, #1
	movs r1, r0, lsl #3
	orr r0, r2, r3, lsr ip
	rsb ip, ip, #0x20
	mov r3, r3, lsl ip
	orrne r3, r3, #1
	movs r1, r3
	bxeq lr
	tst r1, #0x80000000
	bxeq lr
	movs r1, r1, lsl #1
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
_0208E2BC:
	orr r0, r0, r1, lsl #12
	.global __f_very_tiny_result
__f_very_tiny_result:
	movs r1, r0
	mov r0, r2
	addne r0, r0, #1
	bx lr
	.global __f_underflow
__f_underflow:
	mov r0, r2
	bx lr
_0208E2D8:
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
	arm_func_end _d2f

	; Other names: _d_dtoull
