	.file	1 "new-cookie.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f__Fi
$LFB1:
	.file	2 "new-cookie.cc"
	.ent	f__Fi
f__Fi:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$16,0($sp)
$LCFI1:
	move	$16,$4
	sd	$31,16($sp)
$LCFI2:
	sll	$4,$16,2
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	addu	$7,$2,16
	addu	$5,$16,-1
	sw	$16,0($2)
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L31
	move	$4,$7
	.set	macro
	.set	reorder

	lui	$6,%hi(_vt$1B) # high
	addiu	$2,$6,%lo(_vt$1B) # low
	.p2align 3
$L40:
	addu	$5,$5,-1
	sw	$2,0($4)
	li	$3,-1			# 0xffffffffffffffff
	addu	$4,$4,4
	.set	noreorder
	.set	nomacro
	bne	$5,$3,$L40
	nop
	.set	macro
	.set	reorder

$L31:
	move	$2,$7
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f__Fi
$LFE1:
	.p2align 3
	.globl	g__Fi
$LFB2:
	.ent	g__Fi
g__Fi:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI3:
	sd	$16,0($sp)
$LCFI4:
	move	$16,$4
	sd	$31,16($sp)
$LCFI5:
	sll	$4,$16,2
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	sw	$16,0($2)
	ld	$31,16($sp)
	addu	$2,$2,16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g__Fi
$LFE2:
	.p2align 3
	.globl	h__FP1C
$LFB3:
	.ent	h__FP1C
h__FP1C:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI6:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L48
	sd	$31,0($sp)
$LCFI7:
	.set	macro
	.set	reorder

	lw	$2,-16($4)
	#nop
	sll	$2,$2,2
	addu	$2,$4,$2
	.set	noreorder
	.set	nomacro
	beq	$4,$2,$L55
	addu	$3,$4,-16
	.set	macro
	.set	reorder

	.p2align 3
$L51:
	addu	$2,$2,-4
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$2,$L51
$L55:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$3
	.set	macro
	.set	reorder

$L48:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	h__FP1C
$LFE3:
	.weak	_vt$1B
	.rdata
	.align	3
	.type	 _vt$1B,@object
	.size	 _vt$1B,16
_vt$1B:
	.half	0
	.half	0
	.word	__tf1B
	.half	0
	.half	0
	.word	_$_1B
	.text
	.p2align 3
	.weak	_$_1B
$LFB4:
	.ent	_$_1B
_$_1B:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1B) # high
	subu	$sp,$sp,16
$LCFI8:
	addiu	$2,$2,%lo(_vt$1B) # low
	sd	$31,0($sp)
$LCFI9:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L5
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L5:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1B
$LFE4:

	.comm	__ti1B,8,8
	.rdata
	.align	3
$LC0:
	.ascii	"1B\000"
	.text
	.p2align 3
	.weak	__tf1B
$LFB5:
	.ent	__tf1B
__tf1B:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI10:
	lui	$3,%hi(__ti1B) # high
	sd	$16,0($sp)
$LCFI11:
	lw	$2,%lo(__ti1B)($3)
	addiu	$16,$3,%lo(__ti1B) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L57
	sd	$31,16($sp)
$LCFI12:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC0) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC0) # low
	.set	macro
	.set	reorder

$L57:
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
$LFE5:

	.data
	.align	2
	.globl	_GLOBAL_$F$f__Fi
_GLOBAL_$F$f__Fi:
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
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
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
	.4byte	$LCFI3-$LFB2
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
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
	.4byte	$LCFI6-$LFB3
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI8-$LFB4
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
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
	.4byte	$LCFI10-$LFB5
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI12-$LCFI11
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE9:
	.4byte	0x0
	.align	0
