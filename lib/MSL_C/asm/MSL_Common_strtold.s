	.include "asm/macros.inc"
	.include "include/MSL_Common_strtold.inc"

	.text

	arm_func_start __strtold
__strtold: ; 0x02089ADC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xa8
	ldr r4, [sp, #0xd0]
	mov sl, #0
	str r4, [sp, #0xd0]
	str r0, [sp]
	add r6, sp, #0x80
	mov sb, r1
	mov r8, r2
	str r3, [sp, #4]
	mov r4, sl
	str sl, [sp, #0x2c]
	mov r5, #1
	mov r0, #4
_02089B14:
	strh sl, [r6]
	strh sl, [r6, #2]
	strh sl, [r6, #4]
	strh sl, [r6, #6]
	add r6, r6, #8
	subs r0, r0, #1
	bne _02089B14
	mov r0, #0
	str r0, [sp, #0x28]
	strh sl, [r6]
	strh sl, [r6, #2]
	ldr r2, [sp, #0x28]
	ldr r1, [sp, #0xd0]
	strh sl, [r6, #4]
	str r2, [r1]
	mov r1, r2
	mov r0, r8
	str r1, [sp, #0x24]
	str r1, [sp, #0x20]
	str r1, [sp, #0x1c]
	str r1, [sp, #0x18]
	str r1, [sp, #0x10]
	str r1, [sp, #0xc]
	str r1, [sp, #8]
	add r4, r4, #1
	blx sb
	mov r1, r0
	ldr r7, _0208AABC ; =_020AEEB5
	add r0, sp, #0x4d
	mov r6, #4
_02089B8C:
	ldrb r3, [r7]
	ldrb r2, [r7, #1]
	add r7, r7, #2
	strb r3, [r0]
	strb r2, [r0, #1]
	add r0, r0, #2
	subs r6, r6, #1
	bne _02089B8C
	ldrb r3, [r7]
	ldr r2, _0208AAC0 ; =_020AEEB0
	strb r3, [r0]
	ldrb r3, [r2, #1]
	ldrb r0, [r2, #2]
	ldrb r6, [r2]
	strb r3, [sp, #0x31]
	strb r0, [sp, #0x32]
	ldrb r3, [r2, #3]
	ldrb r0, [r2, #4]
	strb r6, [sp, #0x30]
	strb r3, [sp, #0x33]
	strb r0, [sp, #0x34]
	b _0208A8D0
_02089BE4:
	cmp r5, #0x100
	bgt _02089C5C
	bge _0208A364
	cmp r5, #0x20
	bgt _02089C40
	bge _0208A238
	cmp r5, #8
	bgt _02089C34
	cmp r5, #0
	addge pc, pc, r5, lsl #2
	b _0208A8D0
_02089C10: ; jump table
	b _0208A8D0 ; case 0
	b _02089CA0 ; case 1
	b _0208A084 ; case 2
	b _0208A8D0 ; case 3
	b _0208A134 ; case 4
	b _0208A8D0 ; case 5
	b _0208A8D0 ; case 6
	b _0208A8D0 ; case 7
	b _0208A15C ; case 8
_02089C34:
	cmp r5, #0x10
	beq _0208A200
	b _0208A8D0
_02089C40:
	cmp r5, #0x40
	bgt _02089C50
	beq _0208A2C4
	b _0208A8D0
_02089C50:
	cmp r5, #0x80
	beq _0208A310
	b _0208A8D0
_02089C5C:
	cmp r5, #0x2000
	bgt _02089C84
	bge _02089EB8
	cmp r5, #0x200
	bgt _02089C78
	beq _0208A3C4
	b _0208A8D0
_02089C78:
	cmp r5, #0x400
	beq _0208A3EC
	b _0208A8D0
_02089C84:
	cmp r5, #0x4000
	bgt _02089C94
	beq _02089DC0
	b _0208A8D0
_02089C94:
	cmp r5, #0x8000
	beq _0208A464
	b _0208A8D0
_02089CA0:
	cmp r1, #0
	blt _02089CB0
	cmp r1, #0x80
	blt _02089CB8
_02089CB0:
	mov r0, #0
	b _02089CC8
_02089CB8:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #0x100
_02089CC8:
	cmp r0, #0
	beq _02089CF4
	mov r1, #0
	mov r0, r8
	mov r2, r1
	blx sb
	mov r1, r0
	ldr r0, [sp, #0x2c]
	add r0, r0, #1
	str r0, [sp, #0x2c]
	b _0208A8D0
_02089CF4:
	cmp r1, #0
	blt _02089D04
	cmp r1, #0x80
	blt _02089D0C
_02089D04:
	mov r0, r1
	b _02089D14
_02089D0C:
	ldr r0, _0208AAC8 ; =__upper_mapC
	ldrb r0, [r0, r1]
_02089D14:
	cmp r0, #0x49
	bgt _02089D40
	bge _02089D78
	cmp r0, #0x2d
	bgt _02089DB8
	cmp r0, #0x2b
	blt _02089DB8
	beq _02089D54
	cmp r0, #0x2d
	beq _02089D4C
	b _02089DB8
_02089D40:
	cmp r0, #0x4e
	beq _02089D98
	b _02089DB8
_02089D4C:
	mov r0, #1
	str r0, [sp, #0x28]
_02089D54:
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	mov r0, #1
	str r0, [sp, #0x18]
	b _0208A8D0
_02089D78:
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	mov r5, #0x4000
	b _0208A8D0
_02089D98:
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	mov r5, #0x2000
	b _0208A8D0
_02089DB8:
	mov r5, #2
	b _0208A8D0
_02089DC0:
	mov r5, #1
	add r7, sp, #0x4d
	add r0, sp, #0x76
	mov r6, #4
_02089DD0:
	ldrb r3, [r7]
	ldrb r2, [r7, #1]
	add r7, r7, #2
	strb r3, [r0]
	strb r2, [r0, #1]
	add r0, r0, #2
	subs r6, r6, #1
	bne _02089DD0
	ldrb r2, [r7]
	add r6, sp, #0x77
	ldr r7, _0208AAC8 ; =__upper_mapC
	strb r2, [r0]
	b _02089E24
_02089E04:
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r6, r6, #1
	add r5, r5, #1
	add r4, r4, #1
	blx sb
	mov r1, r0
_02089E24:
	cmp r5, #8
	bge _02089E54
	cmp r1, #0
	blt _02089E3C
	cmp r1, #0x80
	blt _02089E44
_02089E3C:
	mov r2, r1
	b _02089E48
_02089E44:
	ldrb r2, [r7, r1]
_02089E48:
	ldrsb r0, [r6]
	cmp r0, r2
	beq _02089E04
_02089E54:
	cmp r5, #3
	cmpne r5, #8
	bne _02089EB0
	ldr r0, [sp, #0x28]
	cmp r0, #0
	beq _02089E84
	ldr r1, _0208AACC ; =__float_huge
	mov r0, #0
	ldr r1, [r1]
	bl _fsub
	bl _f2d
	b _02089E90
_02089E84:
	ldr r0, _0208AACC ; =__float_huge
	ldr r0, [r0]
	bl _f2d
_02089E90:
	ldr r2, [sp, #0x2c]
	add r3, r2, r5
	ldr r2, [sp, #0x18]
	add r3, r2, r3
	ldr r2, [sp, #4]
	add sp, sp, #0xa8
	str r3, [r2]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02089EB0:
	mov r5, #0x1000
	b _0208A8D0
_02089EB8:
	ldrb r3, [sp, #0x30]
	ldrb r0, [sp, #0x32]
	ldrb r2, [sp, #0x31]
	strb r3, [sp, #0x40]
	strb r0, [sp, #0x42]
	ldrb r3, [sp, #0x33]
	ldrb r0, [sp, #0x34]
	strb r2, [sp, #0x41]
	mov r5, #1
	strb r0, [sp, #0x44]
	mov r6, #0
	add r2, sp, #0x56
	strb r3, [sp, #0x43]
	mov r0, #8
_02089EF0:
	strb r6, [r2]
	strb r6, [r2, #1]
	strb r6, [r2, #2]
	strb r6, [r2, #3]
	add r2, r2, #4
	subs r0, r0, #1
	bne _02089EF0
	add r7, sp, #0x41
	b _02089F34
_02089F14:
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r7, r7, #1
	add r5, r5, #1
	add r4, r4, #1
	blx sb
	mov r1, r0
_02089F34:
	cmp r5, #4
	bge _02089F68
	cmp r1, #0
	blt _02089F4C
	cmp r1, #0x80
	blt _02089F54
_02089F4C:
	mov r2, r1
	b _02089F5C
_02089F54:
	ldr r0, _0208AAC8 ; =__upper_mapC
	ldrb r2, [r0, r1]
_02089F5C:
	ldrsb r0, [r7]
	cmp r0, r2
	beq _02089F14
_02089F68:
	sub r0, r5, #3
	cmp r0, #1
	bhi _0208A07C
	cmp r5, #4
	bne _0208A020
	ldr r7, _0208AAC4 ; =__ctype_mapC
	b _02089FA8
_02089F84:
	add r0, sp, #0x56
	strb r1, [r0, r6]
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r6, r6, #1
	add r4, r4, #1
	blx sb
	mov r1, r0
_02089FA8:
	cmp r6, #0x20
	bge _0208A010
	cmp r1, #0
	blt _02089FC0
	cmp r1, #0x80
	blt _02089FC8
_02089FC0:
	mov r0, #0
	b _02089FD4
_02089FC8:
	mov r0, r1, lsl #1
	ldrh r0, [r7, r0]
	and r0, r0, #8
_02089FD4:
	cmp r0, #0
	bne _02089F84
	cmp r1, #0
	blt _02089FEC
	cmp r1, #0x80
	blt _02089FF4
_02089FEC:
	mov r0, #0
	b _0208A000
_02089FF4:
	mov r0, r1, lsl #1
	ldrh r0, [r7, r0]
	and r0, r0, #1
_0208A000:
	cmp r0, #0
	bne _02089F84
	cmp r1, #0x2e
	beq _02089F84
_0208A010:
	cmp r1, #0x29
	movne r5, #0x1000
	bne _0208A8D0
	add r6, r6, #1
_0208A020:
	add r0, sp, #0x56
	mov r1, #0
	strb r1, [r0, r6]
	ldr r1, [sp, #0x28]
	cmp r1, #0
	beq _0208A054
	bl nan
	mov r2, r0
	mov r0, #0
	mov r3, r1
	mov r1, r0
	bl _dsub
	b _0208A058
_0208A054:
	bl nan
_0208A058:
	ldr r2, [sp, #0x2c]
	add r2, r2, r5
	add r3, r6, r2
	ldr r2, [sp, #0x18]
	add r3, r2, r3
	ldr r2, [sp, #4]
	add sp, sp, #0xa8
	str r3, [r2]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208A07C:
	mov r5, #0x1000
	b _0208A8D0
_0208A084:
	cmp r1, #0x2e
	bne _0208A0AC
	mov r5, #0x10
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A0AC:
	cmp r1, #0
	blt _0208A0BC
	cmp r1, #0x80
	blt _0208A0C4
_0208A0BC:
	mov r0, #0
	b _0208A0D4
_0208A0C4:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A0D4:
	cmp r0, #0
	moveq r5, #0x1000
	beq _0208A8D0
	cmp r1, #0x30
	bne _0208A12C
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	cmp r0, #0
	mov r1, r0
	blt _0208A118
	cmp r0, #0x80
	bge _0208A118
	ldr r2, _0208AAC8 ; =__upper_mapC
	ldrb r0, [r2, r0]
_0208A118:
	cmp r0, #0x58
	moveq r5, #0x8000
	moveq sl, #1
	movne r5, #4
	b _0208A8D0
_0208A12C:
	mov r5, #8
	b _0208A8D0
_0208A134:
	cmp r1, #0x30
	movne r5, #8
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A15C:
	cmp r1, #0
	blt _0208A16C
	cmp r1, #0x80
	blt _0208A174
_0208A16C:
	mov r0, #0
	b _0208A184
_0208A174:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A184:
	cmp r0, #0
	bne _0208A1B8
	cmp r1, #0x2e
	movne r5, #0x40
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	mov r5, #0x20
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A1B8:
	ldrb r2, [sp, #0x84]
	cmp r2, #0x14
	ldrhs r0, [sp, #0x1c]
	addhs r0, r0, #1
	strhs r0, [sp, #0x1c]
	bhs _0208A1E4
	add r0, r2, #1
	strb r0, [sp, #0x84]
	add r0, sp, #0x80
	add r0, r0, r2
	strb r1, [r0, #5]
_0208A1E4:
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A200:
	cmp r1, #0
	blt _0208A210
	cmp r1, #0x80
	blt _0208A218
_0208A210:
	mov r0, #0
	b _0208A228
_0208A218:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A228:
	cmp r0, #0
	moveq r5, #0x1000
	movne r5, #0x20
	b _0208A8D0
_0208A238:
	cmp r1, #0
	blt _0208A248
	cmp r1, #0x80
	blt _0208A250
_0208A248:
	mov r0, #0
	b _0208A260
_0208A250:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A260:
	cmp r0, #0
	moveq r5, #0x40
	beq _0208A8D0
	ldrb r3, [sp, #0x84]
	cmp r3, #0x14
	bhs _0208A2A8
	cmp r1, #0x30
	cmpeq r3, #0
	beq _0208A29C
	ldrb r2, [sp, #0x84]
	add r0, sp, #0x80
	add r0, r0, r3
	add r2, r2, #1
	strb r2, [sp, #0x84]
	strb r1, [r0, #5]
_0208A29C:
	ldr r0, [sp, #0x1c]
	sub r0, r0, #1
	str r0, [sp, #0x1c]
_0208A2A8:
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A2C4:
	cmp r1, #0
	blt _0208A2D4
	cmp r1, #0x80
	blt _0208A2DC
_0208A2D4:
	mov r0, r1
	b _0208A2E4
_0208A2DC:
	ldr r0, _0208AAC8 ; =__upper_mapC
	ldrb r0, [r0, r1]
_0208A2E4:
	cmp r0, #0x45
	movne r5, #0x800
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	mov r5, #0x80
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A310:
	cmp r1, #0x2b
	bne _0208A334
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A35C
_0208A334:
	cmp r1, #0x2d
	bne _0208A35C
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	mov r0, #1
	str r0, [sp, #0x24]
_0208A35C:
	mov r5, #0x100
	b _0208A8D0
_0208A364:
	cmp r1, #0
	blt _0208A374
	cmp r1, #0x80
	blt _0208A37C
_0208A374:
	mov r0, #0
	b _0208A38C
_0208A37C:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A38C:
	cmp r0, #0
	moveq r5, #0x1000
	beq _0208A8D0
	cmp r1, #0x30
	movne r5, #0x400
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	mov r5, #0x200
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A3C4:
	cmp r1, #0x30
	movne r5, #0x400
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A3EC:
	cmp r1, #0
	blt _0208A3FC
	cmp r1, #0x80
	blt _0208A404
_0208A3FC:
	mov r0, #0
	b _0208A414
_0208A404:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A414:
	cmp r0, #0
	moveq r5, #0x800
	beq _0208A8D0
	ldr r0, [sp, #0x20]
	sub r2, r1, #0x30
	mov r1, #0xa
	mla r0, r1, r0, r2
	ldr r1, _0208AAD0 ; =0x00007FFF
	str r0, [sp, #0x20]
	cmp r0, r1
	ldrgt r0, [sp, #0xd0]
	movgt r1, #1
	strgt r1, [r0]
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A464:
	cmp sl, #0x20
	bgt _0208A4B4
	bge _0208A788
	cmp sl, #8
	bgt _0208A4A8
	cmp sl, #0
	addge pc, pc, sl, lsl #2
	b _0208A8D0
_0208A484: ; jump table
	b _0208A8D0 ; case 0
	b _0208A4D8 ; case 1
	b _0208A528 ; case 2
	b _0208A8D0 ; case 3
	b _0208A550 ; case 4
	b _0208A8D0 ; case 5
	b _0208A8D0 ; case 6
	b _0208A8D0 ; case 7
	b _0208A660 ; case 8
_0208A4A8:
	cmp sl, #0x10
	beq _0208A73C
	b _0208A8D0
_0208A4B4:
	cmp sl, #0x80
	bgt _0208A4CC
	bge _0208A830
	cmp sl, #0x40
	beq _0208A7D0
	b _0208A8D0
_0208A4CC:
	cmp sl, #0x100
	beq _0208A858
	b _0208A8D0
_0208A4D8:
	mov r1, #0
	add r0, sp, #0x45
	str r0, [sp, #0x14]
	strb r1, [r0]
	strb r1, [r0, #1]
	strb r1, [r0, #2]
	strb r1, [r0, #3]
	strb r1, [r0, #4]
	strb r1, [r0, #5]
	strb r1, [r0, #6]
	strb r1, [r0, #7]
	mov r0, r8
	mov r2, r1
	str r1, [sp, #8]
	mov fp, r1
	mov sl, #2
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A528:
	cmp r1, #0x30
	movne sl, #4
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A550:
	cmp r1, #0
	blt _0208A560
	cmp r1, #0x80
	blt _0208A568
_0208A560:
	mov r0, #0
	b _0208A578
_0208A568:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #0x400
_0208A578:
	cmp r0, #0
	bne _0208A5AC
	cmp r1, #0x2e
	movne sl, #0x10
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	mov sl, #8
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A5AC:
	ldr r2, [sp, #8]
	mov r0, #0xe
	cmp r2, r0
	bhs _0208A644
	mov r0, r2
	add r0, r0, #1
	str r0, [sp, #8]
	ldr r0, [sp, #0x14]
	add r2, fp, fp, lsr #31
	cmp r1, #0
	ldrb r0, [r0, r2, asr #1]
	blt _0208A5EC
	cmp r1, #0x80
	bge _0208A5EC
	ldr r2, _0208AAC8 ; =__upper_mapC
	ldrb r1, [r2, r1]
_0208A5EC:
	cmp r1, #0x41
	subge r1, r1, #0x37
	sublt r1, r1, #0x30
	mov r2, fp, lsr #0x1f
	and r3, r1, #0xff
	rsb r1, r2, fp, lsl #31
	adds r1, r2, r1, ror #31
	moveq r1, r3, lsl #4
	add r2, fp, fp, lsr #31
	orrne r0, r0, r3
	andeq r1, r1, #0xff
	orreq r0, r0, r1
	ldr r1, [sp, #0x14]
	add fp, fp, #1
	strb r0, [r1, r2, asr #1]
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A644:
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A660:
	cmp r1, #0
	blt _0208A670
	cmp r1, #0x80
	blt _0208A678
_0208A670:
	mov r0, #0
	b _0208A688
_0208A678:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #0x400
_0208A688:
	cmp r0, #0
	moveq sl, #0x10
	beq _0208A8D0
	ldr r2, [sp, #8]
	mov r0, #0xe
	cmp r2, r0
	bhs _0208A720
	ldr r0, [sp, #0x14]
	add r2, fp, fp, lsr #31
	cmp r1, #0
	ldrb r0, [r0, r2, asr #1]
	blt _0208A6C8
	cmp r1, #0x80
	bge _0208A6C8
	ldr r2, _0208AAC8 ; =__upper_mapC
	ldrb r1, [r2, r1]
_0208A6C8:
	cmp r1, #0x41
	subge r1, r1, #0x37
	sublt r1, r1, #0x30
	mov r2, fp, lsr #0x1f
	and r3, r1, #0xff
	rsb r1, r2, fp, lsl #31
	adds r1, r2, r1, ror #31
	moveq r1, r3, lsl #4
	add r2, fp, fp, lsr #31
	orrne r0, r0, r3
	andeq r1, r1, #0xff
	orreq r0, r0, r1
	ldr r1, [sp, #0x14]
	add fp, fp, #1
	strb r0, [r1, r2, asr #1]
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A720:
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A73C:
	cmp r1, #0
	blt _0208A74C
	cmp r1, #0x80
	blt _0208A754
_0208A74C:
	mov r0, r1
	b _0208A75C
_0208A754:
	ldr r0, _0208AAC8 ; =__upper_mapC
	ldrb r0, [r0, r1]
_0208A75C:
	cmp r0, #0x50
	movne r5, #0x800
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	mov sl, #0x20
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A788:
	cmp r1, #0x2d
	moveq r0, #1
	streq r0, [sp, #0xc]
	beq _0208A7B0
	cmp r1, #0x2b
	beq _0208A7B0
	mov r0, r8
	mov r2, #1
	blx sb
	sub r4, r4, #1
_0208A7B0:
	mov sl, #0x40
	add r4, r4, #1
	mov r0, r8
	mov r1, #0
	mov r2, r1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A7D0:
	cmp r1, #0
	blt _0208A7E0
	cmp r1, #0x80
	blt _0208A7E8
_0208A7E0:
	mov r0, #0
	b _0208A7F8
_0208A7E8:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A7F8:
	cmp r0, #0
	moveq r5, #0x1000
	beq _0208A8D0
	cmp r1, #0x30
	movne sl, #0x100
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	mov sl, #0x80
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A830:
	cmp r1, #0x30
	movne sl, #0x100
	bne _0208A8D0
	mov r1, #0
	mov r0, r8
	mov r2, r1
	add r4, r4, #1
	blx sb
	mov r1, r0
	b _0208A8D0
_0208A858:
	cmp r1, #0
	blt _0208A868
	cmp r1, #0x80
	blt _0208A870
_0208A868:
	mov r0, #0
	b _0208A880
_0208A870:
	mov r2, r1, lsl #1
	ldr r0, _0208AAC4 ; =__ctype_mapC
	ldrh r0, [r0, r2]
	and r0, r0, #8
_0208A880:
	cmp r0, #0
	moveq r5, #0x800
	beq _0208A8D0
	ldr r0, [sp, #0x10]
	sub r2, r1, #0x30
	mov r1, #0xa
	mla r0, r1, r0, r2
	str r0, [sp, #0x10]
	ldr r1, _0208AAD0 ; =0x00007FFF
	ldr r0, [sp, #0x20]
	add r4, r4, #1
	cmp r0, r1
	ldrgt r0, [sp, #0xd0]
	movgt r1, #1
	strgt r1, [r0]
	mov r1, #0
	mov r0, r8
	mov r2, r1
	blx sb
	mov r1, r0
_0208A8D0:
	ldr r0, [sp]
	cmp r4, r0
	bgt _0208A8F0
	mvn r0, #0
	cmp r1, r0
	beq _0208A8F0
	tst r5, #0x1800
	beq _02089BE4
_0208A8F0:
	cmp r5, #0x8000
	beq _0208A90C
	ldr r0, _0208AAD4 ; =0x00000E2C
	tst r5, r0
	moveq r0, #1
	movne r0, #0
	b _0208A930
_0208A90C:
	sub r0, r4, #1
	cmp r0, #2
	ble _0208A924
	ldr r0, _0208AAD8 ; =0x0000018E
	tst sl, r0
	bne _0208A92C
_0208A924:
	mov r0, #1
	b _0208A930
_0208A92C:
	mov r0, #0
_0208A930:
	cmp r0, #0
	movne r2, #0
	ldrne r0, [sp, #4]
	bne _0208A950
	ldr r0, [sp, #0x2c]
	sub r2, r4, #1
	add r2, r2, r0
	ldr r0, [sp, #4]
_0208A950:
	str r2, [r0]
	mov r0, r8
	mov r2, #1
	blx sb
	cmp sl, #0
	bne _0208AB54
	ldr r0, [sp, #0x24]
	ldrb r2, [sp, #0x84]
	cmp r0, #0
	ldrne r0, [sp, #0x20]
	rsbne r0, r0, #0
	strne r0, [sp, #0x20]
	add r0, sp, #0x85
	add r1, r0, r2
	b _0208A998
_0208A98C:
	ldr r0, [sp, #0x1c]
	add r0, r0, #1
	str r0, [sp, #0x1c]
_0208A998:
	cmp r2, #0
	sub r2, r2, #1
	beq _0208A9B0
	ldrb r0, [r1, #-1]!
	cmp r0, #0x30
	beq _0208A98C
_0208A9B0:
	add r0, r2, #1
	strb r0, [sp, #0x84]
	ands r2, r0, #0xff
	bne _0208A9D4
	add r1, r2, #1
	strb r1, [sp, #0x84]
	add r0, sp, #0x85
	mov r1, #0x30
	strb r1, [r0, r2]
_0208A9D4:
	ldr r1, [sp, #0x20]
	ldr r0, [sp, #0x1c]
	mov r2, #0x8000
	add r0, r1, r0
	rsb r2, r2, #0
	str r0, [sp, #0x20]
	cmp r0, r2
	blt _0208A9FC
	cmp r0, r2, lsr #17
	ble _0208AA08
_0208A9FC:
	ldr r0, [sp, #0xd0]
	mov r1, #1
	str r1, [r0]
_0208AA08:
	ldr r0, [sp, #0xd0]
	ldr r0, [r0]
	cmp r0, #0
	beq _0208AA64
	ldr r0, [sp, #0x24]
	cmp r0, #0
	movne r0, #0
	addne sp, sp, #0xa8
	movne r1, r0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x28]
	cmp r0, #0
	ldreq r1, _0208AADC ; =__double_huge
	addeq sp, sp, #0xa8
	ldmeqia r1, {r0, r1}
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0208AADC ; =__double_huge
	mov r0, #0
	ldmia r1, {r2, r3}
	mov r1, r0
	bl _dsub
	add sp, sp, #0xa8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208AA64:
	ldr r1, [sp, #0x20]
	add r0, sp, #0x80
	strh r1, [sp, #0x82]
	bl __dec2num
	mov r4, r0
	mov r6, r1
	mov r0, #0
	mov r1, r0
	mov r2, r4
	mov r3, r6
	bl _dneq
	beq _0208AAE4
	mov r0, r4
	mov r1, r6
	mov r2, #0
	mov r3, #0x100000
	bl _dls
	bhs _0208AAE4
	ldr r0, [sp, #0xd0]
	mov r1, #1
	str r1, [r0]
	b _0208AB10
	.align 2, 0
_0208AABC: .word _020AEEB5
_0208AAC0: .word _020AEEB0
_0208AAC4: .word __ctype_mapC
_0208AAC8: .word __upper_mapC
_0208AACC: .word __float_huge
_0208AAD0: .word 0x00007FFF
_0208AAD4: .word 0x00000E2C
_0208AAD8: .word 0x0000018E
_0208AADC: .word __double_huge
_0208AAE0: .word 0x7FEFFFFF
_0208AAE4:
	ldr r3, _0208AAE0 ; =0x7FEFFFFF
	mov r0, r4
	mov r1, r6
	mvn r2, #0
	bl _dgr
	bls _0208AB10
	ldr r0, [sp, #0xd0]
	mov r2, #1
	ldr r1, _0208AADC ; =__double_huge
	str r2, [r0]
	ldmia r1, {r4, r6}
_0208AB10:
	ldr r0, [sp, #0x28]
	cmp r0, #0
	beq _0208AB44
	ldr r0, _0208AAD4 ; =0x00000E2C
	tst r5, r0
	beq _0208AB44
	mov r0, #0
	mov r1, r0
	mov r2, r4
	mov r3, r6
	bl _dsub
	mov r4, r0
	mov r6, r1
_0208AB44:
	add sp, sp, #0xa8
	mov r0, r4
	mov r1, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208AB54:
	ldr r0, [sp, #0xc]
	add r4, sp, #0x38
	cmp r0, #0
	ldrne r0, [sp, #0x10]
	ldrb r3, [sp, #0x45]
	rsbne r0, r0, #0
	strne r0, [sp, #0x10]
	ldr r1, [sp, #0x10]
	ldr r0, [sp, #8]
	mov r2, #0
	add r0, r1, r0, lsl #2
	str r0, [sp, #0x10]
	mov r1, #0x80
	b _0208AB9C
_0208AB8C:
	ldr r0, [sp, #0x10]
	add r2, r2, #1
	sub r0, r0, #1
	str r0, [sp, #0x10]
_0208AB9C:
	cmp r2, #4
	bhs _0208ABAC
	tst r3, r1, asr r2
	beq _0208AB8C
_0208ABAC:
	adds r5, r2, #1
	beq _0208ABF8
	add r0, sp, #0x4c
	add r3, sp, #0x45
	str r0, [sp, #0x14]
	mov r1, #0
	cmp r0, r3
	blo _0208ABF8
	rsb r6, r5, #8
_0208ABD0:
	ldr r0, [sp, #0x14]
	ldrb r0, [r0]
	orr r2, r1, r0, lsl r5
	mov r1, r0, asr r6
	ldr r0, [sp, #0x14]
	and r1, r1, #0xff
	strb r2, [r0], #-1
	str r0, [sp, #0x14]
	cmp r0, r3
	bhs _0208ABD0
_0208ABF8:
	mov r2, #0
	mov r6, r2
	strb r2, [r4]
	strb r2, [r4, #1]
	strb r2, [r4, #2]
	strb r2, [r4, #3]
	strb r2, [r4, #4]
	strb r2, [r4, #5]
	strb r2, [r4, #6]
	strb r2, [r4, #7]
	mov r3, #0xc
	mov r7, #1
	mov r0, #0xff
	add r1, sp, #0x45
_0208AC30:
	add r5, r2, #8
	cmp r5, #0x34
	ldrb r5, [r1, r6]
	rsbhi r8, r2, #0x34
	and fp, r3, #7
	andhi r5, r5, r0, lsl r8
	andhi r5, r5, #0xff
	mov r8, r5, asr fp
	and sb, r8, #0xff
	ldrb sl, [r4, r7]
	rsb r8, fp, #8
	mov r5, r5, lsl r8
	orr sb, sl, sb
	strb sb, [r4, r7]
	add r7, r7, #1
	add r2, r2, #8
	ldrb r8, [r4, r7]
	and r5, r5, #0xff
	cmp r2, #0x34
	orr r5, r8, r5
	strb r5, [r4, r7]
	add r3, r3, #8
	add r6, r6, #1
	blo _0208AC30
	ldr r0, [sp, #0x10]
	mov r1, #0x800
	add r0, r0, #0xfe
	add r2, r0, #0x300
	rsb r1, r1, #0
	tst r2, r1
	beq _0208ACC8
	ldr r2, [sp, #0xd0]
	mov r3, #1
	mov r0, #0
	add sp, sp, #0xa8
	mov r1, r0
	str r3, [r2]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0208ACC8:
	ldrb r0, [r4, #1]
	mov r2, r2, lsl #0x15
	ldrb r1, [r4]
	orr r0, r0, r2, lsr #17
	strb r0, [r4, #1]
	ldr r0, [sp, #0x28]
	orr r1, r1, r2, lsr #25
	cmp r0, #0
	andne r0, r1, #0xff
	strb r1, [r4]
	orrne r0, r0, #0x80
	strneb r0, [r4]
	mov r3, #0
_0208ACFC:
	rsb r1, r3, #7
	ldrb r2, [r4, r3]
	ldrb r0, [r4, r1]
	strb r0, [r4, r3]
	add r3, r3, #1
	strb r2, [r4, r1]
	cmp r3, #4
	blt _0208ACFC
	ldmia r4, {r0, r1}
	add sp, sp, #0xa8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end __strtold
	.section .exception,4,1,2
_020908DC:
	.byte 0x00, 0xFF, 0x01, 0xD0, 0x00
	.previous
	exception __strtold, 0x124C, _020908DC

	arm_func_start strtold
strtold: ; 0x0208AD28
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	mov r7, r0
	mov r0, #0
	mov r6, r1
	str r0, [sp, #8]
	add r4, sp, #0xc
	str r7, [sp, #4]
	ldr r1, _0208ADFC ; =__StringRead
	add r2, sp, #4
	add r3, sp, #0x10
	sub r0, r0, #0x80000001
	str r4, [sp]
	bl __strtold
	mov r5, r1
	mov r4, r0
	cmp r6, #0
	ldrne r0, [sp, #0x10]
	mov r1, r5
	addne r0, r7, r0
	strne r0, [r6]
	mov r0, r4
	bl fabs
	ldr r2, [sp, #0xc]
	mov r6, r0
	mov r7, r1
	cmp r2, #0
	bne _0208ADE0
	mov r0, #0
	mov r1, r0
	mov r2, r4
	mov r3, r5
	bl _dneq
	beq _0208ADEC
	mov r0, r6
	mov r1, r7
	mov r2, #0
	mov r3, #0x100000
	bl _dls
	blo _0208ADE0
	ldr r3, _0208AE00 ; =0x7FEFFFFF
	mov r0, r6
	mov r1, r7
	mvn r2, #0
	bl _dgr
	bls _0208ADEC
_0208ADE0:
	ldr r0, _0208AE04 ; =errno
	mov r1, #0x22
	str r1, [r0]
_0208ADEC:
	mov r0, r4
	mov r1, r5
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0208ADFC: .word __StringRead
_0208AE00: .word 0x7FEFFFFF
_0208AE04: .word errno
	arm_func_end strtold
	exception strtold, 0x00E1, 0x00500F00

	arm_func_start atof
atof: ; 0x0208AE08
	ldr ip, _0208AE14 ; =strtold
	mov r1, #0
	bx ip
	.align 2, 0
_0208AE14: .word strtold
	arm_func_end atof
	exception atof, 0x0011, 0x00000000

	.rodata
_020AEEB0:
	.byte 0x4E, 0x41, 0x4E, 0x28
	.byte 0x00
_020AEEB5:
	.byte 0x49, 0x4E, 0x46, 0x49, 0x4E, 0x49, 0x54, 0x59, 0x00, 0x00, 0x00
