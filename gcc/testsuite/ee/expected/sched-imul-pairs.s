	.file	1 "sched-imul-pairs.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	swap_rows__FPUciii
$LFB1:
	.file	2 "sched-imul-pairs.cc"
	.ent	swap_rows__FPUciii
swap_rows__FPUciii:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$7,$5
	addu	$7,$2,$4
	mult	$2,$6,$5
	.set	noreorder
	.set	nomacro
	blez	$5,$L10
	addu	$4,$2,$4
	.set	macro
	.set	reorder

	.p2align 3
$L6:
	lw	$3,0($7)
	addu	$5,$5,-4
	lw	$2,0($4)
	sw	$3,0($4)
	sw	$2,0($7)
	addu	$4,$4,4
	.set	noreorder
	.set	nomacro
	bgtz	$5,$L6
	addu	$7,$7,4
	.set	macro
	.set	reorder

$L10:
	j	$31
	.end	swap_rows__FPUciii
$LFE1:
	.p2align 3
	.globl	swap_rows_n__FPUciiii
$LFB2:
	.ent	swap_rows_n__FPUciiii
swap_rows_n__FPUciiii:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$7,$5
	addu	$7,$2,$4
	mult	$2,$6,$5
	addu	$5,$5,$8
	.set	noreorder
	.set	nomacro
	blez	$5,$L19
	addu	$4,$2,$4
	.set	macro
	.set	reorder

	.p2align 3
$L15:
	lw	$3,0($7)
	addu	$5,$5,-4
	lw	$2,0($4)
	sw	$3,0($4)
	sw	$2,0($7)
	addu	$4,$4,4
	.set	noreorder
	.set	nomacro
	bgtz	$5,$L15
	addu	$7,$7,4
	.set	macro
	.set	reorder

$L19:
	j	$31
	.end	swap_rows_n__FPUciiii
$LFE2:
	.p2align 3
	.globl	div_mul__FPUciii
$LFB3:
	.ent	div_mul__FPUciii
div_mul__FPUciii:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$7,$5
	xori	$2,$5,0x3
	addu	$2,$2,5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	xori	$2,$2,0x7
	addu	$2,$2,9
	xori	$4,$2,0xb
	mflo	$7
	#nop
	.set	noreorder
	.set	nomacro
	blez	$4,$L28
	mult	$6,$6,$5
	.set	macro
	.set	reorder

	.p2align 3
$L24:
	lw	$3,0($7)
	addu	$4,$4,-4
	lw	$2,0($6)
	sw	$3,0($6)
	sw	$2,0($7)
	addu	$6,$6,4
	.set	noreorder
	.set	nomacro
	bgtz	$4,$L24
	addu	$7,$7,4
	.set	macro
	.set	reorder

$L28:
	j	$31
	.end	div_mul__FPUciii
$LFE3:

	.data
	.align	2
	.globl	_GLOBAL_$F$swap_rows__FPUciii
_GLOBAL_$F$swap_rows__FPUciii:
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.byte	0x0
	.byte	0x1
	.byte	0x78
	.byte	0x40
	.byte	0xc
	.byte	0x1d
	.byte	0x0
	.byte	0x9
	.byte	0x40
	.byte	0x1f
	.align	2
$LECIE1:
	.4byte	$LEFDE1-$LSFDE1
$LSFDE1:
	.4byte	$LSFDE1-__FRAME_BEGIN__
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.align	2
$LEFDE5:
	.4byte	0x0
	.align	0
