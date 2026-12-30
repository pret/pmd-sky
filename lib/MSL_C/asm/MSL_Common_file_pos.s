	.include "asm/macros.inc"
	.include "include/MSL_Common_file_pos.inc"

	.text

	arm_func_start _ftell
_ftell: ; 0x02086CEC
	ldr r1, [r0, #4]
	mov r1, r1, lsl #0x16
	mov r1, r1, lsr #0x1d
	and r1, r1, #0xff
	add r1, r1, #0xff
	and r1, r1, #0xff
	cmp r1, #1
	bhi _02086D18
	ldrb r1, [r0, #0xd]
	cmp r1, #0
	beq _02086D2C
_02086D18:
	ldr r0, _02086D64 ; =errno
	mov r1, #0x28
	str r1, [r0]
	sub r0, r1, #0x29
	bx lr
_02086D2C:
	ldr r1, [r0, #8]
	mov r1, r1, lsl #0x1d
	movs ip, r1, lsr #0x1d
	ldreq r0, [r0, #0x18]
	bxeq lr
	ldr r2, [r0, #0x24]
	ldr r1, [r0, #0x1c]
	ldr r3, [r0, #0x34]
	sub r0, r2, r1
	cmp ip, #3
	add r0, r3, r0
	subhs r1, ip, #2
	subhs r0, r0, r1
	bx lr
	.align 2, 0
_02086D64: .word errno
	arm_func_end _ftell

	arm_func_start ftell
ftell: ; 0x02086D68
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _02086E68 ; =__files
	mov r7, r0
	cmp r7, r1
	moveq r6, #2
	beq _02086DA0
	ldr r0, _02086E6C ; =__files + 0x4C
	cmp r7, r0
	moveq r6, #3
	beq _02086DA0
	ldr r0, _02086E70 ; =__files + 0x98
	cmp r7, r0
	moveq r6, #4
	movne r6, #5
_02086DA0:
	mov r0, #0x18
	mul r4, r6, r0
	ldr r5, _02086E74 ; =__cs
	add r0, r5, r4
	bl OS_TryLockMutex
	cmp r0, #0
	bne _02086DE0
	ldr r0, _02086E78 ; =OSi_ThreadInfo
	ldr r2, _02086E7C ; =__cs_id
	ldr r1, [r0, #4]
	ldr r0, _02086E80 ; =__cs_ref
	ldr r3, [r1, #0x6c]
	mov r1, #1
	str r3, [r2, r6, lsl #2]
	str r1, [r0, r6, lsl #2]
	b _02086E38
_02086DE0:
	ldr r0, _02086E78 ; =OSi_ThreadInfo
	ldr r1, _02086E7C ; =__cs_id
	ldr r0, [r0, #4]
	ldr r1, [r1, r6, lsl #2]
	ldr r0, [r0, #0x6c]
	cmp r1, r0
	bne _02086E10
	ldr r1, _02086E80 ; =__cs_ref
	ldr r0, [r1, r6, lsl #2]
	add r0, r0, #1
	str r0, [r1, r6, lsl #2]
	b _02086E38
_02086E10:
	add r0, r5, r4
	bl OS_LockMutex
	ldr r0, _02086E78 ; =OSi_ThreadInfo
	ldr r2, _02086E7C ; =__cs_id
	ldr r1, [r0, #4]
	ldr r0, _02086E80 ; =__cs_ref
	ldr r3, [r1, #0x6c]
	mov r1, #1
	str r3, [r2, r6, lsl #2]
	str r1, [r0, r6, lsl #2]
_02086E38:
	mov r0, r7
	bl _ftell
	ldr r1, _02086E80 ; =__cs_ref
	mov r7, r0
	ldr r0, [r1, r6, lsl #2]
	subs r0, r0, #1
	str r0, [r1, r6, lsl #2]
	bne _02086E60
	add r0, r5, r4
	bl OS_UnlockMutex
_02086E60:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02086E68: .word __files
_02086E6C: .word __files + 0x4C
_02086E70: .word __files + 0x98
_02086E74: .word __cs
_02086E78: .word OSi_ThreadInfo
_02086E7C: .word __cs_id
_02086E80: .word __cs_ref
	arm_func_end ftell
	exception ftell, 0x011D, 0x00300F00

	arm_func_start _fseek
_fseek: ; 0x02086E84
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r1, [r5, #4]
	mov r4, r2
	mov r1, r1, lsl #0x16
	mov r1, r1, lsr #0x1d
	and r1, r1, #0xff
	cmp r1, #1
	ldreqb r1, [r5, #0xd]
	cmpeq r1, #0
	beq _02086ED0
	ldr r0, _02087068 ; =errno
	mov r1, #0x28
	str r1, [r0]
	sub r0, r1, #0x29
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
_02086ED0:
	ldr r1, [r5, #8]
	mov r1, r1, lsl #0x1d
	mov r1, r1, lsr #0x1d
	cmp r1, #1
	bne _02086F20
	mov r1, #0
	bl __flush_buffer
	cmp r0, #0
	beq _02086F20
	mov r0, #1
	strb r0, [r5, #0xd]
	mov r2, #0
	ldr r0, _02087068 ; =errno
	mov r1, #0x28
	str r2, [r5, #0x28]
	str r1, [r0]
	sub r0, r1, #0x29
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
_02086F20:
	cmp r4, #1
	bne _02086F40
	mov r0, r5
	mov r4, #0
	bl _ftell
	ldr r1, [sp, #0x14]
	add r0, r1, r0
	str r0, [sp, #0x14]
_02086F40:
	cmp r4, #2
	beq _02086FD4
	ldr r0, [r5, #4]
	mov r0, r0, lsl #0x1b
	mov r0, r0, lsr #0x1d
	cmp r0, #3
	beq _02086FD4
	ldr r0, [r5, #8]
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1d
	sub r0, r0, #2
	cmp r0, #1
	bhi _02086FD4
	ldr r2, [sp, #0x14]
	ldr r0, [r5, #0x18]
	cmp r2, r0
	bhs _02086F90
	ldr r0, [r5, #0x34]
	cmp r2, r0
	bhs _02086FA0
_02086F90:
	ldr r0, [r5, #8]
	bic r0, r0, #7
	str r0, [r5, #8]
	b _02086FE0
_02086FA0:
	ldr r1, [r5, #0x1c]
	sub r0, r2, r0
	add r0, r1, r0
	str r0, [r5, #0x24]
	ldr r1, [r5, #0x18]
	ldr r0, [sp, #0x14]
	sub r0, r1, r0
	str r0, [r5, #0x28]
	ldr r0, [r5, #8]
	bic r0, r0, #7
	orr r0, r0, #2
	str r0, [r5, #8]
	b _02086FE0
_02086FD4:
	ldr r0, [r5, #8]
	bic r0, r0, #7
	str r0, [r5, #8]
_02086FE0:
	ldr r0, [r5, #8]
	mov r0, r0, lsl #0x1d
	movs r0, r0, lsr #0x1d
	bne _02087058
	ldr ip, [r5, #0x38]
	cmp ip, #0
	beq _02087044
	ldr r0, [r5]
	ldr r3, [r5, #0x48]
	add r1, sp, #0x14
	mov r2, r4
	blx ip
	cmp r0, #0
	beq _02087044
	mov r0, #1
	strb r0, [r5, #0xd]
	mov r2, #0
	ldr r0, _02087068 ; =errno
	mov r1, #0x28
	str r2, [r5, #0x28]
	str r1, [r0]
	sub r0, r1, #0x29
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
_02087044:
	mov r1, #0
	strb r1, [r5, #0xc]
	ldr r0, [sp, #0x14]
	str r0, [r5, #0x18]
	str r1, [r5, #0x28]
_02087058:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_02087068: .word errno
	arm_func_end _fseek
	exception _fseek, 0x01E9, 0x00400320

	arm_func_start fseek
fseek: ; 0x0208706C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r3, _0208717C ; =__files
	mov sb, r0
	cmp sb, r3
	mov r8, r1
	mov r7, r2
	moveq r6, #2
	beq _020870AC
	ldr r0, _02087180 ; =__files + 0x4C
	cmp sb, r0
	moveq r6, #3
	beq _020870AC
	ldr r0, _02087184 ; =__files + 0x98
	cmp sb, r0
	moveq r6, #4
	movne r6, #5
_020870AC:
	mov r0, #0x18
	mul r4, r6, r0
	ldr r5, _02087188 ; =__cs
	add r0, r5, r4
	bl OS_TryLockMutex
	cmp r0, #0
	bne _020870EC
	ldr r0, _0208718C ; =OSi_ThreadInfo
	ldr r2, _02087190 ; =__cs_id
	ldr r1, [r0, #4]
	ldr r0, _02087194 ; =__cs_ref
	ldr r3, [r1, #0x6c]
	mov r1, #1
	str r3, [r2, r6, lsl #2]
	str r1, [r0, r6, lsl #2]
	b _02087144
_020870EC:
	ldr r0, _0208718C ; =OSi_ThreadInfo
	ldr r1, _02087190 ; =__cs_id
	ldr r0, [r0, #4]
	ldr r1, [r1, r6, lsl #2]
	ldr r0, [r0, #0x6c]
	cmp r1, r0
	bne _0208711C
	ldr r1, _02087194 ; =__cs_ref
	ldr r0, [r1, r6, lsl #2]
	add r0, r0, #1
	str r0, [r1, r6, lsl #2]
	b _02087144
_0208711C:
	add r0, r5, r4
	bl OS_LockMutex
	ldr r0, _0208718C ; =OSi_ThreadInfo
	ldr r2, _02087190 ; =__cs_id
	ldr r1, [r0, #4]
	ldr r0, _02087194 ; =__cs_ref
	ldr r3, [r1, #0x6c]
	mov r1, #1
	str r3, [r2, r6, lsl #2]
	str r1, [r0, r6, lsl #2]
_02087144:
	mov r0, sb
	mov r1, r8
	mov r2, r7
	bl _fseek
	ldr r1, _02087194 ; =__cs_ref
	mov r7, r0
	ldr r0, [r1, r6, lsl #2]
	subs r0, r0, #1
	str r0, [r1, r6, lsl #2]
	bne _02087174
	add r0, r5, r4
	bl OS_UnlockMutex
_02087174:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0208717C: .word __files
_02087180: .word __files + 0x4C
_02087184: .word __files + 0x98
_02087188: .word __cs
_0208718C: .word OSi_ThreadInfo
_02087190: .word __cs_id
_02087194: .word __cs_ref
	arm_func_end fseek
	exception fseek, 0x012D, 0x00403F00

	arm_func_start rewind
rewind: ; 0x02087198
	stmdb sp!, {r4, lr}
	mov r1, #0
	mov r4, r0
	mov r2, r1
	strb r1, [r4, #0xd]
	bl fseek
	mov r0, #0
	strb r0, [r4, #0xd]
	ldmia sp!, {r4, pc}
	arm_func_end rewind
	exception rewind, 0x0025, 0x00100100
