	.include "asm/macros.inc"
	.include "include/_f_mul.inc"

	.text

	arm_func_start _fmul
_fmul: ; 0x0208F734
	eor r2, r0, r1
	and r2, r2, #0x80000000
	mov ip, #0xff
	ands r3, ip, r0, lsr #23
	mov r0, r0, lsl #8
	cmpne r3, #0xff
	beq _0208F7B0
	orr r0, r0, #0x80000000
	ands ip, ip, r1, lsr #23
	mov r1, r1, lsl #8
	cmpne ip, #0xff
	beq _0208F7F0
	orr r1, r1, #0x80000000
_0208F768:
	add ip, r3, ip
	umull r1, r3, r0, r1
	movs r0, r3
	addpl r0, r0, r0
	subpl ip, ip, #1
	subs ip, ip, #0x7f
	bmi _0208F87C
	cmp ip, #0xfe
	bge _0208F8E8
	ands r3, r0, #0xff
	orr r0, r2, r0, lsr #8
	add r0, r0, ip, lsl #23
	tst r3, #0x80
	bxeq lr
	orrs r1, r1, r3, lsl #25
	andeqs r3, r0, #1
	addne r0, r0, #1
	bx lr
_0208F7B0:
	cmp r3, #0
	beq _0208F804
	movs r0, r0, lsl #1
	bne __f_result_x_NaN
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #9
	ands ip, ip, #0xff
	beq _0208F7E4
	cmp ip, #0xff
	blt __f_result_INF
	cmp r1, #0
	beq __f_result_INF
	b __f_result_x_NaN
_0208F7E4:
	cmp r1, #0
	beq __f_result_invalid
	b __f_result_INF
_0208F7F0:
	cmp ip, #0
	beq _0208F860
_0208F7F8:
	movs r1, r1, lsl #1
	bne __f_result_x_NaN
	b __f_result_INF
_0208F804:
	movs r0, r0, lsl #1
	beq _0208F83C
	mov r0, r0, lsr #1
	clz r3, r0
	movs r0, r0, lsl r3
	rsb r3, r3, #1
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #8
	ands ip, ip, #0xff
	beq _0208F860
	cmp ip, #0xff
	beq _0208F7F8
	orr r1, r1, #0x80000000
	b _0208F768
_0208F83C:
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #9
	ands ip, ip, #0xff
	beq _0208F90C
	cmp ip, #0xff
	blt _0208F90C
	cmp r1, #0
	beq __f_result_invalid
	b __f_result_x_NaN
_0208F860:
	movs r1, r1, lsl #1
	beq _0208F90C
	mov r1, r1, lsr #1
	clz ip, r1
	movs r1, r1, lsl ip
	rsb ip, ip, #1
	b _0208F768
_0208F87C:
	cmn ip, #0x18
	beq _0208F8C4
	bmi _0208F904
	cmp r1, #0
	orrne r0, r0, #1
	mov r3, r0
	mov r0, r0, lsr #8
	rsb ip, ip, #0
	orr r0, r2, r0, lsr ip
	rsb ip, ip, #0x18
	movs r1, r3, lsl ip
	bxeq lr
	tst r1, #0x80000000
	bxeq lr
	movs r1, r1, lsl #1
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
_0208F8C4:
	mov r0, r0, lsl #1
	b _0208F8F4
	.global __f_result_INF
__f_result_INF:
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
	.global __f_result_x_NaN
__f_result_x_NaN:
	mvn r0, #0x80000000
	bx lr
	.global __f_result_invalid
__f_result_invalid:
	mvn r0, #0x80000000
	bx lr
_0208F8E8:
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
_0208F8F4:
	movs r1, r0
	mov r0, r2
	addne r0, r0, #1
	bx lr
_0208F904:
	mov r0, r2
	bx lr
_0208F90C:
	mov r0, r2
	bx lr
	arm_func_end _fmul
