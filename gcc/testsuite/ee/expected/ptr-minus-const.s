	.file	1 "ptr-minus-const.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	c__FPc
$LFB1:
	.file	2 "ptr-minus-const.cc"
	.ent	c__FPc
c__FPc:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$fp,16($sp)
$LCFI1:
	move	$fp,$sp
$LCFI2:
	sw	$4,0($fp)
	lw	$2,0($fp)
	addu	$3,$2,-16
	move	$2,$3
	b	$L2
	b	$L3
	b	$L2
	.p2align 2
$L3:
$L2:
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	c__FPc
$LFE1:
	.p2align 3
	.globl	e__FPc
$LFB2:
	.ent	e__FPc
e__FPc:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI3:
	sd	$fp,16($sp)
$LCFI4:
	move	$fp,$sp
$LCFI5:
	sw	$4,0($fp)
	lw	$2,0($fp)
	addu	$3,$2,-16
	move	$2,$3
	b	$L4
	b	$L5
	b	$L4
	.p2align 2
$L5:
$L4:
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	e__FPc
$LFE2:
	.p2align 3
	.globl	g__FPc
$LFB3:
	.ent	g__FPc
g__FPc:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI6:
	sd	$fp,16($sp)
$LCFI7:
	move	$fp,$sp
$LCFI8:
	sw	$4,0($fp)
	lw	$3,0($fp)
	addu	$2,$3,-16
	lb	$3,0($2)
	move	$2,$3
	b	$L6
	b	$L7
	b	$L6
	.p2align 2
$L7:
$L6:
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	g__FPc
$LFE3:
	.p2align 3
	.globl	u__FUi
$LFB4:
	.ent	u__FUi
u__FUi:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI9:
	sd	$fp,16($sp)
$LCFI10:
	move	$fp,$sp
$LCFI11:
	sw	$4,0($fp)
	lw	$2,0($fp)
	addu	$3,$2,-16
	move	$2,$3
	b	$L8
	b	$L9
	b	$L8
	.p2align 2
$L9:
$L8:
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	u__FUi
$LFE4:

	.data
	.align	2
	.globl	_GLOBAL_$F$c__FPc
_GLOBAL_$F$c__FPc:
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
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI3-$LFB2
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI6-$LFB3
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI9-$LFB4
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE7:
	.4byte	0x0
	.align	0
