	.include "asm/macros.inc"
	.include "include/MSL_Common_Embedded_e_pow.inc"

	.text

	arm_func_start __ieee754_pow
__ieee754_pow: ; 0x0208B404
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x80
	ldr r8, [sp, #0xb4]
	ldr r6, [sp, #0xac]
	ldr r0, [sp, #0xb0]
	bic sb, r8, #0x80000000
	orrs r1, sb, r0
	ldr r7, [sp, #0xa8]
	bic r4, r6, #0x80000000
	addeq sp, sp, #0x80
	moveq r0, #0
	ldreq r1, _0208B9B0 ; =0x3FF00000
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	addeq sp, sp, #0x10
	bxeq lr
	ldr r1, _0208B9B4 ; =0x7FF00000
	cmp r4, r1
	bgt _0208B474
	bne _0208B45C
	cmp r7, #0
	bne _0208B474
_0208B45C:
	ldr r1, _0208B9B4 ; =0x7FF00000
	cmp sb, r1
	bgt _0208B474
	bne _0208B498
	cmp r0, #0
	beq _0208B498
_0208B474:
	ldr r0, [sp, #0xa8]
	ldr r1, [sp, #0xac]
	ldr r2, [sp, #0xb0]
	ldr r3, [sp, #0xb4]
	bl _dadd
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B498:
	cmp r6, #0
	mov r5, #0
	bge _0208B500
	ldr r1, _0208B9B8 ; =0x43400000
	cmp sb, r1
	movge r5, #2
	bge _0208B500
	sub r1, r1, #0x3500000
	cmp sb, r1
	blt _0208B500
	ldr r1, _0208B9BC ; =0xFFFFFC01
	add r1, r1, sb, asr #20
	cmp r1, #0x14
	ble _0208B4E8
	rsb r2, r1, #0x34
	mov r1, r0, lsr r2
	cmp r0, r1, lsl r2
	andeq r1, r1, #1
	rsbeq r5, r1, #2
	b _0208B500
_0208B4E8:
	cmp r0, #0
	rsbeq r2, r1, #0x14
	moveq r1, sb, asr r2
	cmpeq sb, r1, lsl r2
	andeq r1, r1, #1
	rsbeq r5, r1, #2
_0208B500:
	cmp r0, #0
	bne _0208B65C
	ldr r1, _0208B9B4 ; =0x7FF00000
	cmp sb, r1
	bne _0208B5B4
	add r0, r4, #0x100000
	add r0, r0, #0xc0000000
	orrs r0, r0, r7
	bne _0208B548
	ldr r0, [sp, #0xb0]
	ldr r1, [sp, #0xb4]
	mov r2, r0
	mov r3, r1
	bl _dsub
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B548:
	sub r0, r1, #0x40000000
	cmp r4, r0
	blt _0208B578
	cmp r8, #0
	ldrge r0, [sp, #0xb0]
	ldrge r1, [sp, #0xb4]
	movlt r0, #0
	add sp, sp, #0x80
	movlt r1, r0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B578:
	cmp r8, #0
	mov r0, #0
	addge sp, sp, #0x80
	movge r1, r0
	ldmgeia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	addge sp, sp, #0x10
	bxge lr
	ldr r2, [sp, #0xb0]
	ldr r3, [sp, #0xb4]
	mov r1, r0
	bl _dsub
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B5B4:
	sub r0, r1, #0x40000000
	cmp sb, r0
	bne _0208B600
	cmp r8, #0
	ldrge r0, [sp, #0xa8]
	ldrge r1, [sp, #0xac]
	addge sp, sp, #0x80
	ldmgeia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	addge sp, sp, #0x10
	bxge lr
	ldr r2, [sp, #0xa8]
	ldr r3, [sp, #0xac]
	sub r1, r1, #0x40000000
	mov r0, #0
	bl _ddiv
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B600:
	cmp r8, #0x40000000
	bne _0208B62C
	ldr r0, [sp, #0xa8]
	ldr r1, [sp, #0xac]
	mov r2, r0
	mov r3, r1
	bl _dmul
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B62C:
	ldr r0, _0208B9C0 ; =0x3FE00000
	cmp r8, r0
	bne _0208B65C
	cmp r6, #0
	blt _0208B65C
	ldr r0, [sp, #0xa8]
	ldr r1, [sp, #0xac]
	bl _dsqrt
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B65C:
	ldr r0, [sp, #0xa8]
	ldr r1, [sp, #0xac]
	bl fabs
	str r0, [sp, #0x70]
	str r1, [sp, #0x74]
	cmp r7, #0
	bne _0208B760
	ldr r0, _0208B9B4 ; =0x7FF00000
	cmp r4, r0
	cmpne r4, #0
	subne r0, r0, #0x40000000
	cmpne r4, r0
	bne _0208B760
	ldr r2, [sp, #0x70]
	ldr r3, [sp, #0x74]
	str r2, [sp, #0x78]
	str r3, [sp, #0x7c]
	cmp r8, #0
	bge _0208B6BC
	ldr r1, _0208B9B0 ; =0x3FF00000
	mov r0, #0
	bl _ddiv
	str r0, [sp, #0x78]
	str r1, [sp, #0x7c]
_0208B6BC:
	cmp r6, #0
	bge _0208B748
	add r0, r4, #0x100000
	add r0, r0, #0xc0000000
	orrs r0, r0, r5
	bne _0208B724
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	mov r2, r0
	mov r3, r1
	bl _dsub
	mov r4, r0
	mov r5, r1
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	mov r2, r0
	mov r3, r1
	bl _dsub
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, r5
	bl _ddiv
	str r0, [sp, #0x78]
	str r1, [sp, #0x7c]
	b _0208B748
_0208B724:
	cmp r5, #1
	bne _0208B748
	mov r0, #0
	ldr r2, [sp, #0x78]
	ldr r3, [sp, #0x7c]
	mov r1, r0
	bl _dsub
	str r0, [sp, #0x78]
	str r1, [sp, #0x7c]
_0208B748:
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B760:
	mov r0, r6, asr #0x1f
	add r7, r0, #1
	orrs r0, r7, r5
	bne _0208B798
	ldr r0, _0208B9C4 ; =__float_nan
	ldr r1, _0208B9C8 ; =errno
	ldr r0, [r0]
	mov r2, #0x21
	str r2, [r1]
	bl _f2d
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B798:
	ldr r3, _0208B9CC ; =0x41E00000
	cmp sb, r3
	ble _0208BA9C
	add r0, r3, #0x2100000
	cmp sb, r0
	ble _0208B808
	ldr r1, _0208B9D0 ; =0x3FEFFFFF
	cmp r4, r1
	bgt _0208B7DC
	cmp r8, #0
	mov r0, #0
	addlt r1, r1, #0x40000001
	add sp, sp, #0x80
	movge r1, r0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B7DC:
	add r0, r1, #1
	cmp r4, r0
	blt _0208B808
	cmp r8, #0
	mov r0, #0
	addgt r1, r1, #0x40000001
	add sp, sp, #0x80
	movle r1, r0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B808:
	ldr r2, _0208B9D0 ; =0x3FEFFFFF
	cmp r4, r2
	bge _0208B834
	cmp r8, #0
	mov r0, #0
	addlt r1, r2, #0x40000001
	add sp, sp, #0x80
	movge r1, r0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B834:
	add r0, r2, #1
	cmp r4, r0
	ble _0208B860
	cmp r8, #0
	mov r0, #0
	addgt r1, r2, #0x40000001
	add sp, sp, #0x80
	movle r1, r0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208B860:
	ldr r0, [sp, #0xa8]
	ldr r1, [sp, #0xac]
	add r3, r2, #1
	mov r2, #0
	bl _dsub
	mov r2, r0
	mov r3, r1
	str r0, [sp, #0x50]
	str r1, [sp, #0x54]
	bl _dmul
	mov r6, r1
	mov r4, r0
	ldr r2, [sp, #0x50]
	ldr r3, [sp, #0x54]
	ldr r1, _0208B9D4 ; =0x3FD00000
	mov r0, #0
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208B9D8 ; =0x55555555
	sub r1, r0, #0x15800000
	bl _dsub
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, #0
	ldr r1, _0208B9C0 ; =0x3FE00000
	bl _dsub
	mov r2, r0
	mov r0, r4
	mov r3, r1
	mov r1, r6
	bl _dmul
	mov r6, r0
	mov r8, r1
	mov r0, #0x60000000
	ldr r1, _0208B9DC ; =0x3FF71547
	ldr r2, [sp, #0x50]
	ldr r3, [sp, #0x54]
	bl _dmul
	mov r4, r0
	mov sb, r1
	ldr r0, _0208B9E0 ; =0xF85DDF44
	ldr r1, _0208B9E4 ; =0x3E54AE0B
	ldr r2, [sp, #0x50]
	ldr r3, [sp, #0x54]
	bl _dmul
	mov fp, r0
	mov sl, r1
	ldr r0, _0208B9E8 ; =0x652B82FE
	ldr r1, _0208B9DC ; =0x3FF71547
	mov r2, r6
	mov r3, r8
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, fp
	mov r1, sl
	bl _dsub
	mov r6, r0
	mov r8, r1
	mov r0, r4
	mov r1, sb
	mov r2, r6
	mov r3, r8
	bl _dadd
	mov r2, r4
	mov r3, sb
	str r1, [sp, #0x5c]
	mov r0, #0
	str r0, [sp, #0x58]
	bl _dsub
	mov r2, r0
	mov r0, r6
	mov r3, r1
	mov r1, r8
	bl _dsub
	mov r4, r0
	mov r8, r1
	b _0208BFF8
	.align 2, 0
_0208B9B0: .word 0x3FF00000
_0208B9B4: .word 0x7FF00000
_0208B9B8: .word 0x43400000
_0208B9BC: .word 0xFFFFFC01
_0208B9C0: .word 0x3FE00000
_0208B9C4: .word __float_nan
_0208B9C8: .word errno
_0208B9CC: .word 0x41E00000
_0208B9D0: .word 0x3FEFFFFF
_0208B9D4: .word 0x3FD00000
_0208B9D8: .word 0x55555555
_0208B9DC: .word 0x3FF71547
_0208B9E0: .word 0xF85DDF44
_0208B9E4: .word 0x3E54AE0B
_0208B9E8: .word 0x652B82FE
_0208B9EC: .word 0x0003988E
_0208B9F0: .word 0x000BB67A
_0208B9F4: .word bp
_0208B9F8: .word 0x4A454EEF
_0208B9FC: .word 0x3FCA7E28
_0208BA00: .word 0x93C9DB65
_0208BA04: .word 0x3FCD864A
_0208BA08: .word 0xA91D4101
_0208BA0C: .word 0x3FD17460
_0208BA10: .word 0x518F264D
_0208BA14: .word 0x3FD55555
_0208BA18: .word 0xDB6FABFF
_0208BA1C: .word 0x3FDB6DB6
_0208BA20: .word 0x33333303
_0208BA24: .word 0x3FE33333
_0208BA28: .word 0x40080000
_0208BA2C: .word 0x3FEEC709
_0208BA30: .word 0x145B01F5
_0208BA34: .word 0xBE3E2FE0
_0208BA38: .word 0xDC3A03FD
_0208BA3C: .word dp_l
_0208BA40: .word dp_h
_0208BA44: .word 0x40900000
_0208BA48: .word 0x8800759C
_0208BA4C: .word 0x7E37E43C
_0208BA50: .word 0x3C971547
_0208BA54: .word 0x3F6F3400
_0208BA58: .word 0xC2F8F359
_0208BA5C: .word 0x01A56E1F
_0208BA60: .word 0x3FE62E43
_0208BA64: .word 0xFEFA39EF
_0208BA68: .word 0x3FE62E42
_0208BA6C: .word 0x0CA86C39
_0208BA70: .word 0xBE205C61
_0208BA74: .word 0x72BEA4D0
_0208BA78: .word 0x3E663769
_0208BA7C: .word 0xC5D26BF1
_0208BA80: .word 0xBEBBBD41
_0208BA84: .word 0xAF25DE2C
_0208BA88: .word 0x3F11566A
_0208BA8C: .word 0x16BEBD93
_0208BA90: .word 0xBF66C16C
_0208BA94: .word 0x5555553E
_0208BA98: .word 0x3FC55555
_0208BA9C:
	cmp r4, #0x100000
	mov r6, #0
	bge _0208BACC
	ldr r0, [sp, #0x70]
	ldr r1, [sp, #0x74]
	mov r2, r6
	add r3, r3, #0x1600000
	bl _dmul
	mov r4, r1
	str r0, [sp, #0x70]
	str r4, [sp, #0x74]
	sub r6, r6, #0x35
_0208BACC:
	ldr r0, _0208B9BC ; =0xFFFFFC01
	ldr r1, _0208B9EC ; =0x0003988E
	and r2, r4, r0, lsr #12
	add r0, r0, r4, asr #20
	orr sb, r2, #0xff00000
	cmp r2, r1
	add r6, r6, r0
	orr sb, sb, #0x30000000
	movle r8, #0
	ble _0208BB0C
	ldr r0, _0208B9F0 ; =0x000BB67A
	cmp r2, r0
	movlt r8, #1
	addge r6, r6, #1
	subge sb, sb, #0x100000
	movge r8, #0
_0208BB0C:
	ldr r2, _0208B9F4 ; =bp
	ldr r0, [sp, #0x70]
	add r1, r2, r8, lsl #3
	ldr r3, [r1, #4]
	ldr r2, [r2, r8, lsl #3]
	mov r1, sb
	str sb, [sp, #0x74]
	bl _dsub
	ldr r2, _0208B9F4 ; =bp
	mov sl, r0
	add r3, r2, r8, lsl #3
	mov r4, r1
	ldr r0, [sp, #0x70]
	ldr r2, [r2, r8, lsl #3]
	ldr r3, [r3, #4]
	mov r1, sb
	bl _dadd
	mov r3, r1
	mov r2, r0
	ldr r1, _0208B9B0 ; =0x3FF00000
	mov r0, #0
	bl _ddiv
	str r1, [sp, #0x24]
	mov fp, r0
	ldr r3, [sp, #0x24]
	mov r0, sl
	mov r1, r4
	mov r2, fp
	bl _dmul
	mov r2, sb, asr #1
	orr r2, r2, #0x20000000
	mov sb, r1
	add r2, r2, #0x80000
	add r1, r2, r8, lsl #18
	ldr r2, _0208B9F4 ; =bp
	str r0, [sp, #0x28]
	add r3, r2, r8, lsl #3
	mov r0, #0
	ldr r2, [r2, r8, lsl #3]
	ldr r3, [r3, #4]
	str sb, [sp, #0x4c]
	str r1, [sp, #0x44]
	str r0, [sp, #0x48]
	str r0, [sp, #0x40]
	bl _dsub
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x70]
	ldr r1, [sp, #0x74]
	bl _dsub
	str r0, [sp, #0x2c]
	str r1, [sp, #0x1c]
	ldr r0, [sp, #0x48]
	ldr r2, [sp, #0x40]
	ldr r3, [sp, #0x44]
	mov r1, sb
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, sl
	mov r1, r4
	bl _dsub
	mov sl, r0
	mov r4, r1
	ldr r2, [sp, #0x2c]
	ldr r3, [sp, #0x1c]
	ldr r0, [sp, #0x48]
	mov r1, sb
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, sl
	mov r1, r4
	bl _dsub
	mov r3, r1
	mov r2, r0
	ldr r1, [sp, #0x24]
	mov r0, fp
	bl _dmul
	str r0, [sp, #0x30]
	ldr r0, [sp, #0x28]
	str r1, [sp, #0x14]
	mov r1, sb
	mov r2, r0
	mov r3, sb
	bl _dmul
	mov r4, r0
	mov sl, r1
	mov r2, r4
	mov r3, sl
	bl _dmul
	str r0, [sp, #0x34]
	mov fp, r1
	ldr r0, _0208B9F8 ; =0x4A454EEF
	ldr r1, _0208B9FC ; =0x3FCA7E28
	mov r2, r4
	mov r3, sl
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA00 ; =0x93C9DB65
	ldr r1, _0208BA04 ; =0x3FCD864A
	bl _dadd
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA08 ; =0xA91D4101
	ldr r1, _0208BA0C ; =0x3FD17460
	bl _dadd
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA10 ; =0x518F264D
	ldr r1, _0208BA14 ; =0x3FD55555
	bl _dadd
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA18 ; =0xDB6FABFF
	ldr r1, _0208BA1C ; =0x3FDB6DB6
	bl _dadd
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA20 ; =0x33333303
	ldr r1, _0208BA24 ; =0x3FE33333
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x34]
	mov r1, fp
	bl _dmul
	mov r4, r0
	mov sl, r1
	ldr r0, [sp, #0x48]
	ldr r2, [sp, #0x28]
	mov r1, sb
	mov r3, sb
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x30]
	ldr r1, [sp, #0x14]
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dadd
	mov r4, r0
	ldr r0, [sp, #0x48]
	mov sl, r1
	mov r1, sb
	mov r2, r0
	mov r3, r1
	bl _dmul
	str r1, [sp, #0xc]
	mov fp, r0
	ldr r1, _0208BA28 ; =0x40080000
	ldr r3, [sp, #0xc]
	mov r0, #0
	mov r2, fp
	bl _dadd
	mov r2, r4
	mov r3, sl
	bl _dadd
	mov r0, #0
	ldr r3, _0208BA28 ; =0x40080000
	mov r2, r0
	str r1, [sp, #0x44]
	str r0, [sp, #0x40]
	bl _dsub
	ldr r3, [sp, #0xc]
	mov r2, fp
	bl _dsub
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dsub
	str r0, [sp, #0x38]
	str r1, [sp, #4]
	ldr r0, [sp, #0x48]
	ldr r2, [sp, #0x40]
	ldr r3, [sp, #0x44]
	mov r1, sb
	bl _dmul
	mov r4, r0
	mov sl, r1
	ldr r0, [sp, #0x30]
	ldr r1, [sp, #0x14]
	ldr r2, [sp, #0x40]
	ldr r3, [sp, #0x44]
	bl _dmul
	str r0, [sp, #0x3c]
	mov fp, r1
	ldr r0, [sp, #0x38]
	ldr r1, [sp, #4]
	ldr r2, [sp, #0x28]
	mov r3, sb
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x3c]
	mov r1, fp
	bl _dadd
	mov sb, r0
	mov fp, r1
	mov r0, r4
	mov r1, sl
	mov r2, sb
	mov r3, fp
	bl _dadd
	mov r0, #0
	mov r2, r4
	mov r3, sl
	str r1, [sp, #0x6c]
	str r0, [sp, #0x68]
	bl _dsub
	mov r2, r0
	mov r3, r1
	mov r0, sb
	mov r1, fp
	bl _dsub
	mov sl, r1
	mov fp, r0
	ldr r1, _0208BA2C ; =0x3FEEC709
	ldr r2, [sp, #0x68]
	ldr r3, [sp, #0x6c]
	mov r0, #0xe0000000
	bl _dmul
	mov r4, r0
	mov sb, r1
	ldr r0, _0208BA30 ; =0x145B01F5
	ldr r1, _0208BA34 ; =0xBE3E2FE0
	ldr r2, [sp, #0x68]
	ldr r3, [sp, #0x6c]
	bl _dmul
	mov r2, fp
	mov r3, sl
	mov fp, r0
	mov sl, r1
	ldr r0, _0208BA38 ; =0xDC3A03FD
	ldr r1, _0208BA2C ; =0x3FEEC709
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, fp
	mov r1, sl
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA3C ; =dp_l
	add r1, r0, r8, lsl #3
	ldr r0, [r0, r8, lsl #3]
	ldr r1, [r1, #4]
	bl _dadd
	mov fp, r0
	mov sl, r1
	mov r0, r6
	bl _dflt
	str r0, [sp, #0x50]
	str r1, [sp, #0x54]
	mov r0, r4
	mov r1, sb
	mov r2, fp
	mov r3, sl
	bl _dadd
	ldr r2, _0208BA40 ; =dp_h
	add r3, r2, r8, lsl #3
	ldr r2, [r2, r8, lsl #3]
	ldr r3, [r3, #4]
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	bl _dadd
	str r1, [sp, #0x5c]
	mov r0, #0
	str r0, [sp, #0x58]
	ldr r2, [sp, #0x50]
	ldr r3, [sp, #0x54]
	bl _dsub
	ldr r2, _0208BA40 ; =dp_h
	add r3, r2, r8, lsl #3
	ldr r2, [r2, r8, lsl #3]
	ldr r3, [r3, #4]
	bl _dsub
	mov r2, r4
	mov r3, sb
	bl _dsub
	mov r2, r0
	mov r0, fp
	mov r3, r1
	mov r1, sl
	bl _dsub
	mov r4, r0
	mov r8, r1
_0208BFF8:
	sub r0, r5, #1
	ldr r1, [sp, #0xb4]
	orrs r0, r7, r0
	ldr r5, _0208B9B0 ; =0x3FF00000
	mov r2, #0
	ldr r0, [sp, #0xb0]
	mov r3, r1
	mov r6, #0
	subeq r5, r5, #0x80000000
	str r1, [sp, #0x64]
	str r2, [sp, #0x60]
	bl _dsub
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x58]
	ldr r1, [sp, #0x5c]
	bl _dmul
	mov r7, r0
	mov sb, r1
	ldr r0, [sp, #0xb0]
	ldr r1, [sp, #0xb4]
	mov r2, r4
	mov r3, r8
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, r7
	mov r1, sb
	bl _dadd
	mov r7, r0
	mov r8, r1
	ldr r0, [sp, #0x60]
	ldr r1, [sp, #0x64]
	ldr r2, [sp, #0x58]
	ldr r3, [sp, #0x5c]
	bl _dmul
	mov r2, r0
	mov r3, r1
	mov r0, r7
	mov r1, r8
	str r2, [sp, #0x68]
	str r3, [sp, #0x6c]
	bl _dadd
	mov sb, r1
	ldr r2, _0208BA44 ; =0x40900000
	str r0, [sp, #0x78]
	str sb, [sp, #0x7c]
	cmp sb, r2
	blt _0208C184
	add r1, sb, #0xf700000
	add r1, r1, #0xb0000000
	orrs r0, r1, r0
	beq _0208C104
	ldr r0, _0208BA48 ; =0x8800759C
	ldr r1, _0208BA4C ; =0x7E37E43C
	mov r2, r6
	mov r3, r5
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA48 ; =0x8800759C
	ldr r1, _0208BA4C ; =0x7E37E43C
	bl _dmul
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208C104:
	ldr r0, _0208B9E8 ; =0x652B82FE
	ldr r1, _0208BA50 ; =0x3C971547
	mov r2, r7
	mov r3, r8
	bl _dadd
	mov r4, r0
	mov sl, r1
	ldr r0, [sp, #0x78]
	ldr r2, [sp, #0x68]
	ldr r3, [sp, #0x6c]
	mov r1, sb
	bl _dsub
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sl
	bl _dgr
	bls _0208C238
	ldr r0, _0208BA48 ; =0x8800759C
	ldr r1, _0208BA4C ; =0x7E37E43C
	mov r2, r6
	mov r3, r5
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA48 ; =0x8800759C
	ldr r1, _0208BA4C ; =0x7E37E43C
	bl _dmul
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208C184:
	bic r3, sb, #0x80000000
	add r2, r2, #0xcc00
	cmp r3, r2
	blt _0208C238
	ldr r2, _0208BA54 ; =0x3F6F3400
	add r2, sb, r2
	orrs r2, r2, r0
	beq _0208C1DC
	ldr r0, _0208BA58 ; =0xC2F8F359
	ldr r1, _0208BA5C ; =0x01A56E1F
	mov r2, r6
	mov r3, r5
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA58 ; =0xC2F8F359
	ldr r1, _0208BA5C ; =0x01A56E1F
	bl _dmul
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208C1DC:
	ldr r2, [sp, #0x68]
	ldr r3, [sp, #0x6c]
	bl _dsub
	mov r2, r0
	mov r3, r1
	mov r0, r7
	mov r1, r8
	bl _dleq
	bhi _0208C238
	ldr r0, _0208BA58 ; =0xC2F8F359
	ldr r1, _0208BA5C ; =0x01A56E1F
	mov r2, r6
	mov r3, r5
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA58 ; =0xC2F8F359
	ldr r1, _0208BA5C ; =0x01A56E1F
	bl _dmul
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_0208C238:
	ldr r0, _0208B9BC ; =0xFFFFFC01
	bic r3, sb, #0x80000000
	ldr r1, _0208B9C0 ; =0x3FE00000
	add r2, r0, r3, asr #20
	cmp r3, r1
	mov r4, #0
	ble _0208C2B4
	mov r1, #0x100000
	add r2, r2, #1
	add r2, sb, r1, asr r2
	bic r3, r2, #0x80000000
	add r0, r0, r3, asr #20
	sub r3, r1, #1
	mvn r3, r3, asr r0
	sub r1, r1, #1
	and r1, r2, r1
	and r2, r2, r3
	str r2, [sp, #0x54]
	str r4, [sp, #0x50]
	orr r1, r1, #0x100000
	rsb r0, r0, #0x14
	mov r4, r1, asr r0
	cmp sb, #0
	ldr r0, [sp, #0x68]
	ldr r1, [sp, #0x6c]
	ldr r2, [sp, #0x50]
	ldr r3, [sp, #0x54]
	rsblt r4, r4, #0
	bl _dsub
	str r0, [sp, #0x68]
	str r1, [sp, #0x6c]
_0208C2B4:
	ldr r2, [sp, #0x68]
	ldr r3, [sp, #0x6c]
	mov r0, r7
	mov r1, r8
	bl _dadd
	mov r3, r1
	mov r0, #0
	ldr r1, _0208BA60 ; =0x3FE62E43
	mov r2, r0
	str r3, [sp, #0x54]
	str r0, [sp, #0x50]
	bl _dmul
	mov sb, r0
	mov sl, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	ldr r2, [sp, #0x68]
	ldr r3, [sp, #0x6c]
	bl _dsub
	mov r2, r0
	mov r0, r7
	mov r3, r1
	mov r1, r8
	bl _dsub
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA64 ; =0xFEFA39EF
	ldr r1, _0208BA68 ; =0x3FE62E42
	bl _dmul
	mov r7, r0
	mov r8, r1
	ldr r0, _0208BA6C ; =0x0CA86C39
	ldr r1, _0208BA70 ; =0xBE205C61
	ldr r2, [sp, #0x50]
	ldr r3, [sp, #0x54]
	bl _dmul
	mov r2, r0
	mov r0, r7
	mov r3, r1
	mov r1, r8
	bl _dadd
	mov r7, r0
	mov r8, r1
	mov r0, sb
	mov r1, sl
	mov r2, r7
	mov r3, r8
	bl _dadd
	mov r2, sb
	mov r3, sl
	str r0, [sp, #0x78]
	str r1, [sp, #0x7c]
	bl _dsub
	mov r2, r0
	mov r3, r1
	mov r0, r7
	mov r1, r8
	bl _dsub
	mov r8, r0
	mov sb, r1
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	mov r2, r0
	mov r3, r1
	bl _dmul
	mov r2, r0
	str r2, [sp, #0x50]
	mov r3, r1
	str r3, [sp, #0x54]
	ldr r0, _0208BA74 ; =0x72BEA4D0
	ldr r1, _0208BA78 ; =0x3E663769
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA7C ; =0xC5D26BF1
	ldr r1, _0208BA80 ; =0xBEBBBD41
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA84 ; =0xAF25DE2C
	ldr r1, _0208BA88 ; =0x3F11566A
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA8C ; =0x16BEBD93
	ldr r1, _0208BA90 ; =0xBF66C16C
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, _0208BA94 ; =0x5555553E
	ldr r1, _0208BA98 ; =0x3FC55555
	bl _dadd
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x50]
	ldr r1, [sp, #0x54]
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	bl _dsub
	mov r2, r0
	str r2, [sp, #0x58]
	mov r3, r1
	str r3, [sp, #0x5c]
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	bl _dmul
	mov r7, r0
	mov sl, r1
	ldr r0, [sp, #0x58]
	ldr r1, [sp, #0x5c]
	mov r2, #0
	mov r3, #0x40000000
	bl _dsub
	mov r2, r0
	mov r0, r7
	mov r3, r1
	mov r1, sl
	bl _ddiv
	mov r7, r0
	mov sl, r1
	ldr r0, [sp, #0x78]
	ldr r1, [sp, #0x7c]
	mov r2, r8
	mov r3, sb
	bl _dmul
	mov r2, r0
	mov r0, r8
	mov r3, r1
	mov r1, sb
	bl _dadd
	mov r2, r0
	mov r0, r7
	mov r3, r1
	mov r1, sl
	bl _dsub
	ldr r2, [sp, #0x78]
	ldr r3, [sp, #0x7c]
	bl _dsub
	mov r3, r1
	mov r2, r0
	ldr r1, _0208B9B0 ; =0x3FF00000
	mov r0, #0
	bl _dsub
	add r3, r1, r4, lsl #20
	mov r2, r3, asr #0x14
	str r0, [sp, #0x78]
	cmp r2, #0
	str r1, [sp, #0x7c]
	addgt r0, sp, #0x78
	strgt r3, [r0, #4]
	bgt _0208C568
	mov r2, r4
	bl scalbn
	str r0, [sp, #0x78]
	str r1, [sp, #0x7c]
_0208C568:
	ldr r2, [sp, #0x78]
	ldr r3, [sp, #0x7c]
	mov r0, r6
	mov r1, r5
	bl _dmul
	add sp, sp, #0x80
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end __ieee754_pow
	.section .exception,4,1,2
_020908E4:
	.byte 0x20, 0xFF, 0x01, 0xB8, 0x00
	.previous
	exception __ieee754_pow, 0x1188, _020908E4

	.rodata
dp_h:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x03, 0xB8, 0xE2, 0x3F
bp:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0xF0, 0x3F, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xF8, 0x3F
dp_l:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x06, 0xD0, 0xCF, 0x43, 0xEB, 0xFD, 0x4C, 0x3E
