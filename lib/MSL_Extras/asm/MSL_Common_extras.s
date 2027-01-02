	.include "asm/macros.inc"
	.include "include/MSL_Common_extras.inc"

	.text

	arm_func_start stricmp
stricmp: ; 0x0208DE48
	stmdb sp!, {r3, lr}
	ldr r3, _0208DEAC ; =__lower_mapC
_0208DE50:
	ldrb r2, [r0], #1
	cmp r2, #0
	blt _0208DE68
	cmp r2, #0x80
	bge _0208DE68
	ldrb r2, [r3, r2]
_0208DE68:
	ldrb lr, [r1], #1
	and ip, r2, #0xff
	cmp lr, #0
	blt _0208DE84
	cmp lr, #0x80
	bge _0208DE84
	ldrb lr, [r3, lr]
_0208DE84:
	and r2, lr, #0xff
	cmp ip, r2
	mvnlo r0, #0
	ldmloia sp!, {r3, pc}
	movhi r0, #1
	ldmhiia sp!, {r3, pc}
	cmp ip, #0
	bne _0208DE50
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0208DEAC: .word __lower_mapC
	arm_func_end stricmp

	arm_func_start strncasecmp
strncasecmp: ; 0x0208DEB0
	ldr ip, _0208DEB8 ; =__msl_strnicmp
	bx ip
	.align 2, 0
_0208DEB8: .word __msl_strnicmp
	arm_func_end strncasecmp

	arm_func_start strcasecmp
strcasecmp: ; 0x0208DEBC
	ldr ip, _0208DEC4 ; =stricmp
	bx ip
	.align 2, 0
_0208DEC4: .word stricmp
	arm_func_end strcasecmp

	; FP_fastI_v5t_LE.a

	; Other names: _d_add
