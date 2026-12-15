	.file	1 "new-template.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	main
$LFB1:
	.file	2 "new-template.cc"
	.ent	main
main:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI0:
	sd	$17,16($sp)
$LCFI1:
	sd	$16,0($sp)
$LCFI2:
	sd	$31,32($sp)
$LCFI3:
	jal	__main
	.set	noreorder
	.set	nomacro
	jal	__builtin_new
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	move	$17,$2
$LEHB38:
	lw	$16,0($17)
	#nop
	sll	$4,$16,2
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	addu	$5,$16,-1
	addu	$4,$2,16
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L45
	sw	$16,0($2)
	.set	macro
	.set	reorder

	lui	$6,%hi(_vt$4Elem) # high
	addiu	$2,$6,%lo(_vt$4Elem) # low
	.p2align 3
$L53:
	addu	$5,$5,-1
	sw	$2,0($4)
	li	$3,-1			# 0xffffffffffffffff
	addu	$4,$4,4
	.set	noreorder
	.set	nomacro
	bne	$5,$3,$L53
	nop
	.set	macro
	.set	reorder

$LEHE38:
	.set	noreorder
	.set	nomacro
	b	$L52
	lw	$2,0($17)
	.set	macro
	.set	reorder

	.p2align 3
$L39:
	jal	__throw
	.p2align 2
$L45:
	.set	noreorder
	.set	nomacro
	b	$L52
	lw	$2,0($17)
	.set	macro
	.set	reorder

$LEHB49:
	.p2align 2
$L38:
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$17
	.set	macro
	.set	reorder

	b	$L39
$LEHE49:
	.p2align 2
$L49:
	jal	terminate__Fv
	.p2align 2
$L52:
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	main
$LFE1:
	.weak	_vt$4Elem
	.rdata
	.align	3
	.type	 _vt$4Elem,@object
	.size	 _vt$4Elem,16
_vt$4Elem:
	.half	0
	.half	0
	.word	__tf4Elem
	.half	0
	.half	0
	.word	_$_4Elem
	.text
	.p2align 3
	.weak	_$_4Elem
$LFB2:
	.ent	_$_4Elem
_$_4Elem:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$4Elem) # high
	subu	$sp,$sp,16
$LCFI4:
	addiu	$2,$2,%lo(_vt$4Elem) # low
	sd	$31,0($sp)
$LCFI5:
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

	.end	_$_4Elem
$LFE2:

	.comm	__ti4Elem,8,8
	.rdata
	.align	3
$LC0:
	.ascii	"4Elem\000"
	.text
	.p2align 3
	.weak	__tf4Elem
$LFB3:
	.ent	__tf4Elem
__tf4Elem:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI6:
	lui	$3,%hi(__ti4Elem) # high
	sd	$16,0($sp)
$LCFI7:
	lw	$2,%lo(__ti4Elem)($3)
	addiu	$16,$3,%lo(__ti4Elem) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L55
	sd	$31,16($sp)
$LCFI8:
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

$L55:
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

	.end	__tf4Elem
$LFE3:
	.section .gcc_except_table,"aw",@progbits
	.align	2
__EXCEPTION_TABLE__:
	.word	$LEHB38
	.word	$LEHE38
	.word	$L38

	.word	$LEHB49
	.word	$LEHE49
	.word	$L49

$LRTH1:
	.word	-1
	.word	-1


	.data
	.align	2
	.globl	_GLOBAL_$F$main
_GLOBAL_$F$main:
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
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x91
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x90
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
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
	.4byte	$LCFI4-$LFB2
	.byte	0xe
	.byte	0x10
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
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE5:
	.4byte	0x0
	.align	0
