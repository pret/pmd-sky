	.include "asm/macros.inc"
	.include "include/semihosted_conso.inc"

	.text

	arm_local_func_start sys_writec
sys_writec: ; 0x020907F4
	str lr, [sp, #-4]!
	mov r1, r0
	mov r0, #3
	swi 0x123456
	ldr pc, [sp], #4
	arm_func_end sys_writec

	arm_local_func_start sys_readc
sys_readc: ; 0x02090808
	str lr, [sp, #-4]!
	mov r1, #0
	mov r0, #7
	swi 0x123456
	ldr pc, [sp], #4
	arm_func_end sys_readc

	arm_func_start __read_console
__read_console: ; 0x0209081C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r2
	ldr r5, [r6]
	mov r7, r1
	cmp r5, #0
	mov r4, #0
	bls _02090864
_02090838:
	bl sys_readc
	and r1, r0, #0xff
	cmp r1, #0xd
	strb r0, [r7, r4]
	cmpne r1, #0xa
	addeq r0, r4, #1
	streq r0, [r6]
	beq _02090864
	add r4, r4, #1
	cmp r4, r5
	blo _02090838
_02090864:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end __read_console
	exception __read_console, 0x0051, 0x00300F00

	arm_func_start __write_console
__write_console: ; 0x0209086C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r5, [r2]
	mov r6, r1
	cmp r5, #0
	mov r4, #0
	bls _02090898
_02090884:
	add r0, r6, r4
	bl sys_writec
	add r4, r4, #1
	cmp r4, r5
	blo _02090884
_02090898:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end __write_console
	exception __write_console, 0x0035, 0x00200700

	arm_func_start __close_console
__close_console: ; 0x020908A0
	mov r0, #0
	bx lr
	arm_func_end __close_console
