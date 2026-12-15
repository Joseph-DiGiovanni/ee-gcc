	.file	1 "deferred-cleanup.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f__Fv
$LFB1:
	.file	2 "deferred-cleanup.cc"
	.ent	f__Fv
f__Fv:
	.frame	$sp,96,$31		# vars= 80, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
$LCFI0:
	li	$5,1			# 0x1
	sd	$31,80($sp)
$LCFI1:
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$6,0($sp)
	lui	$9,%hi(_vt$1A$1V) # high
	addiu	$2,$9,%lo(_vt$1A$1V) # low
	lui	$5,%hi(_vt$1V) # high
	sw	$2,0($6)
	addu	$3,$6,-4
	subu	$7,$sp,$3
	lhu	$4,8($2)
	ld	$3,8($2)
	addiu	$5,$5,%lo(_vt$1V) # low
	ld	$8,%lo(_vt$1A$1V)($9)
	addu	$4,$4,$7
	sd	$3,56($sp)
	sd	$8,48($sp)
	sw	$5,0($6)
	ld	$31,80($sp)
	sh	$4,56($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f__Fv
$LFE1:
	.weak	_vt$1A$1V
	.rdata
	.align	3
	.type	 _vt$1A$1V,@object
	.size	 _vt$1A$1V,16
_vt$1A$1V:
	.half	-4
	.half	0
	.word	__tf1A
	.half	-4
	.half	0
	.word	_$_1A
	.weak	_vt$1V
	.align	3
	.type	 _vt$1V,@object
	.size	 _vt$1V,16
_vt$1V:
	.half	0
	.half	0
	.word	__tf1V
	.half	0
	.half	0
	.word	_$_1V

	.comm	__ti1C,16,8
	.align	3
$LC0:
	.ascii	"1C\000"
	.align	3
$LC1:
	.word	__ti1A
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x40
	.text
	.p2align 3
	.weak	__1Ci
$LFB2:
	.ent	__1Ci
__1Ci:
	.frame	$sp,32,$31		# vars= 32, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI2:
	move	$10,$5
	.set	noreorder
	.set	nomacro
	beq	$10,$0,$L25
	move	$7,$4
	.set	macro
	.set	reorder

	lui	$2,%hi(_vt$1V) # high
	addu	$3,$7,44
	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$3,0($7)
	sw	$2,44($7)
$L25:
	lw	$8,0($7)
	lui	$5,%hi(_vt$1A$1V) # high
	addiu	$3,$5,%lo(_vt$1A$1V) # low
	lui	$11,%hi(_vt$1C$1V) # high
	sw	$3,0($8)
	addu	$2,$8,-4
	lhu	$4,8($3)
	subu	$2,$7,$2
	ld	$6,%lo(_vt$1A$1V)($5)
	addiu	$9,$11,%lo(_vt$1C$1V) # low
	ld	$5,8($3)
	addu	$4,$4,$2
	sd	$6,0($sp)
	sd	$5,8($sp)
	sh	$4,8($sp)
	.set	noreorder
	.set	nomacro
	bne	$10,$0,$L36
	sw	$9,0($8)
	.set	macro
	.set	reorder

	ld	$6,%lo(_vt$1C$1V)($11)
	addu	$2,$8,-44
	ld	$4,8($9)
	subu	$2,$7,$2
	lhu	$3,8($9)
	addu	$5,$sp,16
	sd	$4,24($sp)
	sd	$6,16($sp)
	addu	$3,$3,$2
	sw	$5,0($8)
	sh	$3,24($sp)
$L36:
	move	$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	__1Ci
$LFE2:

	.comm	__ti1A,16,8
	.rdata
	.align	3
$LC2:
	.ascii	"1A\000"
	.align	3
$LC3:
	.word	__ti1V
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x60
	.text
	.p2align 3
	.weak	__tf1A
$LFB3:
	.ent	__tf1A
__tf1A:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI3:
	lui	$3,%hi(__ti1A) # high
	sd	$16,0($sp)
$LCFI4:
	lw	$2,%lo(__ti1A)($3)
	addiu	$16,$3,%lo(__ti1A) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L62
	sd	$31,16($sp)
$LCFI5:
	.set	macro
	.set	reorder

	jal	__tf1V
	lui	$5,%hi($LC2) # high
	lui	$6,%hi($LC3) # high
	addiu	$5,$5,%lo($LC2) # low
	addiu	$6,$6,%lo($LC3) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,1			# 0x1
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

	.end	__tf1A
$LFE3:
	.p2align 3
	.weak	_$_1A
$LFB4:
	.ent	_$_1A
_$_1A:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI6:
	move	$8,$4
	sd	$31,16($sp)
$LCFI7:
	lui	$2,%hi(_vt$1A$1V) # high
	addiu	$4,$2,%lo(_vt$1A$1V) # low
	move	$7,$5
	lw	$6,0($8)
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L11
	sw	$4,0($6)
	.set	macro
	.set	reorder

	ld	$5,%lo(_vt$1A$1V)($2)
	lhu	$3,8($4)
	addu	$2,$6,-4
	ld	$4,8($4)
	subu	$2,$8,$2
	addu	$3,$3,$2
	sd	$5,0($sp)
	sd	$4,8($sp)
	sh	$3,8($sp)
	sw	$sp,0($6)
$L11:
	andi	$2,$7,0x2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L12
	lui	$2,%hi(_vt$1V) # high
	.set	macro
	.set	reorder

	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$2,0($6)
$L12:
	andi	$2,$7,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L63
	ld	$31,16($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$8
	.set	macro
	.set	reorder

	ld	$31,16($sp)
$L63:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	_$_1A
$LFE4:
	.p2align 3
	.weak	_$_1V
$LFB5:
	.ent	_$_1V
_$_1V:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1V) # high
	subu	$sp,$sp,16
$LCFI8:
	addiu	$2,$2,%lo(_vt$1V) # low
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

	.end	_$_1V
$LFE5:

	.comm	__ti1V,8,8
	.rdata
	.align	3
$LC4:
	.ascii	"1V\000"
	.text
	.p2align 3
	.weak	__tf1V
$LFB6:
	.ent	__tf1V
__tf1V:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI10:
	lui	$3,%hi(__ti1V) # high
	sd	$16,0($sp)
$LCFI11:
	lw	$2,%lo(__ti1V)($3)
	addiu	$16,$3,%lo(__ti1V) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L65
	sd	$31,16($sp)
$LCFI12:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC4) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC4) # low
	.set	macro
	.set	reorder

$L65:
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

	.end	__tf1V
$LFE6:
	.weak	_vt$1C$1V
	.rdata
	.align	3
	.type	 _vt$1C$1V,@object
	.size	 _vt$1C$1V,16
_vt$1C$1V:
	.half	-44
	.half	0
	.word	__tf1C
	.half	-44
	.half	0
	.word	_$_1C
	.text
	.p2align 3
	.weak	__tf1C
$LFB7:
	.ent	__tf1C
__tf1C:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI13:
	lui	$3,%hi(__ti1C) # high
	sd	$16,0($sp)
$LCFI14:
	lw	$2,%lo(__ti1C)($3)
	addiu	$16,$3,%lo(__ti1C) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L60
	sd	$31,16($sp)
$LCFI15:
	.set	macro
	.set	reorder

	jal	__tf1A
	lui	$5,%hi($LC0) # high
	lui	$6,%hi($LC1) # high
	addiu	$5,$5,%lo($LC0) # low
	addiu	$6,$6,%lo($LC1) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,1			# 0x1
	.set	macro
	.set	reorder

$L60:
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
$LFE7:
	.p2align 3
	.weak	_$_1C
$LFB8:
	.ent	_$_1C
_$_1C:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI16:
	move	$10,$4
	sd	$31,32($sp)
$LCFI17:
	lui	$2,%hi(_vt$1C$1V) # high
	addiu	$4,$2,%lo(_vt$1C$1V) # low
	move	$11,$5
	lw	$7,0($10)
	#nop
	move	$9,$7
	.set	noreorder
	.set	nomacro
	bne	$11,$0,$L16
	sw	$4,0($7)
	.set	macro
	.set	reorder

	lhu	$3,8($4)
	addu	$5,$sp,16
	ld	$6,%lo(_vt$1C$1V)($2)
	ld	$4,8($4)
	addu	$2,$7,-44
	subu	$2,$10,$2
	sd	$6,16($sp)
	sd	$4,24($sp)
	addu	$3,$3,$2
	sw	$5,0($7)
	sh	$3,24($sp)
$L16:
	lui	$7,%hi(_vt$1A$1V) # high
	addu	$4,$9,-4
	addiu	$2,$7,%lo(_vt$1A$1V) # low
	subu	$4,$10,$4
	sw	$2,0($9)
	andi	$8,$11,0x2
	lhu	$3,8($2)
	ld	$6,8($2)
	ld	$5,%lo(_vt$1A$1V)($7)
	addu	$3,$3,$4
	sd	$6,8($sp)
	sd	$5,0($sp)
	sh	$3,8($sp)
	.set	noreorder
	.set	nomacro
	beq	$8,$0,$L20
	sw	$sp,0($9)
	.set	macro
	.set	reorder

	lui	$2,%hi(_vt$1V) # high
	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$2,0($9)
$L20:
	andi	$2,$11,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L66
	ld	$31,32($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$10
	.set	macro
	.set	reorder

	ld	$31,32($sp)
$L66:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	_$_1C
$LFE8:

	.data
	.align	2
	.globl	_GLOBAL_$F$f__Fv
_GLOBAL_$F$f__Fv:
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
	.byte	0x60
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
	.byte	0x20
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI3-$LFB3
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
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI6-$LFB4
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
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
	.4byte	$LCFI8-$LFB5
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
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
	.4byte	$LCFI10-$LFB6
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
$LEFDE11:
	.4byte	$LEFDE13-$LSFDE13
$LSFDE13:
	.4byte	$LSFDE13-__FRAME_BEGIN__
	.4byte	$LFB7
	.4byte	$LFE7-$LFB7
	.byte	0x4
	.4byte	$LCFI13-$LFB7
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI14-$LCFI13
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI15-$LCFI14
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE13:
	.4byte	$LEFDE15-$LSFDE15
$LSFDE15:
	.4byte	$LSFDE15-__FRAME_BEGIN__
	.4byte	$LFB8
	.4byte	$LFE8-$LFB8
	.byte	0x4
	.4byte	$LCFI16-$LFB8
	.byte	0xe
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI17-$LCFI16
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE15:
	.4byte	0x0
	.align	0
