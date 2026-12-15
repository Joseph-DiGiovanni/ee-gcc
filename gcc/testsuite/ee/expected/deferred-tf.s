	.file	1 "deferred-tf.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.rdata
	.align	3
$LC0:
	.ascii	"B\000"
	.align	3
$LC1:
	.ascii	"E\000"
	.text
	.p2align 3
	.globl	what__C1E
$LFB1:
	.file	2 "deferred-tf.cc"
	.ent	what__C1E
what__C1E:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi($LC1) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo($LC1) # low
	.set	macro
	.set	reorder

	.end	what__C1E
$LFE1:
	.p2align 3
	.globl	mk__Fv
$LFB2:
	.ent	mk__Fv
mk__Fv:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,0($sp)
$LCFI1:
	.set	noreorder
	.set	nomacro
	jal	__builtin_new
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	lui	$3,%hi(_vt$1B) # high
	move	$4,$2
	addiu	$3,$3,%lo(_vt$1B) # low
	ld	$31,0($sp)
	sw	$3,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	mk__Fv
$LFE2:
	.weak	_vt$1B
	.rdata
	.align	3
	.type	 _vt$1B,@object
	.size	 _vt$1B,24
_vt$1B:
	.half	0
	.half	0
	.word	__tf1B
	.half	0
	.half	0
	.word	_$_1B
	.half	0
	.half	0
	.word	what__C1B
	.weak	_vt$1E
	.align	3
	.type	 _vt$1E,@object
	.size	 _vt$1E,24
_vt$1E:
	.half	0
	.half	0
	.word	__tf1E
	.half	0
	.half	0
	.word	_$_1E
	.half	0
	.half	0
	.word	what__C1E
	.text
	.p2align 3
	.weak	what__C1B
$LFB3:
	.ent	what__C1B
what__C1B:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi($LC0) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo($LC0) # low
	.set	macro
	.set	reorder

	.end	what__C1B
$LFE3:

	.comm	__ti1B,12,8
	.rdata
	.align	3
$LC2:
	.ascii	"1B\000"
	.text
	.p2align 3
	.weak	__tf1B
$LFB4:
	.ent	__tf1B
__tf1B:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI2:
	lui	$3,%hi(__ti1B) # high
	sd	$16,0($sp)
$LCFI3:
	lw	$2,%lo(__ti1B)($3)
	addiu	$16,$3,%lo(__ti1B) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L36
	sd	$31,16($sp)
$LCFI4:
	.set	macro
	.set	reorder

	jal	__tf1E
	lui	$5,%hi($LC2) # high
	lui	$6,%hi(__ti1E) # high
	addiu	$5,$5,%lo($LC2) # low
	addiu	$6,$6,%lo(__ti1E) # low
	.set	noreorder
	.set	nomacro
	jal	__rtti_si
	move	$4,$16
	.set	macro
	.set	reorder

$L36:
	move	$2,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	__tf1B
$LFE4:
	.p2align 3
	.weak	_$_1B
$LFB5:
	.ent	_$_1B
_$_1B:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI5:
	addiu	$2,$2,%lo(_vt$1E) # low
	sd	$31,0($sp)
$LCFI6:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L39
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L39:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1B
$LFE5:
	.p2align 3
	.globl	_$_1E
$LFB6:
	.ent	_$_1E
_$_1E:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI7:
	addiu	$2,$2,%lo(_vt$1E) # low
	sd	$31,0($sp)
$LCFI8:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L7
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L7:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1E
$LFE6:
	.p2align 3
	.globl	__1E
$LFB7:
	.ent	__1E
__1E:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(_vt$1E) # high
	move	$2,$4
	addiu	$3,$3,%lo(_vt$1E) # low
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,0($4)
	.set	macro
	.set	reorder

	.end	__1E
$LFE7:

	.comm	__ti1E,8,8
	.rdata
	.align	3
$LC3:
	.ascii	"1E\000"
	.text
	.p2align 3
	.weak	__tf1E
$LFB8:
	.ent	__tf1E
__tf1E:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI9:
	lui	$3,%hi(__ti1E) # high
	sd	$16,0($sp)
$LCFI10:
	lw	$2,%lo(__ti1E)($3)
	addiu	$16,$3,%lo(__ti1E) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L41
	sd	$31,16($sp)
$LCFI11:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC3) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC3) # low
	.set	macro
	.set	reorder

$L41:
	move	$2,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	__tf1E
$LFE8:

	.data
	.align	2
	.globl	_GLOBAL_$F$what__C1E
_GLOBAL_$F$what__C1E:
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
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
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
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI2-$LFB4
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE7:
	.4byte	$LEFDE9-$LSFDE9
$LSFDE9:
	.4byte	$LSFDE9-__FRAME_BEGIN__
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.byte	0x4
	.4byte	$LCFI5-$LFB5
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE9:
	.4byte	$LEFDE11-$LSFDE11
$LSFDE11:
	.4byte	$LSFDE11-__FRAME_BEGIN__
	.4byte	$LFB6
	.4byte	$LFE6-$LFB6
	.byte	0x4
	.4byte	$LCFI7-$LFB6
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE11:
	.4byte	$LEFDE13-$LSFDE13
$LSFDE13:
	.4byte	$LSFDE13-__FRAME_BEGIN__
	.4byte	$LFB7
	.4byte	$LFE7-$LFB7
	.align	2
$LEFDE13:
	.4byte	$LEFDE15-$LSFDE15
$LSFDE15:
	.4byte	$LSFDE15-__FRAME_BEGIN__
	.4byte	$LFB8
	.4byte	$LFE8-$LFB8
	.byte	0x4
	.4byte	$LCFI9-$LFB8
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE15:
	.4byte	0x0
	.align	0
