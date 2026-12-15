	.file	1 "eh-reeval.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	thr__Fv
$LFB1:
	.file	2 "eh-reeval.cc"
	.ent	thr__Fv
thr__Fv:
	.frame	$sp,80,$31		# vars= 16, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
$LEHB22:
	subu	$sp,$sp,80
$LCFI0:
	lui	$2,%hi(_vt$1C) # high
	sd	$17,32($sp)
$LCFI1:
	li	$4,4			# 0x4
	sd	$18,48($sp)
$LCFI2:
	addiu	$17,$2,%lo(_vt$1C) # low
	sd	$31,64($sp)
$LCFI3:
	lui	$18,%hi(_vt$1E) # high
	sd	$16,16($sp)
$LCFI4:
	.set	noreorder
	.set	nomacro
	jal	__eh_alloc
	sw	$17,0($sp)
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	b	$L49
	sw	$17,0($16)
	.set	macro
	.set	reorder

$LEHE22:
	.p2align 2
$L23:
	jal	__throw
	.p2align 2
$L49:
	addiu	$2,$18,%lo(_vt$1E) # low
	sw	$2,0($sp)
	lw	$3,0($16)
	#nop
	lw	$2,4($3)
	#nop
	jal	$31,$2
	lui	$6,%hi(_$_1C) # high
	move	$5,$2
	addiu	$6,$6,%lo(_$_1C) # low
	.set	noreorder
	.set	nomacro
	jal	__cp_push_exception
	move	$4,$16
	.set	macro
	.set	reorder

	jal	__throw
	.p2align 2
$L22:
	addiu	$2,$18,%lo(_vt$1E) # low
	.set	noreorder
	.set	nomacro
	b	$L23
	sw	$2,0($sp)
	.set	macro
	.set	reorder

	.end	thr__Fv
$LFE1:
	.p2align 3
	.globl	r__Fi
$LFB2:
	.ent	r__Fi
r__Fi:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI5:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L57
	sd	$31,0($sp)
$LCFI6:
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	r__Fi
	addu	$4,$4,-1
	.set	macro
	.set	reorder

$L57:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	r__Fi
$LFE2:
	.p2align 3
	.globl	q__Fi
$LFB3:
	.ent	q__Fi
q__Fi:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$L60:
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L60
	addu	$4,$4,-1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	q__Fi
$LFE3:
	.weak	_vt$1C
	.rdata
	.align	3
	.type	 _vt$1C,@object
	.size	 _vt$1C,16
_vt$1C:
	.half	0
	.half	0
	.word	__tf1C
	.half	0
	.half	0
	.word	_$_1C
	.weak	_vt$1E
	.align	3
	.type	 _vt$1E,@object
	.size	 _vt$1E,16
_vt$1E:
	.half	0
	.half	0
	.word	__tf1E
	.half	0
	.half	0
	.word	_$_1E
	.text
	.p2align 3
	.weak	_$_1C
$LFB4:
	.ent	_$_1C
_$_1C:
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
	beq	$5,$0,$L20
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L20:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1C
$LFE4:

	.comm	__ti1C,12,8
	.rdata
	.align	3
$LC0:
	.ascii	"1C\000"
	.text
	.p2align 3
	.weak	__tf1C
$LFB5:
	.ent	__tf1C
__tf1C:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI9:
	lui	$3,%hi(__ti1C) # high
	sd	$16,0($sp)
$LCFI10:
	lw	$2,%lo(__ti1C)($3)
	addiu	$16,$3,%lo(__ti1C) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L62
	sd	$31,16($sp)
$LCFI11:
	.set	macro
	.set	reorder

	jal	__tf1E
	lui	$5,%hi($LC0) # high
	lui	$6,%hi(__ti1E) # high
	addiu	$5,$5,%lo($LC0) # low
	addiu	$6,$6,%lo(__ti1E) # low
	.set	noreorder
	.set	nomacro
	jal	__rtti_si
	move	$4,$16
	.set	macro
	.set	reorder

$L62:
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

	.end	__tf1C
$LFE5:
	.p2align 3
	.weak	_$_1E
$LFB6:
	.ent	_$_1E
_$_1E:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI12:
	addiu	$2,$2,%lo(_vt$1E) # low
	sd	$31,0($sp)
$LCFI13:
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

	.comm	__ti1E,8,8
	.rdata
	.align	3
$LC1:
	.ascii	"1E\000"
	.text
	.p2align 3
	.weak	__tf1E
$LFB7:
	.ent	__tf1E
__tf1E:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI14:
	lui	$3,%hi(__ti1E) # high
	sd	$16,0($sp)
$LCFI15:
	lw	$2,%lo(__ti1E)($3)
	addiu	$16,$3,%lo(__ti1E) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L64
	sd	$31,16($sp)
$LCFI16:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC1) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC1) # low
	.set	macro
	.set	reorder

$L64:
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
$LFE7:
	.section .gcc_except_table,"aw",@progbits
	.align	2
__EXCEPTION_TABLE__:
	.word	$LEHB22
	.word	$LEHE22
	.word	$L22

$LRTH1:
	.word	-1
	.word	-1


	.data
	.align	2
	.globl	_GLOBAL_$F$thr__Fv
_GLOBAL_$F$thr__Fv:
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"eh\000"

	.4byte	__EXCEPTION_TABLE__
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
	.byte	0x50
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x91
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x92
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x90
	.byte	0x8
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI5-$LFB2
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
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
	.4byte	$LCFI7-$LFB4
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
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
	.4byte	$LCFI9-$LFB5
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
$LEFDE9:
	.4byte	$LEFDE11-$LSFDE11
$LSFDE11:
	.4byte	$LSFDE11-__FRAME_BEGIN__
	.4byte	$LFB6
	.4byte	$LFE6-$LFB6
	.byte	0x4
	.4byte	$LCFI12-$LFB6
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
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
	.byte	0x4
	.4byte	$LCFI14-$LFB7
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI15-$LCFI14
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI16-$LCFI15
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE13:
	.4byte	0x0
	.align	0
