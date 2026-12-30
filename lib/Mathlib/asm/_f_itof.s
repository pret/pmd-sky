	.include "asm/macros.inc"
	.include "include/_f_itof.inc"

	.text

	arm_func_start _fflt
_fflt: ; 0x0208F6A4
	ands r2, r0, #0x80000000
	rsbmi r0, r0, #0
	cmp r0, #0
	.global __f_itof_common
__f_itof_common:
	bxeq lr
	clz r3, r0
	movs r0, r0, lsl r3
	rsb r3, r3, #0x9e
	ands r1, r0, #0xff
	add r0, r0, r0
	orr r0, r2, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bxeq lr
	tst r1, #0x80
	bxeq lr
	ands r3, r1, #0x7f
	andeqs r3, r0, #1
	addne r0, r0, #1
	bx lr
	arm_func_end _fflt

	; Other names: _f_utof
	arm_func_start _ffltu
_ffltu: ; 0x0208F6EC
	cmp r0, #0
	.global __f_utof_common
__f_utof_common:
	bxeq lr
	mov r3, #0x9e
	bmi _0208F708
	clz ip, r0
	movs r0, r0, lsl ip
	sub r3, r3, ip
_0208F708:
	ands r2, r0, #0xff
	add r0, r0, r0
	mov r0, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bxeq lr
	tst r2, #0x80
	bxeq lr
	ands r1, r2, #0x7f
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
	arm_func_end _ffltu

	; Other names: _f_mul
