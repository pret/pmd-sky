	.include "asm/macros.inc"
	.include "include/_f_ftod.inc"

	.text

	arm_func_start _f2d
_f2d: ; 0x0208F5EC
	and r2, r0, #0x80000000
	mov ip, r0, lsr #0x17
	mov r3, r0, lsl #9
	ands ip, ip, #0xff
	beq _0208F61C
	cmp ip, #0xff
	beq _0208F648
_0208F608:
	add ip, ip, #0x380
	mov r0, r3, lsl #0x14
	orr r1, r2, r3, lsr #12
	orr r1, r1, ip, lsl #20
	bx lr
_0208F61C:
	cmp r3, #0
	bne _0208F630
	mov r1, r2
	mov r0, #0
	bx lr
_0208F630:
	mov r3, r3, lsr #1
	clz ip, r3
	movs r3, r3, lsl ip
	rsb ip, ip, #1
	add r3, r3, r3
	b _0208F608
_0208F648:
	cmp r3, #0
	bhi _0208F660
	ldr r1, _0208F66C ; =0x7FF00000
	orr r1, r1, r2
	mov r0, #0
	bx lr
_0208F660:
	mvn r0, #0
	bic r1, r0, #0x80000000
	bx lr
	.align 2, 0
_0208F66C: .word 0x7FF00000
	arm_func_end _f2d

	; Other names: _f_ftoi
