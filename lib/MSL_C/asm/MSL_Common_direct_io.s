	.include "asm/macros.inc"
	.include "include/MSL_Common_direct_io.inc"

	.text

	arm_func_start fread
fread: ; 0x020866B4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, _020867AC ; =__files
	mov r7, r3
	cmp r7, r4
	moveq r6, #2
	mov sl, r0
	movne r6, #5
	mov r0, #0x18
	mul r4, r6, r0
	ldr r5, _020867B0 ; =__cs
	mov sb, r1
	add r0, r5, r4
	mov r8, r2
	bl OS_TryLockMutex
	cmp r0, #0
	bne _02086718
	ldr r0, _020867B4 ; =OSi_ThreadInfo
	ldr r2, _020867B8 ; =__cs_id
	ldr r1, [r0, #4]
	ldr r0, _020867BC ; =__cs_ref
	ldr r3, [r1, #0x6c]
	mov r1, #1
	str r3, [r2, r6, lsl #2]
	str r1, [r0, r6, lsl #2]
	b _02086770
_02086718:
	ldr r0, _020867B4 ; =OSi_ThreadInfo
	ldr r1, _020867B8 ; =__cs_id
	ldr r0, [r0, #4]
	ldr r1, [r1, r6, lsl #2]
	ldr r0, [r0, #0x6c]
	cmp r1, r0
	bne _02086748
	ldr r1, _020867BC ; =__cs_ref
	ldr r0, [r1, r6, lsl #2]
	add r0, r0, #1
	str r0, [r1, r6, lsl #2]
	b _02086770
_02086748:
	add r0, r5, r4
	bl OS_LockMutex
	ldr r0, _020867B4 ; =OSi_ThreadInfo
	ldr r2, _020867B8 ; =__cs_id
	ldr r1, [r0, #4]
	ldr r0, _020867BC ; =__cs_ref
	ldr r3, [r1, #0x6c]
	mov r1, #1
	str r3, [r2, r6, lsl #2]
	str r1, [r0, r6, lsl #2]
_02086770:
	mov r0, sl
	mov r1, sb
	mov r2, r8
	mov r3, r7
	bl __fread
	ldr r1, _020867BC ; =__cs_ref
	mov r7, r0
	ldr r0, [r1, r6, lsl #2]
	subs r0, r0, #1
	str r0, [r1, r6, lsl #2]
	bne _020867A4
	add r0, r5, r4
	bl OS_UnlockMutex
_020867A4:
	mov r0, r7
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_020867AC: .word __files
_020867B0: .word __cs
_020867B4: .word OSi_ThreadInfo
_020867B8: .word __cs_id
_020867BC: .word __cs_ref
	arm_func_end fread
	exception fread, 0x010D, 0x00407F00

	arm_func_start __fread
__fread: ; 0x020867C0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #4
	mov r7, r3
	mov sb, r0
	mov r8, r1
	mov r0, r7
	mov r1, #0
	mov r4, r2
	bl fwide
	cmp r0, #0
	bne _020867F8
	mov r0, r7
	mvn r1, #0
	bl fwide
_020867F8:
	muls r4, r8, r4
	beq _0208681C
	ldrb r0, [r7, #0xd]
	cmp r0, #0
	bne _0208681C
	ldr r1, [r7, #4]
	mov r0, r1, lsl #0x16
	movs r0, r0, lsr #0x1d
	bne _02086828
_0208681C:
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_02086828:
	mov r0, r1, lsl #0x13
	movs r0, r0, lsr #0x1f
	movne r0, r1, lsl #0x19
	movne r0, r0, lsr #0x1e
	ldr r1, [r7, #8]
	cmpne r0, #2
	mov r6, #1
	mov r0, r1, lsl #0x1d
	movne r6, #0
	movs r0, r0, lsr #0x1d
	bne _0208687C
	ldr r0, [r7, #4]
	mov r0, r0, lsl #0x1b
	mov r0, r0, lsr #0x1d
	tst r0, #1
	beq _0208687C
	bic r0, r1, #7
	orr r0, r0, #2
	str r0, [r7, #8]
	mov r0, #0
	str r0, [r7, #0x28]
_0208687C:
	ldr r0, [r7, #8]
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1d
	cmp r0, #2
	bhs _020868A8
	mov r0, #1
	strb r0, [r7, #0xd]
	mov r0, #0
	add sp, sp, #4
	str r0, [r7, #0x28]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_020868A8:
	ldr r0, [r7, #4]
	mov r0, r0, lsl #0x19
	mov r0, r0, lsr #0x1e
	tst r0, #1
	beq _020868E0
	bl __flush_line_buffered_output_files
	cmp r0, #0
	beq _020868E0
	mov r0, #1
	strb r0, [r7, #0xd]
	mov r0, #0
	add sp, sp, #4
	str r0, [r7, #0x28]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_020868E0:
	cmp r4, #0
	mov r5, #0
	beq _020869A4
	ldr r0, [r7, #8]
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1d
	cmp r0, #3
	blo _020869A4
	mov sl, r5
_02086904:
	mov r0, r7
	mov r1, sl
	bl fwide
	cmp r0, #1
	ldr r0, [r7, #8]
	bne _02086938
	mov r0, r0, lsl #0x1d
	add r0, r7, r0, lsr #28
	ldrh r0, [r0, #0xe]
	add r5, r5, #2
	sub r4, r4, #2
	strh r0, [sb], #2
	b _02086950
_02086938:
	mov r0, r0, lsl #0x1d
	add r0, r7, r0, lsr #29
	ldrb r0, [r0, #0xf]
	add r5, r5, #1
	sub r4, r4, #1
	strb r0, [sb], #1
_02086950:
	ldr r1, [r7, #8]
	cmp r4, #0
	mov r0, r1, lsl #0x1d
	mov r0, r0, lsr #0x1d
	sub r0, r0, #1
	bic r1, r1, #7
	and r0, r0, #7
	orr r0, r1, r0
	str r0, [r7, #8]
	beq _0208698C
	ldr r0, [r7, #8]
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1d
	cmp r0, #3
	bhs _02086904
_0208698C:
	ldr r0, [r7, #8]
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1d
	cmp r0, #2
	ldreq r0, [r7, #0x30]
	streq r0, [r7, #0x28]
_020869A4:
	cmp r4, #0
	beq _02086A68
	ldr r0, [r7, #0x28]
	cmp r0, #0
	cmpeq r6, #0
	beq _02086A68
	mov sl, #0
_020869C0:
	ldr r0, [r7, #0x28]
	cmp r0, #0
	bne _02086A14
	mov r0, r7
	mov r1, sl
	mov r2, sl
	bl __load_buffer
	cmp r0, #0
	beq _02086A14
	cmp r0, #1
	mov r0, #1
	streqb r0, [r7, #0xd]
	beq _02086A04
	ldr r1, [r7, #8]
	bic r1, r1, #7
	str r1, [r7, #8]
	strb r0, [r7, #0xc]
_02086A04:
	mov r0, #0
	str r0, [r7, #0x28]
	mov r4, #0
	b _02086A68
_02086A14:
	ldr r0, [r7, #0x28]
	str r0, [sp]
	cmp r0, r4
	strhi r4, [sp]
	ldr r1, [r7, #0x24]
	ldr r2, [sp]
	mov r0, sb
	bl memcpy
	ldr r2, [sp]
	ldr r0, [r7, #0x24]
	subs r4, r4, r2
	add r0, r0, r2
	str r0, [r7, #0x24]
	ldr r1, [r7, #0x28]
	ldr r0, [sp]
	add sb, sb, r2
	sub r0, r1, r0
	add r5, r5, r2
	str r0, [r7, #0x28]
	cmpne r6, #0
	bne _020869C0
_02086A68:
	cmp r4, #0
	beq _02086AF4
	cmp r6, #0
	bne _02086AF4
	ldr r6, [r7, #0x1c]
	ldr sl, [r7, #0x20]
	add r1, sp, #0
	str sb, [r7, #0x1c]
	mov r0, r7
	mov r2, #1
	str r4, [r7, #0x20]
	bl __load_buffer
	cmp r0, #0
	beq _02086AD4
	cmp r0, #1
	mov r0, #1
	bne _02086ABC
	strb r0, [r7, #0xd]
	mov r0, #0
	str r0, [r7, #0x28]
	b _02086AD4
_02086ABC:
	ldr r1, [r7, #8]
	bic r1, r1, #7
	str r1, [r7, #8]
	strb r0, [r7, #0xc]
	mov r0, #0
	str r0, [r7, #0x28]
_02086AD4:
	ldr r1, [sp]
	mov r0, r7
	str r6, [r7, #0x1c]
	str sl, [r7, #0x20]
	add r5, r5, r1
	bl __prep_buffer
	mov r0, #0
	str r0, [r7, #0x28]
_02086AF4:
	mov r0, r5
	mov r1, r8
	bl _u32_div_f
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end __fread
	exception __fread, 0x0349, 0x00507F00
