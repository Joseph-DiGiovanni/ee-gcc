	.file	1 "typeid-null.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	w__C1E
$LFB1:
	.file	2 "typeid-null.cc"
	.ent	w__C1E
w__C1E:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	lw	$3,0($4)
	sd	$31,0($sp)
$LCFI1:
	lw	$2,4($3)
	#nop
	jal	$31,$2
	lw	$2,0($2)
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	w__C1E
$LFE1:
	.p2align 3
	.globl	f__FP1E
$LFB2:
	.ent	f__FP1E
f__FP1E:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI2:
	lw	$3,0($4)
	sd	$31,0($sp)
$LCFI3:
	lw	$2,4($3)
	#nop
	jal	$31,$2
	lw	$2,0($2)
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f__FP1E
$LFE2:
	.rdata
	.align	3
$LC0:
	.ascii	"x\000"
	.text
	.p2align 3
	.globl	g__FPC1Ei
$LFB3:
	.ent	g__FPC1Ei
g__FPC1Ei:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI4:
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L13
	sd	$31,0($sp)
$LCFI5:
	.set	macro
	.set	reorder

	lui	$2,%hi($LC0) # high
	.set	noreorder
	.set	nomacro
	b	$L15
	addiu	$2,$2,%lo($LC0) # low
	.set	macro
	.set	reorder

	.p2align 2
$L13:
	lw	$3,0($4)
	#nop
	lw	$2,4($3)
	#nop
	jal	$31,$2
	lw	$2,0($2)
$L15:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	g__FPC1Ei
$LFE3:

	.comm	__ti1E,8,8
	.rdata
	.align	3
$LC1:
	.ascii	"1E\000"

	.data
	.align	2
	.globl	_GLOBAL_$F$w__C1E
_GLOBAL_$F$w__C1E:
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
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI2-$LFB2
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI4-$LFB3
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE5:
	.4byte	0x0
	.align	0
