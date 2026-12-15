	.file	1 "reach-end-cxx.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	m__Fi
$LFB1:
	.file	2 "reach-end-cxx.cc"
	.ent	m__Fi
m__Fi:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$3,$4
	.set	macro
	.set	reorder

	.end	m__Fi
$LFE1:
	.p2align 3
	.globl	g2__1Si
$LFB2:
	.ent	g2__1Si
g2__1Si:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bnel	$5,$0,$L15
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

$L15:
	j	$31
	.end	g2__1Si
$LFE2:
	.p2align 3
	.globl	t__Fv
$LFB3:
	.ent	t__Fv
t__Fv:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,0($sp)
$LCFI1:
	jal	g__Fv
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	t__Fv
$LFE3:

	.data
	.align	2
	.globl	_GLOBAL_$F$m__Fi
_GLOBAL_$F$m__Fi:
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
	.byte	0x4
	.4byte	$LCFI0-$LFB3
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE5:
	.4byte	0x0
	.align	0
