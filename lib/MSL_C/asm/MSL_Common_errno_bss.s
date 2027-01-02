	.include "asm/macros.inc"
	.include "include/MSL_Common_errno_bss.inc"

	.bss
	.global errno
errno:
	.space 0x4
