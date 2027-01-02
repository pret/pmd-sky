	.include "asm/macros.inc"
	.include "include/MSL_ARM_critical_regions_bss.inc"

	.bss
	.global __cs_id
__cs_id:
	.space 0x24
	.global __cs_ref
__cs_ref:
	.space 0x24
	.global __cs
__cs:
	.space 0xD8
