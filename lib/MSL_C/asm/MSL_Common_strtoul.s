	.include "asm/macros.inc"
	.include "include/MSL_Common_strtoul.inc"

	.text

	arm_func_start __strtoul
__strtoul: ; 0x0208AE18
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r4, [sp, #0x38]
	movs sb, r0
	ldr r0, [sp, #0x34]
	str r4, [sp, #0x38]
	mov r4, #0
	str r0, [sp, #0x34]
	ldr r0, [sp, #0x38]
	str r1, [sp]
	str r4, [r0]
	mov r0, r4
	str r0, [sp, #4]
	ldr r0, [sp, #0x34]
	mov r1, r4
	str r1, [r0]
	ldr r0, [sp, #0x30]
	str r4, [sp, #8]
	mov r8, r2
	mov r7, r3
	mov r5, r4
	mov sl, r4
	str r0, [sp, #0x30]
	mov r4, #1
	bmi _0208AE98
	cmp sb, #1
	beq _0208AE98
	cmp sb, #0x24
	bgt _0208AE98
	ldr r0, [sp]
	cmp r0, #1
	bge _0208AEA0
_0208AE98:
	mov r4, #0x40
	b _0208AEBC
_0208AEA0:
	ldr r1, [sp, #8]
	mov r0, r7
	mov r3, r1
	mov r2, r1
	add r5, r3, #1
	blx r8
	mov r6, r0
_0208AEBC:
	cmp sb, #0
	beq _0208AED4
	mov r1, sb
	mvn r0, #0
	bl _u32_div_f
	str r0, [sp, #4]
_0208AED4:
	mvn fp, #0
	b _0208B194
_0208AEDC:
	cmp r4, #8
	bgt _0208AF14
	cmp r4, #0
	addge pc, pc, r4, lsl #2
	b _0208B194
_0208AEF0: ; jump table
	b _0208B194 ; case 0
	b _0208AF20 ; case 1
	b _0208AFCC ; case 2
	b _0208B194 ; case 3
	b _0208B008 ; case 4
	b _0208B194 ; case 5
	b _0208B194 ; case 6
	b _0208B194 ; case 7
	b _0208B048 ; case 8
_0208AF14:
	cmp r4, #0x10
	beq _0208B048
	b _0208B194
_0208AF20:
	cmp r6, #0
	blt _0208AF30
	cmp r6, #0x80
	blt _0208AF38
_0208AF30:
	mov r0, #0
	b _0208AF48
_0208AF38:
	ldr r0, _0208B1F8 ; =__ctype_mapC
	mov r1, r6, lsl #1
	ldrh r0, [r0, r1]
	and r0, r0, #0x100
_0208AF48:
	cmp r0, #0
	beq _0208AF74
	mov r1, #0
	mov r0, r7
	mov r2, r1
	blx r8
	mov r6, r0
	ldr r0, [sp, #8]
	add r0, r0, #1
	str r0, [sp, #8]
	b _0208B194
_0208AF74:
	cmp r6, #0x2b
	bne _0208AF98
	mov r1, #0
	mov r0, r7
	mov r2, r1
	add r5, r5, #1
	blx r8
	mov r6, r0
	b _0208AFC4
_0208AF98:
	cmp r6, #0x2d
	bne _0208AFC4
	mov r1, #0
	mov r0, r7
	mov r2, r1
	add r5, r5, #1
	blx r8
	mov r6, r0
	ldr r0, [sp, #0x34]
	mov r1, #1
	str r1, [r0]
_0208AFC4:
	mov r4, #2
	b _0208B194
_0208AFCC:
	cmp sb, #0
	cmpne sb, #0x10
	bne _0208B000
	cmp r6, #0x30
	bne _0208B000
	mov r1, #0
	mov r0, r7
	mov r2, r1
	mov r4, #4
	add r5, r5, #1
	blx r8
	mov r6, r0
	b _0208B194
_0208B000:
	mov r4, #8
	b _0208B194
_0208B008:
	cmp r6, #0x58
	cmpne r6, #0x78
	bne _0208B038
	mov r1, #0
	mov r0, r7
	mov r2, r1
	mov sb, #0x10
	mov r4, #8
	add r5, r5, #1
	blx r8
	mov r6, r0
	b _0208B194
_0208B038:
	cmp sb, #0
	moveq sb, #8
	mov r4, #0x10
	b _0208B194
_0208B048:
	ldr r0, [sp, #4]
	cmp sb, #0
	moveq sb, #0xa
	cmp r0, #0
	bne _0208B06C
	mov r0, fp
	mov r1, sb
	bl _u32_div_f
	str r0, [sp, #4]
_0208B06C:
	cmp r6, #0
	blt _0208B07C
	cmp r6, #0x80
	blt _0208B084
_0208B07C:
	mov r0, #0
	b _0208B094
_0208B084:
	ldr r0, _0208B1F8 ; =__ctype_mapC
	mov r1, r6, lsl #1
	ldrh r0, [r0, r1]
	and r0, r0, #8
_0208B094:
	cmp r0, #0
	beq _0208B0BC
	sub r6, r6, #0x30
	cmp r6, sb
	blt _0208B144
	cmp r4, #0x10
	moveq r4, #0x20
	movne r4, #0x40
	add r6, r6, #0x30
	b _0208B194
_0208B0BC:
	cmp r6, #0
	blt _0208B0CC
	cmp r6, #0x80
	blt _0208B0D4
_0208B0CC:
	mov r0, #0
	b _0208B0E4
_0208B0D4:
	ldr r0, _0208B1F8 ; =__ctype_mapC
	mov r1, r6, lsl #1
	ldrh r0, [r0, r1]
	and r0, r0, #1
_0208B0E4:
	cmp r0, #0
	beq _0208B118
	cmp r6, #0
	blt _0208B0FC
	cmp r6, #0x80
	blt _0208B104
_0208B0FC:
	mov r0, r6
	b _0208B10C
_0208B104:
	ldr r0, _0208B1FC ; =__upper_mapC
	ldrb r0, [r0, r6]
_0208B10C:
	sub r0, r0, #0x37
	cmp r0, sb
	blt _0208B128
_0208B118:
	cmp r4, #0x10
	moveq r4, #0x20
	movne r4, #0x40
	b _0208B194
_0208B128:
	cmp r6, #0
	blt _0208B140
	cmp r6, #0x80
	bge _0208B140
	ldr r0, _0208B1FC ; =__upper_mapC
	ldrb r6, [r0, r6]
_0208B140:
	sub r6, r6, #0x37
_0208B144:
	ldr r0, [sp, #4]
	mov r4, #0x10
	cmp sl, r0
	ldrhi r0, [sp, #0x38]
	movhi r1, #1
	strhi r1, [r0]
	mul r0, sl, sb
	mov sl, r0
	sub r0, fp, r0
	cmp r6, r0
	ldrhi r0, [sp, #0x38]
	movhi r1, #1
	strhi r1, [r0]
	mov r1, #0
	mov r0, r7
	mov r2, r1
	add sl, sl, r6
	add r5, r5, #1
	blx r8
	mov r6, r0
_0208B194:
	ldr r0, [sp]
	cmp r5, r0
	bgt _0208B1B0
	cmp r6, fp
	beq _0208B1B0
	tst r4, #0x60
	beq _0208AEDC
_0208B1B0:
	tst r4, #0x34
	bne _0208B1C8
	ldr r0, [sp, #0x30]
	mov sl, #0
	str sl, [r0]
	b _0208B1DC
_0208B1C8:
	ldr r0, [sp, #8]
	sub r1, r5, #1
	add r1, r1, r0
	ldr r0, [sp, #0x30]
	str r1, [r0]
_0208B1DC:
	mov r0, r7
	mov r1, r6
	mov r2, #1
	blx r8
	mov r0, sl
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0208B1F8: .word __ctype_mapC
_0208B1FC: .word __upper_mapC
	arm_func_end __strtoul
	exception __strtoul, 0x03E9, 0x0060FF00

	arm_func_start strtoul
strtoul: ; 0x0208B200
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x20
	mov r5, r0
	mov lr, #0
	mov r0, r2
	mov r4, r1
	add r2, sp, #0x1c
	str r5, [sp, #0xc]
	str lr, [sp, #0x10]
	str r2, [sp]
	add r1, sp, #0x18
	str r1, [sp, #4]
	add ip, sp, #0x14
	ldr r2, _0208B290 ; =__StringRead
	add r3, sp, #0xc
	sub r1, lr, #0x80000001
	str ip, [sp, #8]
	bl __strtoul
	cmp r4, #0
	ldrne r1, [sp, #0x1c]
	addne r1, r5, r1
	strne r1, [r4]
	ldr r1, [sp, #0x14]
	cmp r1, #0
	beq _0208B27C
	ldr r0, _0208B294 ; =errno
	mov r1, #0x22
	str r1, [r0]
	add sp, sp, #0x20
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0208B27C:
	ldr r1, [sp, #0x18]
	cmp r1, #0
	rsbne r0, r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0208B290: .word __StringRead
_0208B294: .word errno
	arm_func_end strtoul
	exception strtoul, 0x0099, 0x00600300

	arm_func_start strtol
strtol: ; 0x0208B298
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x20
	mov r5, r0
	mov lr, #0
	mov r0, r2
	mov r4, r1
	add r2, sp, #0x1c
	str r5, [sp, #0xc]
	str lr, [sp, #0x10]
	str r2, [sp]
	add r1, sp, #0x18
	str r1, [sp, #4]
	add ip, sp, #0x14
	ldr r2, _0208B358 ; =__StringRead
	add r3, sp, #0xc
	sub r1, lr, #0x80000001
	str ip, [sp, #8]
	bl __strtoul
	cmp r4, #0
	ldrne r1, [sp, #0x1c]
	addne r1, r5, r1
	strne r1, [r4]
	ldr r1, [sp, #0x14]
	cmp r1, #0
	bne _0208B324
	ldr r2, [sp, #0x18]
	cmp r2, #0
	bne _0208B314
	mvn r1, #0x80000000
	cmp r0, r1
	bhi _0208B324
_0208B314:
	cmp r2, #0
	beq _0208B348
	cmp r0, #0x80000000
	bls _0208B348
_0208B324:
	ldr r0, [sp, #0x18]
	ldr r1, _0208B35C ; =errno
	mov r2, #0x22
	cmp r0, #0
	movne r0, #0x80000000
	str r2, [r1]
	add sp, sp, #0x20
	mvneq r0, #0x80000000
	ldmia sp!, {r3, r4, r5, pc}
_0208B348:
	cmp r2, #0
	rsbne r0, r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0208B358: .word __StringRead
_0208B35C: .word errno
	arm_func_end strtol
	exception strtol, 0x00C9, 0x00600300

	arm_func_start atoi
atoi: ; 0x0208B360
	ldr ip, _0208B370 ; =strtol
	mov r1, #0
	mov r2, #0xa
	bx ip
	.align 2, 0
_0208B370: .word strtol
	arm_func_end atoi
	exception atoi, 0x0015, 0x00000000
