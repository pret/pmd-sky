	.include "asm/macros.inc"
	.include "include/_f_sub.inc"

	.text

	arm_func_start _frsb
_frsb: ; 0x0208F9F8
	.byte 0x01, 0x00, 0x20, 0xE0, 0x01, 0x10, 0x20, 0xE0
	.byte 0x01, 0x00, 0x20, 0xE0
	arm_func_end _frsb

	; Other names: _f_sub
	arm_func_start _fsub
_fsub: ; 0x0208FA04
	eors r2, r0, r1
	eormi r1, r1, #0x80000000
	bmi __fadd_start
	.global __fsub_start
__fsub_start:
	subs ip, r0, r1
	eorlo ip, ip, #0x80000000
	sublo r0, r0, ip
	addlo r1, r1, ip
	mov r2, #0x80000000
	mov r3, r0, lsr #0x17
	orr r0, r2, r0, lsl #8
	ands ip, r3, #0xff
	cmpne ip, #0xff
	beq _0208FB2C
	mov ip, r1, lsr #0x17
	orr r1, r2, r1, lsl #8
	ands r2, ip, #0xff
	beq _0208FB6C
_0208FA48:
	subs ip, r3, ip
	beq _0208FA90
	rsb r2, ip, #0x20
	movs r2, r1, lsl r2
	mov r1, r1, lsr ip
	orrne r1, r1, #1
	subs r0, r0, r1
	bpl _0208FAD4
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
_0208FA90:
	subs r0, r0, r1
	beq _0208FC38
	mov r2, r3, lsl #0x17
	and r2, r2, #0x80000000
	bic r3, r3, #0x100
	clz ip, r0
	movs r0, r0, lsl ip
	sub r3, r3, ip
	cmp r3, #0
	bgt _0208FAC4
	rsb r3, r3, #9
	orr r0, r2, r0, lsr r3
	bx lr
_0208FAC4:
	add r0, r0, r0
	orr r0, r2, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bx lr
_0208FAD4:
	mov r2, r3, lsl #0x17
	and r2, r2, #0x80000000
	bic r3, r3, #0x100
	clz ip, r0
	movs r0, r0, lsl ip
	sub r3, r3, ip
	cmp r3, #0
	bgt _0208FB00
	rsb r3, r3, #9
	orr r0, r2, r0, lsr r3
	bx lr
_0208FB00:
	ands r1, r0, #0xff
	add r0, r0, r0
	orr r0, r2, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bxeq lr
	tst r1, #0x80
	bxeq lr
	ands r1, r1, #0x7f
	andeqs r1, r0, #1
	addne r0, r0, #1
	bx lr
_0208FB2C:
	cmp r3, #0x100
	movge r2, #0x80000000
	movlt r2, #0
	ands r3, r3, #0xff
	beq _0208FB94
	movs r0, r0, lsl #1
	bne _0208FC6C
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #9
	ands ip, ip, #0xff
	beq _0208FC60
	cmp ip, #0xff
	blt _0208FC60
	cmp r1, #0
	beq _0208FC74
	b _0208FC6C
_0208FB6C:
	cmp ip, #0x100
	movge r2, #0x80000000
	movlt r2, #0
	and r3, r3, #0xff
	ands ip, ip, #0xff
	beq _0208FBFC
_0208FB84:
	eor r2, r2, #0x80000000
	movs r1, r1, lsl #1
	bne _0208FC6C
	b _0208FC60
_0208FB94:
	movs r0, r0, lsl #1
	beq _0208FBCC
	mov r0, r0, lsr #1
	mov r3, #1
	mov ip, r1, lsr #0x17
	mov r1, r1, lsl #8
	ands ip, ip, #0xff
	beq _0208FBFC
	cmp ip, #0xff
	beq _0208FB84
	orr r1, r1, #0x80000000
	orr r3, r3, r2, lsr #23
	orr ip, ip, r2, lsr #23
	b _0208FA48
_0208FBCC:
	mov r3, r1, lsr #0x17
	mov r0, r1, lsl #9
	ands r2, r3, #0xff
	beq _0208FBF0
	cmp r2, #0xff
	blt _0208FC18
	cmp r0, #0
	bne _0208FC58
	b _0208FC60
_0208FBF0:
	cmp r0, #0
	beq _0208FC38
	b _0208FC18
_0208FBFC:
	movs r1, r1, lsl #1
	beq _0208FC20
	mov r1, r1, lsr #1
	mov ip, #1
	orr ip, ip, r2, lsr #23
	orr r3, r3, r2, lsr #23
	b _0208FA48
_0208FC18:
	mov r0, r1
	bx lr
_0208FC20:
	cmp r0, #0
	subges r3, r3, #1
	add r0, r0, r0
	orr r0, r2, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bx lr
_0208FC38:
	mov r0, #0
	bx lr
_0208FC40:
	cmp r0, #0
	subges r3, r3, #1
	add r0, r0, r0
	mov r0, r0, lsr #9
	orr r0, r0, r3, lsl #23
	bx lr
_0208FC58:
	mvn r0, #0x80000000
	bx lr
_0208FC60:
	mov r0, #0xff000000
	orr r0, r2, r0, lsr #1
	bx lr
_0208FC6C:
	mvn r0, #0x80000000
	bx lr
_0208FC74:
	mvn r0, #0x80000000
	bx lr
	arm_func_end _fsub
