	.include "asm/macros.inc"
	.include "include/MSL_Common_wstring.inc"

	.text

	arm_func_start wcslen
wcslen: ; 0x0208B3E8
	mvn r2, #0
_0208B3EC:
	ldrh r1, [r0], #2
	add r2, r2, #1
	cmp r1, #0
	bne _0208B3EC
	mov r0, r2
	bx lr
	arm_func_end wcslen
