	.include "asm/macros.inc"
	.include "include/MSL_Common_ansi_fp.inc"

	.text

	arm_local_func_start __must_round
__must_round: ; 0x0208C8E8
	add r3, r0, #5
	ldrb r2, [r3, r1]
	add ip, r3, r1
	cmp r2, #5
	movhi r0, #1
	bxhi lr
	mvnlo r0, #0
	bxlo lr
	ldrb r2, [r0, #4]
	add ip, ip, #1
	add r3, r3, r2
	cmp ip, r3
	bhs _0208C938
_0208C91C:
	ldrb r2, [ip]
	cmp r2, #0
	movne r0, #1
	bxne lr
	add ip, ip, #1
	cmp ip, r3
	blo _0208C91C
_0208C938:
	sub r1, r1, #1
	add r0, r0, r1
	ldrb r0, [r0, #5]
	tst r0, #1
	movne r0, #1
	mvneq r0, #0
	bx lr
	arm_func_end __must_round

	arm_local_func_start __dorounddecup
__dorounddecup: ; 0x0208C954
	add r3, r0, #5
	add r1, r3, r1
	sub ip, r1, #1
	mov r1, #0
_0208C964:
	ldrb r2, [ip]
	cmp r2, #9
	addlo r0, r2, #1
	strlob r0, [ip]
	bxlo lr
	cmp ip, r3
	bne _0208C998
	mov r1, #1
	strb r1, [ip]
	ldrsh r1, [r0, #2]
	add r1, r1, #1
	strh r1, [r0, #2]
	bx lr
_0208C998:
	strb r1, [ip], #-1
	b _0208C964
_0208C9A0:
	bx lr
	arm_func_end __dorounddecup

	arm_local_func_start __rounddec
__rounddec: ; 0x0208C9A4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	cmp r4, #0
	ldmleia sp!, {r3, r4, r5, pc}
	ldrb r2, [r5, #4]
	cmp r4, r2
	ldmgeia sp!, {r3, r4, r5, pc}
	bl __must_round
	strb r4, [r5, #4]
	cmp r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	bl __dorounddecup
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end __rounddec
	exception __rounddec, 0x0041, 0x00200300

	arm_local_func_start __ull2dec
__ull2dec: ; 0x0208C9E4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov r0, #0
	mov r8, r2
	strb r0, [sl]
	mov sb, r1
	cmp r8, #0
	strb r0, [sl, #4]
	cmpeq sb, #0
	beq _0208CA70
	mov r6, #0xa
	mov fp, r0
	mov r5, r0
	mov r4, r0
_0208CA1C:
	ldrb r1, [sl, #4]
	mov r0, sb
	mov r2, r6
	add r3, r1, #1
	mov r7, r1
	strb r3, [sl, #4]
	mov r1, r8
	mov r3, fp
	bl _ull_mod
	add r1, sl, r7
	strb r0, [r1, #5]
	mov r0, sb
	mov r1, r8
	mov r2, #0xa
	mov r3, #0
	bl _ll_udiv
	mov r8, r1
	mov sb, r0
	cmp r8, r5
	cmpeq sb, r4
	bne _0208CA1C
_0208CA70:
	ldrb r0, [sl, #4]
	add r2, sl, #5
	add r0, r2, r0
	sub r3, r0, #1
	cmp r2, r3
	bhs _0208CAA0
_0208CA88:
	ldrb r0, [r3]
	ldrb r1, [r2]
	strb r0, [r2], #1
	strb r1, [r3], #-1
	cmp r2, r3
	blo _0208CA88
_0208CAA0:
	ldrb r0, [sl, #4]
	sub r0, r0, #1
	strh r0, [sl, #2]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end __ull2dec
	exception __ull2dec, 0x00CD, 0x0050FF00

	arm_local_func_start __timesdec
__timesdec: ; 0x0208CAB0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x40
	ldrb r6, [r1, #4]
	ldrb r5, [r2, #4]
	mov r4, #0
	add r3, sp, #0
	add r5, r6, r5
	sub r5, r5, #1
	add r3, r3, r5
	add r6, r3, #1
	mov r7, r6
	strb r4, [r0]
	cmp r5, #0
	ble _0208CB78
	add lr, r1, #5
	add fp, r2, #5
_0208CAF0:
	ldrb r3, [r2, #4]
	sub sl, r3, #1
	sub r3, r5, sl
	subs sb, r3, #1
	ldrb r3, [r1, #4]
	movmi sb, #0
	submi sl, r5, #1
	add r8, sl, #1
	sub r3, r3, sb
	cmp r8, r3
	movgt r8, r3
	add sl, fp, sl
	add sb, lr, sb
	cmp r8, #0
	ble _0208CB44
_0208CB2C:
	ldrb ip, [sb], #1
	ldrb r3, [sl], #-1
	sub r8, r8, #1
	cmp r8, #0
	mla r4, ip, r3, r4
	bgt _0208CB2C
_0208CB44:
	ldr r3, _0208CC30 ; =0xCCCCCCCD
	sub r5, r5, #1
	umull r8, sb, r4, r3
	mov sb, sb, lsr #3
	cmp r5, #0
	mov sl, #0xa
	umull r8, sb, sl, sb
	sub sb, r4, r8
	strb sb, [r6, #-1]!
	mov r8, r4
	umull r3, r4, r8, r3
	mov r4, r4, lsr #3
	bgt _0208CAF0
_0208CB78:
	ldrsh r3, [r1, #2]
	ldrsh r1, [r2, #2]
	cmp r4, #0
	add r1, r3, r1
	strh r1, [r0, #2]
	beq _0208CBA0
	strb r4, [r6, #-1]!
	ldrsh r1, [r0, #2]
	add r1, r1, #1
	strh r1, [r0, #2]
_0208CBA0:
	mov r3, #0
	b _0208CBB8
_0208CBA8:
	ldrb r2, [r6], #1
	add r1, r0, r3
	add r3, r3, #1
	strb r2, [r1, #5]
_0208CBB8:
	cmp r3, #0x20
	bge _0208CBC8
	cmp r6, r7
	blo _0208CBA8
_0208CBC8:
	cmp r6, r7
	addhs sp, sp, #0x40
	strb r3, [r0, #4]
	ldmhsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r1, [r6]
	cmp r1, #5
	addlo sp, sp, #0x40
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bne _0208CC20
	add r2, r6, #1
	cmp r2, r7
	bhs _0208CC10
_0208CBF8:
	ldrb r1, [r2]
	cmp r1, #0
	bne _0208CC20
	add r2, r2, #1
	cmp r2, r7
	blo _0208CBF8
_0208CC10:
	ldrb r1, [r6, #-1]
	tst r1, #1
	addeq sp, sp, #0x40
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208CC20:
	ldrb r1, [r0, #4]
	bl __dorounddecup
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0208CC30: .word 0xCCCCCCCD
	arm_func_end __timesdec
	exception __timesdec, 0x0185, 0x00D0FF00

	arm_local_func_start __str2dec
__str2dec: ; 0x0208CC34
	stmdb sp!, {r3, lr}
	strh r2, [r0, #2]
	mov ip, #0
	strb ip, [r0]
	b _0208CC5C
_0208CC48:
	ldrsb r3, [r1], #1
	add r2, r0, ip
	add ip, ip, #1
	sub r3, r3, #0x30
	strb r3, [r2, #5]
_0208CC5C:
	cmp ip, #0x20
	bge _0208CC70
	ldrsb r2, [r1]
	cmp r2, #0
	bne _0208CC48
_0208CC70:
	strb ip, [r0, #4]
	ldrsb r2, [r1]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	cmp r2, #5
	ldmltia sp!, {r3, pc}
	bgt _0208CCC4
	ldrsb r2, [r1, #1]
	add r1, r1, #1
	cmp r2, #0
	beq _0208CCB0
_0208CC9C:
	cmp r2, #0x30
	bne _0208CCC4
	ldrsb r2, [r1, #1]!
	cmp r2, #0
	bne _0208CC9C
_0208CCB0:
	sub r1, ip, #1
	add r1, r0, r1
	ldrb r1, [r1, #5]
	tst r1, #1
	ldmeqia sp!, {r3, pc}
_0208CCC4:
	ldrb r1, [r0, #4]
	bl __dorounddecup
	ldmia sp!, {r3, pc}
	arm_func_end __str2dec
	exception __str2dec, 0x009D, 0x00100000

	arm_local_func_start __two_exp
__two_exp: ; 0x0208CCD0
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x4c
	mov r4, r1
	mvn r2, #0x34
	mov r5, r0
	cmp r4, r2
	bgt _0208CD00
	bge _0208CDCC
	sub r0, r2, #0xb
	cmp r4, r0
	beq _0208CDB4
	b _0208CF5C
_0208CD00:
	add r1, r4, #0x20
	cmp r1, #0x28
	addls pc, pc, r1, lsl #2
	b _0208CF5C
_0208CD10: ; jump table
	b _0208CDE0 ; case 0
	b _0208CF5C ; case 1
	b _0208CF5C ; case 2
	b _0208CF5C ; case 3
	b _0208CF5C ; case 4
	b _0208CF5C ; case 5
	b _0208CF5C ; case 6
	b _0208CF5C ; case 7
	b _0208CF5C ; case 8
	b _0208CF5C ; case 9
	b _0208CF5C ; case 10
	b _0208CF5C ; case 11
	b _0208CF5C ; case 12
	b _0208CF5C ; case 13
	b _0208CF5C ; case 14
	b _0208CF5C ; case 15
	b _0208CDF4 ; case 16
	b _0208CF5C ; case 17
	b _0208CF5C ; case 18
	b _0208CF5C ; case 19
	b _0208CF5C ; case 20
	b _0208CF5C ; case 21
	b _0208CF5C ; case 22
	b _0208CF5C ; case 23
	b _0208CE08 ; case 24
	b _0208CE1C ; case 25
	b _0208CE30 ; case 26
	b _0208CE44 ; case 27
	b _0208CE58 ; case 28
	b _0208CE6C ; case 29
	b _0208CE80 ; case 30
	b _0208CE94 ; case 31
	b _0208CEA8 ; case 32
	b _0208CEBC ; case 33
	b _0208CED0 ; case 34
	b _0208CEE4 ; case 35
	b _0208CEF8 ; case 36
	b _0208CF0C ; case 37
	b _0208CF20 ; case 38
	b _0208CF34 ; case 39
	b _0208CF48 ; case 40
_0208CDB4:
	ldr r1, _0208D000 ; =_020B3268
	mov r0, r5
	mvn r2, #0x13
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CDCC:
	ldr r1, _0208D004 ; =_020B3298
	add r2, r2, #0x25
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CDE0:
	ldr r1, _0208D008 ; =_020B32C0
	add r2, r2, #0x2b
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CDF4:
	ldr r1, _0208D00C ; =_020B32D8
	add r2, r2, #0x30
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE08:
	ldr r1, _0208D010 ; =_020B32E8
	add r2, r2, #0x32
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE1C:
	ldr r1, _0208D014 ; =_020B32F0
	add r2, r2, #0x32
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE30:
	ldr r1, _0208D018 ; =_020B32F8
	add r2, r2, #0x33
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE44:
	ldr r1, _0208D01C ; =_020B3300
	add r2, r2, #0x33
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE58:
	ldr r1, _0208D020 ; =_020B3308
	add r2, r2, #0x33
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE6C:
	ldr r1, _0208D024 ; =_020B330C
	add r2, r2, #0x34
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE80:
	ldr r1, _0208D028 ; =_020B3310
	add r2, r2, #0x34
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CE94:
	ldr r1, _0208D02C ; =_020B3314
	add r2, r2, #0x34
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CEA8:
	ldr r1, _0208D030 ; =_020B3318
	mov r2, #0
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CEBC:
	ldr r1, _0208D034 ; =_020B331C
	mov r2, #0
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CED0:
	ldr r1, _0208D038 ; =_020B3320
	mov r2, #0
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CEE4:
	ldr r1, _0208D03C ; =_020B3324
	mov r2, #0
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CEF8:
	ldr r1, _0208D040 ; =_020B3328
	mov r2, #1
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CF0C:
	ldr r1, _0208D044 ; =_020B332C
	mov r2, #1
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CF20:
	ldr r1, _0208D048 ; =_020B3330
	mov r2, #1
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CF34:
	ldr r1, _0208D04C ; =_020B3334
	mov r2, #2
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CF48:
	ldr r1, _0208D050 ; =_020B3338
	mov r2, #2
	bl __str2dec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
_0208CF5C:
	and r0, r4, #0x80000000
	add r1, r4, r0, lsr #31
	add r0, sp, #0x26
	mov r1, r1, asr #1
	bl __two_exp
	add r1, sp, #0x26
	mov r0, r5
	mov r2, r1
	bl __timesdec
	tst r4, #1
	addeq sp, sp, #0x4c
	ldmeqia sp!, {r4, r5, pc}
	add r3, sp, #0
	mov ip, r5
	mov r2, #9
_0208CF98:
	ldrh r1, [ip]
	ldrh r0, [ip, #2]
	add ip, ip, #4
	subs r2, r2, #1
	strh r1, [r3]
	strh r0, [r3, #2]
	add r3, r3, #4
	bne _0208CF98
	ldrh r0, [ip]
	cmp r4, #0
	strh r0, [r3]
	add r0, sp, #0x26
	ble _0208CFDC
	ldr r1, _0208D034 ; =_020B331C
	mov r2, #0
	bl __str2dec
	b _0208CFE8
_0208CFDC:
	ldr r1, _0208D02C ; =_020B3314
	mvn r2, #0
	bl __str2dec
_0208CFE8:
	add r1, sp, #0
	add r2, sp, #0x26
	mov r0, r5
	bl __timesdec
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_0208D000: .word _020B3268
_0208D004: .word _020B3298
_0208D008: .word _020B32C0
_0208D00C: .word _020B32D8
_0208D010: .word _020B32E8
_0208D014: .word _020B32F0
_0208D018: .word _020B32F8
_0208D01C: .word _020B3300
_0208D020: .word _020B3308
_0208D024: .word _020B330C
_0208D028: .word _020B3310
_0208D02C: .word _020B3314
_0208D030: .word _020B3318
_0208D034: .word _020B331C
_0208D038: .word _020B3320
_0208D03C: .word _020B3324
_0208D040: .word _020B3328
_0208D044: .word _020B332C
_0208D048: .word _020B3330
_0208D04C: .word _020B3334
_0208D050: .word _020B3338
	arm_func_end __two_exp
	exception __two_exp, 0x0385, 0x00B00300

	arm_local_func_start __equals_dec
__equals_dec: ; 0x0208D054
	stmdb sp!, {r4, lr}
	ldrb r3, [r0, #5]
	cmp r3, #0
	bne _0208D078
	ldrb r0, [r1, #5]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r4, pc}
_0208D078:
	ldrb r2, [r1, #5]
	cmp r2, #0
	bne _0208D094
	cmp r3, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r4, pc}
_0208D094:
	ldrsh r3, [r0, #2]
	ldrsh r2, [r1, #2]
	cmp r3, r2
	bne _0208D12C
	ldrb r4, [r0, #4]
	ldrb r2, [r1, #4]
	mov ip, #0
	mov lr, r4
	cmp r4, r2
	movgt lr, r2
	cmp lr, #0
	ble _0208D0EC
_0208D0C4:
	add r3, r0, ip
	add r2, r1, ip
	ldrb r3, [r3, #5]
	ldrb r2, [r2, #5]
	cmp r3, r2
	movne r0, #0
	ldmneia sp!, {r4, pc}
	add ip, ip, #1
	cmp ip, lr
	blt _0208D0C4
_0208D0EC:
	cmp lr, r4
	moveq r0, r1
	ldrb r1, [r0, #4]
	cmp ip, r1
	bge _0208D124
_0208D100:
	add r1, r0, ip
	ldrb r1, [r1, #5]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r4, pc}
	ldrb r1, [r0, #4]
	add ip, ip, #1
	cmp ip, r1
	blt _0208D100
_0208D124:
	mov r0, #1
	ldmia sp!, {r4, pc}
_0208D12C:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end __equals_dec

	arm_local_func_start __less_dec
__less_dec: ; 0x0208D134
	stmdb sp!, {r3, r4, r5, lr}
	ldrb r2, [r0, #5]
	cmp r2, #0
	bne _0208D158
	ldrb r0, [r1, #5]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0208D158:
	ldrb r2, [r1, #5]
	cmp r2, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsh r3, [r1, #2]
	ldrsh r2, [r0, #2]
	cmp r2, r3
	bne _0208D208
	ldrb r5, [r0, #4]
	ldrb r4, [r1, #4]
	mov ip, #0
	mov lr, r5
	cmp r5, r4
	movgt lr, r4
	cmp lr, #0
	ble _0208D1CC
_0208D198:
	add r3, r1, ip
	add r2, r0, ip
	ldrb r3, [r3, #5]
	ldrb r2, [r2, #5]
	cmp r2, r3
	movlo r0, #1
	ldmloia sp!, {r3, r4, r5, pc}
	cmp r3, r2
	movlo r0, #0
	ldmloia sp!, {r3, r4, r5, pc}
	add ip, ip, #1
	cmp ip, lr
	blt _0208D198
_0208D1CC:
	cmp lr, r5
	bne _0208D200
	cmp ip, r4
	bge _0208D200
_0208D1DC:
	add r0, r1, ip
	ldrb r0, [r0, #5]
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	ldrb r0, [r1, #4]
	add ip, ip, #1
	cmp ip, r0
	blt _0208D1DC
_0208D200:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0208D208:
	movlt r0, #1
	movge r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end __less_dec

	arm_local_func_start __minus_dec
__minus_dec: ; 0x0208D214
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	mov r5, #9
_0208D220:
	ldrh r4, [r1]
	ldrh r3, [r1, #2]
	add r1, r1, #4
	subs r5, r5, #1
	strh r4, [r6]
	strh r3, [r6, #2]
	add r6, r6, #4
	bne _0208D220
	ldrh r1, [r1]
	strh r1, [r6]
	ldrb r1, [r2, #5]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r7, [r0, #4]
	ldrb r3, [r2, #4]
	ldrsh r4, [r0, #2]
	mov r1, r7
	cmp r7, r3
	movlt r1, r3
	ldrsh r3, [r2, #2]
	sub r6, r4, r3
	add r1, r1, r6
	cmp r1, #0x20
	movgt r1, #0x20
	cmp r7, r1
	bge _0208D2AC
	mov r4, #0
_0208D28C:
	ldrb r5, [r0, #4]
	add r3, r0, r7
	add r5, r5, #1
	strb r5, [r0, #4]
	strb r4, [r3, #5]
	ldrb r7, [r0, #4]
	cmp r7, r1
	blt _0208D28C
_0208D2AC:
	ldrb r4, [r2, #4]
	add r3, r0, #5
	add ip, r3, r1
	add r4, r4, r6
	cmp r4, r1
	addlt ip, r3, r4
	sub r4, ip, r3
	add r1, r2, #5
	sub r4, r4, r6
	add lr, r1, r4
	mov r4, lr
	b _0208D340
_0208D2DC:
	ldrb r7, [ip, #-1]!
	ldrb r5, [lr, #-1]!
	cmp r7, r5
	bhs _0208D330
	ldrb r7, [ip, #-1]
	sub r5, ip, #1
	cmp r7, #0
	bne _0208D308
_0208D2FC:
	ldrb r7, [r5, #-1]!
	cmp r7, #0
	beq _0208D2FC
_0208D308:
	cmp r5, ip
	beq _0208D330
_0208D310:
	ldrb r7, [r5]
	sub r7, r7, #1
	strb r7, [r5]
	ldrb r7, [r5, #1]!
	cmp r5, ip
	add r7, r7, #0xa
	strb r7, [r5]
	bne _0208D310
_0208D330:
	ldrb r7, [ip]
	ldrb r5, [lr]
	sub r5, r7, r5
	strb r5, [ip]
_0208D340:
	cmp ip, r3
	cmphi lr, r1
	bhi _0208D2DC
	ldrb r5, [r2, #4]
	sub lr, r4, r1
	cmp lr, r5
	bge _0208D41C
	ldrb r1, [r4]
	mov r7, #0
	cmp r1, #5
	movlo r7, #1
	blo _0208D3B8
	bne _0208D3B8
	add r1, r2, #5
	add r2, r1, r5
	add r4, r4, #1
	cmp r4, r2
	bhs _0208D3A0
_0208D388:
	ldrb r1, [r4]
	cmp r1, #0
	bne _0208D41C
	add r4, r4, #1
	cmp r4, r2
	blo _0208D388
_0208D3A0:
	add r1, r3, lr
	add r2, r1, r6
	ldrb r1, [r2, #-1]
	sub ip, r2, #1
	tst r1, #1
	movne r7, #1
_0208D3B8:
	cmp r7, #0
	beq _0208D41C
	ldrb r1, [ip]
	cmp r1, #1
	bhs _0208D410
	ldrb r1, [ip, #-1]
	sub r2, ip, #1
	cmp r1, #0
	bne _0208D3E8
_0208D3DC:
	ldrb r1, [r2, #-1]!
	cmp r1, #0
	beq _0208D3DC
_0208D3E8:
	cmp r2, ip
	beq _0208D410
_0208D3F0:
	ldrb r1, [r2]
	sub r1, r1, #1
	strb r1, [r2]
	ldrb r1, [r2, #1]!
	cmp r2, ip
	add r1, r1, #0xa
	strb r1, [r2]
	bne _0208D3F0
_0208D410:
	ldrb r1, [ip]
	sub r1, r1, #1
	strb r1, [ip]
_0208D41C:
	ldrb r1, [r3]
	mov r5, r3
	cmp r1, #0
	bne _0208D438
_0208D42C:
	ldrb r1, [r5, #1]!
	cmp r1, #0
	beq _0208D42C
_0208D438:
	cmp r5, r3
	bls _0208D480
	ldrsh r1, [r0, #2]
	sub r2, r5, r3
	and r4, r2, #0xff
	sub r1, r1, r4
	strh r1, [r0, #2]
	ldrb r1, [r0, #4]
	add r2, r3, r1
	cmp r5, r2
	bhs _0208D474
_0208D464:
	ldrb r1, [r5], #1
	cmp r5, r2
	strb r1, [r3], #1
	blo _0208D464
_0208D474:
	ldrb r1, [r0, #4]
	sub r1, r1, r4
	strb r1, [r0, #4]
_0208D480:
	ldrb r1, [r0, #4]
	add r2, r0, #5
	add r3, r2, r1
	cmp r3, r2
	bls _0208D4A8
_0208D494:
	ldrb r1, [r3, #-1]!
	cmp r1, #0
	bne _0208D4A8
	cmp r3, r2
	bhi _0208D494
_0208D4A8:
	sub r1, r3, r2
	add r1, r1, #1
	strb r1, [r0, #4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end __minus_dec

	arm_local_func_start __num2dec_internal
__num2dec_internal: ; 0x0208D4B8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x58
	mov r8, r1
	mov r6, r2
	mov r7, r0
	mov r0, r8
	mov r1, r6
	bl __signbitd
	cmp r0, #0
	movne r1, #1
	moveq r1, #0
	mov r4, r1, lsl #0x18
	mov r0, #0
	mov r1, r0
	mov r2, r8
	mov r3, r6
	mov r5, r4, asr #0x18
	bl _deq
	bne _0208D524
	strb r5, [r7]
	mov r1, #0
	strh r1, [r7, #2]
	mov r0, #1
	strb r0, [r7, #4]
	add sp, sp, #0x58
	strb r1, [r7, #5]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0208D524:
	mov r0, r8
	mov r1, r6
	bl __fpclassifyd
	cmp r0, #2
	bgt _0208D570
	strb r5, [r7]
	mov r2, #0
	strh r2, [r7, #2]
	mov r2, #1
	mov r0, r8
	mov r1, r6
	strb r2, [r7, #4]
	bl __fpclassifyd
	cmp r0, #1
	moveq r0, #0x4e
	movne r0, #0x49
	add sp, sp, #0x58
	strb r0, [r7, #5]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0208D570:
	cmp r5, #0
	beq _0208D594
	mov r0, #0
	mov r1, r0
	mov r2, r8
	mov r3, r6
	bl _dsub
	mov r8, r0
	mov r6, r1
_0208D594:
	add r2, sp, #8
	mov r0, r8
	mov r1, r6
	bl frexp
	mov r4, r0
	mov r6, r1
	orr ip, r4, #0
	rsbs r2, ip, #0
	orr r3, r6, #0x100000
	rsc r1, r3, #0
	mov r0, #0
	and r3, r3, r1
	sub r1, r0, #1
	and ip, ip, r2
	mov r2, r1
	adds r0, ip, r1
	adc r1, r3, r2
	str r4, [sp]
	str r6, [sp, #4]
	bl __msl_generic_count_bits64
	rsb r8, r0, #0x35
	ldr r1, [sp, #8]
	add r0, sp, #0xc
	sub r1, r1, r8
	bl __two_exp
	mov r0, r4
	mov r1, r6
	mov r2, r8
	bl ldexp
	bl _ll_ufrom_d
	mov r2, r1
	mov r1, r0
	add r0, sp, #0x32
	bl __ull2dec
	mov r0, r7
	add r1, sp, #0x32
	add r2, sp, #0xc
	bl __timesdec
	strb r5, [r7]
	add sp, sp, #0x58
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end __num2dec_internal
	exception __num2dec_internal, 0x0181, 0x00E01F00

	arm_func_start __num2dec
__num2dec: ; 0x0208D638
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r3
	ldrsh r5, [r0, #2]
	mov r0, r4
	bl __num2dec_internal
	ldrb r0, [r4, #5]
	cmp r0, #9
	ldmhiia sp!, {r3, r4, r5, pc}
	cmp r5, #0x20
	movgt r5, #0x20
	mov r0, r4
	mov r1, r5
	bl __rounddec
	ldrb r0, [r4, #4]
	cmp r0, r5
	bge _0208D69C
	mov r1, #0
_0208D67C:
	ldrb r2, [r4, #4]
	add r0, r4, r0
	add r2, r2, #1
	strb r2, [r4, #4]
	strb r1, [r0, #5]
	ldrb r0, [r4, #4]
	cmp r0, r5
	blt _0208D67C
_0208D69C:
	ldrsh r1, [r4, #2]
	sub r0, r0, #1
	mov r2, #0
	sub r0, r1, r0
	strh r0, [r4, #2]
	ldrb r0, [r4, #4]
	cmp r0, #0
	ldmleia sp!, {r3, r4, r5, pc}
_0208D6BC:
	add r1, r4, r2
	ldrb r0, [r1, #5]
	add r2, r2, #1
	add r0, r0, #0x30
	strb r0, [r1, #5]
	ldrb r0, [r4, #4]
	cmp r2, r0
	blt _0208D6BC
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end __num2dec
	exception __num2dec, 0x00A9, 0x00200300

	arm_func_start __dec2num
__dec2num: ; 0x0208D6E0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xfc
	mov r4, r0
	ldrb r0, [r4, #4]
	cmp r0, #0
	bne _0208D720
	ldrsb r0, [r4]
	mov r2, #0
	cmp r0, #0
	ldreq r3, _0208DCE4 ; =0x3FF00000
	mov r0, #0
	ldrne r3, _0208DCE8 ; =0xBFF00000
	mov r1, r0
	bl copysign
	add sp, sp, #0xfc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208D720:
	ldrb r0, [r4, #5]
	cmp r0, #0x30
	beq _0208D740
	cmp r0, #0x49
	beq _0208D768
	cmp r0, #0x4e
	beq _0208D79C
	b _0208D7E4
_0208D740:
	ldrsb r0, [r4]
	mov r2, #0
	cmp r0, #0
	ldreq r3, _0208DCE4 ; =0x3FF00000
	mov r0, #0
	ldrne r3, _0208DCE8 ; =0xBFF00000
	mov r1, r0
	bl copysign
	add sp, sp, #0xfc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208D768:
	ldrsb r0, [r4]
	mov r5, #0
	cmp r0, #0
	ldreq r4, _0208DCE4 ; =0x3FF00000
	ldr r0, _0208DCEC ; =__float_huge
	ldrne r4, _0208DCE8 ; =0xBFF00000
	ldr r0, [r0]
	bl _f2d
	mov r2, r5
	mov r3, r4
	bl copysign
	add sp, sp, #0xfc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208D79C:
	ldr r1, _0208DCF0 ; =0x7FF00000
	add r3, sp, #0x10
	mov r2, #0
	str r2, [r3]
	str r1, [r3, #4]
	ldrsb r0, [r4]
	cmp r0, #0
	beq _0208D7CC
	orr r0, r1, #0x80000000
	orr r1, r2, r2
	str r1, [r3]
	str r0, [r3, #4]
_0208D7CC:
	ldmia r3, {r0, r1}
	orr r0, r0, #0
	orr r1, r1, #0x80000
	stmia r3, {r0, r1}
	add sp, sp, #0xfc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208D7E4:
	add r3, sp, #0xd6
	mov r5, r4
	mov r2, #9
_0208D7F0:
	ldrh r1, [r5]
	ldrh r0, [r5, #2]
	add r5, r5, #4
	subs r2, r2, #1
	strh r1, [r3]
	strh r0, [r3, #2]
	add r3, r3, #4
	bne _0208D7F0
	ldrh r0, [r5]
	add r1, sp, #0xdb
	strh r0, [r3]
	ldrb r0, [sp, #0xda]
	add r5, r1, r0
	cmp r1, r5
	bhs _0208D840
_0208D82C:
	ldrb r0, [r1]
	sub r0, r0, #0x30
	strb r0, [r1], #1
	cmp r1, r5
	blo _0208D82C
_0208D840:
	ldrb r1, [sp, #0xda]
	ldrsh r2, [sp, #0xd8]
	add r0, sp, #0xb0
	sub r1, r1, #1
	add r1, r2, r1
	strh r1, [sp, #0xd8]
	ldr r1, _0208DCF4 ; =_020B333C
	mov r2, #0x134
	ldrsh fp, [sp, #0xd8]
	bl __str2dec
	add r0, sp, #0xb0
	add r1, sp, #0xd6
	bl __less_dec
	cmp r0, #0
	beq _0208D8B0
	ldrsb r0, [r4]
	mov r5, #0
	cmp r0, #0
	ldreq r4, _0208DCE4 ; =0x3FF00000
	ldr r0, _0208DCEC ; =__float_huge
	ldrne r4, _0208DCE8 ; =0xBFF00000
	ldr r0, [r0]
	bl _f2d
	mov r2, r5
	mov r3, r4
	bl copysign
	add sp, sp, #0xfc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208D8B0:
	add r1, sp, #0xdb
	ldrb r0, [r1]
	add r8, r1, #1
	bl _dfltu
	str r0, [sp, #8]
	str r1, [sp, #0xc]
	cmp r8, r5
	bhs _0208D988
_0208D8D0:
	sub r0, r5, r8
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #29
	adds r7, r1, r0, ror #29
	moveq r7, #8
	mov r6, #0
	mov r2, #0
	cmp r7, #0
	ble _0208D90C
	mov r0, #0xa
_0208D8F8:
	ldrb r1, [r8], #1
	add r2, r2, #1
	cmp r2, r7
	mla r6, r0, r6, r1
	blt _0208D8F8
_0208D90C:
	ldr r0, _0208DCF8 ; =pow_10
	ldr r1, [sp, #0xc]
	add r3, r0, r7, lsl #3
	ldr r2, [r3, #-8]
	ldr r0, [sp, #8]
	ldr r3, [r3, #-4]
	bl _dmul
	mov r4, r0
	mov sb, r1
	mov r0, r6
	bl _dfltu
	mov r2, r0
	mov r3, r1
	mov r0, r4
	mov r1, sb
	bl _dadd
	cmp r6, #0
	mov r6, r0
	mov sl, r1
	beq _0208D974
	mov r0, r4
	mov r1, sb
	mov r2, r6
	mov r3, sl
	bl _deq
	beq _0208D988
_0208D974:
	str r6, [sp, #8]
	str sl, [sp, #0xc]
	cmp r8, r5
	sub fp, fp, r7
	blo _0208D8D0
_0208D988:
	cmp fp, #0
	bge _0208D9CC
	rsb r0, fp, #0
	bl _dflt
	mov r3, r1
	mov r2, r0
	ldr r1, _0208DCFC ; =0x40140000
	mov r0, #0
	bl pow
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #8]
	ldr r1, [sp, #0xc]
	bl _ddiv
	str r0, [sp, #8]
	str r1, [sp, #0xc]
	b _0208DA04
_0208D9CC:
	mov r0, fp
	bl _dflt
	mov r3, r1
	mov r2, r0
	ldr r1, _0208DCFC ; =0x40140000
	mov r0, #0
	bl pow
	mov r2, r0
	mov r3, r1
	ldr r0, [sp, #8]
	ldr r1, [sp, #0xc]
	bl _dmul
	str r0, [sp, #8]
	str r1, [sp, #0xc]
_0208DA04:
	ldr r0, [sp, #8]
	ldr r1, [sp, #0xc]
	mov r2, fp
	bl ldexp
	str r0, [sp, #8]
	str r1, [sp, #0xc]
	bl __fpclassifyd
	cmp r0, #2
	bne _0208DA38
	ldr r0, _0208DD00 ; =0x7FEFFFFF
	mvn r1, #0
	str r1, [sp, #8]
	str r0, [sp, #0xc]
_0208DA38:
	ldr r1, [sp, #8]
	ldr r2, [sp, #0xc]
	add r0, sp, #0x8a
	add r4, sp, #0
	mov r5, #0
	bl __num2dec_internal
	add r0, sp, #0x8a
	add r1, sp, #0xd6
	bl __equals_dec
	cmp r0, #0
	bne _0208DCAC
	add r0, sp, #0x8a
	add r1, sp, #0xd6
	bl __less_dec
	cmp r0, #0
	movne r5, #1
	ldr r1, [sp, #8]
	ldr r0, [sp, #0xc]
	cmp r5, #0
	moveq r6, #1
	str r1, [sp]
	str r0, [sp, #4]
	movne r6, #0
_0208DA94:
	cmp r6, #0
	bne _0208DABC
	ldmia r4, {r0, r1}
	adds r0, r0, #1
	adc r1, r1, #0
	stmia r4, {r0, r1}
	bl __fpclassifyd
	cmp r0, #2
	beq _0208DCAC
	b _0208DAD4
_0208DABC:
	ldr r1, [r4]
	ldr r0, [r4, #4]
	subs r1, r1, #1
	sbc r0, r0, #0
	str r1, [r4]
	str r0, [r4, #4]
_0208DAD4:
	ldr r1, [sp]
	ldr r2, [sp, #4]
	add r0, sp, #0x64
	bl __num2dec_internal
	cmp r5, #0
	beq _0208DB00
	add r0, sp, #0x64
	add r1, sp, #0xd6
	bl __less_dec
	cmp r0, #0
	beq _0208DC24
_0208DB00:
	cmp r5, #0
	bne _0208DBDC
	add r0, sp, #0xd6
	add r1, sp, #0x64
	bl __less_dec
	cmp r0, #0
	bne _0208DBDC
	add r3, sp, #0x8a
	add r5, sp, #0x3e
	mov r2, #9
_0208DB28:
	ldrh r1, [r3]
	ldrh r0, [r3, #2]
	add r3, r3, #4
	strh r1, [r5]
	strh r0, [r5, #2]
	add r5, r5, #4
	subs r2, r2, #1
	bne _0208DB28
	ldrh r0, [r3]
	add r3, sp, #0x64
	add r4, sp, #0x8a
	strh r0, [r5]
	mov r2, #9
_0208DB5C:
	ldrh r1, [r3]
	ldrh r0, [r3, #2]
	add r3, r3, #4
	strh r1, [r4]
	strh r0, [r4, #2]
	add r4, r4, #4
	subs r2, r2, #1
	bne _0208DB5C
	ldrh r0, [r3]
	add r3, sp, #0x3e
	add r5, sp, #0x64
	strh r0, [r4]
	mov r2, #9
_0208DB90:
	ldrh r1, [r3]
	ldrh r0, [r3, #2]
	add r3, r3, #4
	strh r1, [r5]
	strh r0, [r5, #2]
	add r5, r5, #4
	subs r2, r2, #1
	bne _0208DB90
	ldrh r4, [r3]
	ldr r3, [sp, #8]
	ldr r1, [sp]
	ldr r2, [sp, #0xc]
	ldr r0, [sp, #4]
	strh r4, [r5]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	str r3, [sp]
	str r2, [sp, #4]
	b _0208DC24
_0208DBDC:
	add r7, sp, #0x64
	add r3, sp, #0x8a
	mov r2, #9
_0208DBE8:
	ldrh r1, [r7]
	ldrh r0, [r7, #2]
	add r7, r7, #4
	strh r1, [r3]
	strh r0, [r3, #2]
	add r3, r3, #4
	subs r2, r2, #1
	bne _0208DBE8
	ldrh r2, [r7]
	ldr r1, [sp]
	ldr r0, [sp, #4]
	strh r2, [r3]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	b _0208DA94
_0208DC24:
	add r0, sp, #0x3e
	add r1, sp, #0xd6
	add r2, sp, #0x8a
	bl __minus_dec
	add r0, sp, #0x18
	add r1, sp, #0x64
	add r2, sp, #0xd6
	bl __minus_dec
	add r0, sp, #0x3e
	add r1, sp, #0x18
	bl __equals_dec
	cmp r0, #0
	beq _0208DC88
	ldr r1, [sp, #8]
	ldr r0, [sp, #0xc]
	and r1, r1, #1
	and r0, r0, #0
	cmp r0, #0
	cmpeq r1, #0
	beq _0208DCAC
	ldr r1, [sp]
	ldr r0, [sp, #4]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	b _0208DCAC
_0208DC88:
	add r0, sp, #0x3e
	add r1, sp, #0x18
	bl __less_dec
	cmp r0, #0
	bne _0208DCAC
	ldr r1, [sp]
	ldr r0, [sp, #4]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
_0208DCAC:
	ldrsb r0, [sp, #0xd6]
	cmp r0, #0
	beq _0208DCD4
	mov r0, #0
	ldr r2, [sp, #8]
	ldr r3, [sp, #0xc]
	mov r1, r0
	bl _dsub
	str r0, [sp, #8]
	str r1, [sp, #0xc]
_0208DCD4:
	ldr r0, [sp, #8]
	ldr r1, [sp, #0xc]
	add sp, sp, #0xfc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0208DCE4: .word 0x3FF00000
_0208DCE8: .word 0xBFF00000
_0208DCEC: .word __float_huge
_0208DCF0: .word 0x7FF00000
_0208DCF4: .word _020B333C
_0208DCF8: .word pow_10
_0208DCFC: .word 0x40140000
_0208DD00: .word 0x7FEFFFFF
	arm_func_end __dec2num
	.section .exception,4,1,2
_020908EC:
	.byte 0x00, 0xFF, 0x05, 0x20, 0x00
	.previous
	exception __dec2num, 0x0624, _020908EC

	.data
pow_10:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0x40, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x59, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x8F, 0x40, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x88, 0xC3, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x6A, 0xF8, 0x40, 0x00, 0x00, 0x00, 0x00
	.byte 0x80, 0x84, 0x2E, 0x41, 0x00, 0x00, 0x00, 0x00, 0xD0, 0x12, 0x63, 0x41, 0x00, 0x00, 0x00, 0x00
	.byte 0x84, 0xD7, 0x97, 0x41
_020B3268:
	.byte 0x35, 0x34, 0x32, 0x31, 0x30, 0x31, 0x30, 0x38, 0x36, 0x32, 0x34, 0x32
	.byte 0x37, 0x35, 0x32, 0x32, 0x31, 0x37, 0x30, 0x30, 0x33, 0x37, 0x32, 0x36, 0x34, 0x30, 0x30, 0x34
	.byte 0x33, 0x34, 0x39, 0x37, 0x30, 0x38, 0x35, 0x35, 0x37, 0x31, 0x32, 0x38, 0x39, 0x30, 0x36, 0x32
	.byte 0x35, 0x00, 0x00, 0x00
_020B3298:
	.byte 0x31, 0x31, 0x31, 0x30, 0x32, 0x32, 0x33, 0x30, 0x32, 0x34, 0x36, 0x32
	.byte 0x35, 0x31, 0x35, 0x36, 0x35, 0x34, 0x30, 0x34, 0x32, 0x33, 0x36, 0x33, 0x31, 0x36, 0x36, 0x38
	.byte 0x30, 0x39, 0x30, 0x38, 0x32, 0x30, 0x33, 0x31, 0x32, 0x35, 0x00, 0x00
_020B32C0:
	.byte 0x32, 0x33, 0x32, 0x38
	.byte 0x33, 0x30, 0x36, 0x34, 0x33, 0x36, 0x35, 0x33, 0x38, 0x36, 0x39, 0x36, 0x32, 0x38, 0x39, 0x30
	.byte 0x36, 0x32, 0x35, 0x00
_020B32D8:
	.byte 0x31, 0x35, 0x32, 0x35, 0x38, 0x37, 0x38, 0x39, 0x30, 0x36, 0x32, 0x35
	.byte 0x00, 0x00, 0x00, 0x00
_020B32E8:
	.byte 0x33, 0x39, 0x30, 0x36, 0x32, 0x35, 0x00, 0x00
_020B32F0:
	.byte 0x37, 0x38, 0x31, 0x32
	.byte 0x35, 0x00, 0x00, 0x00
_020B32F8:
	.byte 0x31, 0x35, 0x36, 0x32, 0x35, 0x00, 0x00, 0x00
_020B3300:
	.byte 0x33, 0x31, 0x32, 0x35
	.byte 0x00, 0x00, 0x00, 0x00
_020B3308:
	.byte 0x36, 0x32, 0x35, 0x00
_020B330C:
	.byte 0x31, 0x32, 0x35, 0x00
_020B3310:
	.byte 0x32, 0x35, 0x00, 0x00
_020B3314:
	.byte 0x35, 0x00, 0x00, 0x00
_020B3318:
	.byte 0x31, 0x00, 0x00, 0x00
_020B331C:
	.byte 0x32, 0x00, 0x00, 0x00
_020B3320:
	.byte 0x34, 0x00, 0x00, 0x00
_020B3324:
	.byte 0x38, 0x00, 0x00, 0x00
_020B3328:
	.byte 0x31, 0x36, 0x00, 0x00
_020B332C:
	.byte 0x33, 0x32, 0x00, 0x00
_020B3330:
	.byte 0x36, 0x34, 0x00, 0x00
_020B3334:
	.byte 0x31, 0x32, 0x38, 0x00
_020B3338:
	.byte 0x32, 0x35, 0x36, 0x00
_020B333C:
	.byte 0x31, 0x37, 0x39, 0x37, 0x36, 0x39, 0x33, 0x31
	.byte 0x33, 0x34, 0x38, 0x36, 0x32, 0x33, 0x31, 0x35, 0x38, 0x30, 0x37, 0x39, 0x33, 0x37, 0x32, 0x38
	.byte 0x37, 0x31, 0x34, 0x30, 0x35, 0x33, 0x30, 0x33, 0x34, 0x31, 0x35, 0x31, 0x00, 0x00, 0x00, 0x00
