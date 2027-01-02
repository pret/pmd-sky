	.include "asm/macros.inc"
	.include "include/MSL_Common_wchar_io.inc"

	.text

	arm_func_start fwide
fwide: ; 0x0208B374
	cmp r0, #0
	beq _0208B38C
	ldr r3, [r0, #4]
	mov r2, r3, lsl #0x16
	movs r2, r2, lsr #0x1d
	bne _0208B394
_0208B38C:
	mov r0, #0
	bx lr
_0208B394:
	mov r2, r3, lsl #0x14
	movs r2, r2, lsr #0x1e
	beq _0208B3B4
	cmp r2, #1
	beq _0208B3DC
	cmp r2, #2
	moveq r1, #1
	b _0208B3E0
_0208B3B4:
	cmp r1, #0
	ble _0208B3CC
	bic r2, r3, #0xc00
	orr r2, r2, #0x800
	str r2, [r0, #4]
	b _0208B3E0
_0208B3CC:
	biclt r2, r3, #0xc00
	orrlt r2, r2, #0x400
	strlt r2, [r0, #4]
	b _0208B3E0
_0208B3DC:
	mvn r1, #0
_0208B3E0:
	mov r0, r1
	bx lr
	arm_func_end fwide
