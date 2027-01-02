	.include "asm/macros.inc"
	.include "include/_d_dtoull.inc"

	.text

	arm_func_start _ll_ufrom_d
_ll_ufrom_d: ; 0x0208E2E4
	tst r1, #0x80000000
	bne _0208E348
	ldr r2, _0208E36C ; =0x0000043E
	subs r2, r2, r1, lsr #20
	blt _0208E360
	cmp r2, #0x40
	bge _0208E33C
	mov ip, r1, lsl #0xb
	orr ip, ip, #0x80000000
	orr ip, ip, r0, lsr #21
	cmp r2, #0x20
	ble _0208E324
	sub r2, r2, #0x20
	mov r1, #0
	mov r0, ip, lsr r2
	bx lr
_0208E324:
	mov r3, r0, lsl #0xb
	mov r1, ip, lsr r2
	mov r0, r3, lsr r2
	rsb r2, r2, #0x20
	orr r0, r0, ip, lsl r2
	bx lr
_0208E33C:
	mov r1, #0
	mov r0, #0
	bx lr
_0208E348:
	cmn r1, #0x100000
	cmpeq r0, #0
	bhi _0208E360
	mov r1, #0
	mov r0, #0
	bx lr
_0208E360:
	mvn r1, #0
	mvn r0, #0
	bx lr
	.align 2, 0
_0208E36C: .word 0x0000043E
	arm_func_end _ll_ufrom_d

	; Other names: _d_itod
