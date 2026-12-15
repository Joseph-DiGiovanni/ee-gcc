	.file	1 "null-check.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f__FPi
	.text
$LFB1:
	.file	2 "null-check.cc"
	.ent	f__FPi
f__FPi:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f__FPi
$LFE1:
	.p2align 3
	.globl	main
	.text
$LFB2:
	.ent	main
main:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$16,0($sp)
$LCFI1:
	sd	$31,16($sp)
$LCFI2:
	jal	__main
	.set	noreorder
	.set	nomacro
	jal	__builtin_new
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	lui	$3,%hi(_vt$1C) # high
	move	$16,$2
	addiu	$3,$3,%lo(_vt$1C) # low
	lh	$4,8($3)
	lw	$5,12($3)
	addu	$4,$16,$4
	.set	noreorder
	.set	nomacro
	jal	$31,$5
	sw	$3,0($16)
	.set	macro
	.set	reorder

	lw	$2,0($16)
	li	$5,3			# 0x3
	lh	$4,16($2)
	lw	$3,20($2)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$3
	addu	$4,$16,$4
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	move	$2,$0
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	main
$LFE2:

	.data
	.align	2
	.globl	_GLOBAL_$F$f__FPi
_GLOBAL_$F$f__FPi:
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
	.byte	0x4
	.4byte	$LCFI0-$LFB2
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE3:
	.4byte	0x0
	.align	0

	.extern	_vt$1C, 24
