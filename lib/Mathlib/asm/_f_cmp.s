	.include "asm/macros.inc"
	.include "include/_f_cmp.inc"

	.text

	arm_func_start _dgr
_dgr: ; 0x0208EEDC
	mov ip, #0x200000
	cmn ip, r1, lsl #1
	bhs _0208EF50
	cmn ip, r3, lsl #1
	bhs _0208EF64
_0208EEF0:
	orrs ip, r3, r1
	bmi _0208EF20
	cmp r1, r3
	cmpeq r0, r2
	movhi r0, #1
	movls r0, #0
	bx lr
_0208EF0C:
	mov r0, #0
	mrs ip, cpsr
	bic ip, ip, #0x20000000
	msr cpsr_f, ip
	bx lr
_0208EF20:
	orr ip, r0, ip, lsl #1
	orrs ip, ip, r2
	moveq r0, #0
	mrs ip, cpsr
	bic ip, ip, #0x20000000
	msr cpsr_f, ip
	bxeq lr
	cmp r3, r1
	cmpeq r2, r0
	movhi r0, #1
	movls r0, #0
	bx lr
_0208EF50:
	bne _0208EF0C
	cmp r0, #0
	bhi _0208EF0C
	cmn ip, r3, lsl #1
	blo _0208EEF0
_0208EF64:
	bne _0208EF0C
	cmp r2, #0
	bhi _0208EF0C
	b _0208EEF0
	arm_func_end _dgr

	; Other names: _d_fle
	arm_func_start _dleq
_dleq: ; 0x0208EF74
	mov ip, #0x200000
	cmn ip, r1, lsl #1
	bhs _0208EFF4
	cmn ip, r3, lsl #1
	bhs _0208F008
_0208EF88:
	orrs ip, r3, r1
	bmi _0208EFBC
	cmp r1, r3
	cmpeq r0, r2
	movls r0, #1
	movhi r0, #0
	bx lr
_0208EFA4:
	mov r0, #0
	mrs ip, cpsr
	bic ip, ip, #0x40000000
	orr ip, ip, #0x20000000
	msr cpsr_f, ip
	bx lr
_0208EFBC:
	orr ip, r0, ip, lsl #1
	orrs ip, ip, r2
	moveq r0, #1
	bne _0208EFE0
	mrs ip, cpsr
	bic ip, ip, #0x20000000
	orr ip, ip, #0x40000000
	msr cpsr_f, ip
	bxeq lr
_0208EFE0:
	cmp r3, r1
	cmpeq r2, r0
	movls r0, #1
	movhi r0, #0
	bx lr
_0208EFF4:
	bne _0208EFA4
	cmp r0, #0
	bhi _0208EFA4
	cmn ip, r3, lsl #1
	blo _0208EF88
_0208F008:
	bne _0208EFA4
	cmp r2, #0
	bhi _0208EFA4
	b _0208EF88
	arm_func_end _dleq

	; Other names: _d_flt
	arm_func_start _dls
_dls: ; 0x0208F018
	mov ip, #0x200000
	cmn ip, r1, lsl #1
	bhs _0208F090
	cmn ip, r3, lsl #1
	bhs _0208F0A4
_0208F02C:
	orrs ip, r3, r1
	bmi _0208F05C
	cmp r1, r3
	cmpeq r0, r2
	movlo r0, #1
	movhs r0, #0
	bx lr
_0208F048:
	mov r0, #0
	mrs ip, cpsr
	orr ip, ip, #0x20000000
	msr cpsr_f, ip
	bx lr
_0208F05C:
	orr ip, r0, ip, lsl #1
	orrs ip, ip, r2
	moveq r0, #0
	bne _0208F07C
	mrs ip, cpsr
	orr ip, ip, #0x20000000
	msr cpsr_f, ip
	bxeq lr
_0208F07C:
	cmp r3, r1
	cmpeq r2, r0
	movlo r0, #1
	movhs r0, #0
	bx lr
_0208F090:
	bne _0208F048
	cmp r0, #0
	bhi _0208F048
	cmn ip, r3, lsl #1
	blo _0208F02C
_0208F0A4:
	bne _0208F048
	cmp r2, #0
	bhi _0208F048
	b _0208F02C
	arm_func_end _dls

	; Other names: _d_feq
	arm_func_start _deq
_deq: ; 0x0208F0B4
	mov ip, #0x200000
	cmn ip, r1, lsl #1
	bhs _0208F11C
	cmn ip, r3, lsl #1
	bhs _0208F130
_0208F0C8:
	orrs ip, r3, r1
	bmi _0208F0F8
	cmp r1, r3
	cmpeq r0, r2
	moveq r0, #1
	movne r0, #0
	bx lr
_0208F0E4:
	mov r0, #0
	mrs ip, cpsr
	bic ip, ip, #0x40000000
	msr cpsr_f, ip
	bx lr
_0208F0F8:
	orr ip, r0, ip, lsl #1
	orrs ip, ip, r2
	moveq r0, #1
	bxeq lr
	cmp r3, r1
	cmpeq r2, r0
	moveq r0, #1
	movne r0, #0
	bx lr
_0208F11C:
	bne _0208F0E4
	cmp r0, #0
	bhi _0208F0E4
	cmn ip, r3, lsl #1
	blo _0208F0C8
_0208F130:
	bne _0208F0E4
	cmp r2, #0
	bhi _0208F0E4
	b _0208F0C8
	arm_func_end _deq

	; Other names: _d_fne
	arm_func_start _dneq
_dneq: ; 0x0208F140
	mov ip, #0x200000
	cmn ip, r1, lsl #1
	bhs _0208F1A8
	cmn ip, r3, lsl #1
	bhs _0208F1BC
_0208F154:
	orrs ip, r3, r1
	bmi _0208F184
	cmp r1, r3
	cmpeq r0, r2
	movne r0, #1
	moveq r0, #0
	bx lr
_0208F170:
	mov r0, #1
	mrs ip, cpsr
	bic ip, ip, #0x40000000
	msr cpsr_f, ip
	bx lr
_0208F184:
	orr ip, r0, ip, lsl #1
	orrs ip, ip, r2
	moveq r0, #0
	bxeq lr
	cmp r3, r1
	cmpeq r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
_0208F1A8:
	bne _0208F170
	cmp r0, #0
	bhi _0208F170
	cmn ip, r3, lsl #1
	blo _0208F154
_0208F1BC:
	bne _0208F170
	cmp r2, #0
	bhi _0208F170
	b _0208F154
	arm_func_end _dneq

	; Other names: _f_flt
	arm_func_start _fls
_fls: ; 0x0208F1CC
	mov r3, #0xff000000
	cmp r3, r0, lsl #1
	cmphs r3, r1, lsl #1
	blo _0208F214
	cmp r0, #0
	bicmi r0, r0, #0x80000000
	rsbmi r0, r0, #0
	cmp r1, #0
	bicmi r1, r1, #0x80000000
	rsbmi r1, r1, #0
	cmp r0, r1
	movlt r0, #1
	movge r0, #0
	mrs ip, cpsr
	orrge ip, ip, #0x20000000
	biclt ip, ip, #0x20000000
	msr cpsr_f, ip
	bx lr
_0208F214:
	mov r0, #0
	mrs ip, cpsr
	orr ip, ip, #0x20000000
	msr cpsr_f, ip
	bx lr
	arm_func_end _fls
