	.file	1 "sibcall-clean-vec.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	v__Fi
$LFB1:
	.file	2 "sibcall-clean-vec.cc"
	.ent	v__Fi
v__Fi:
	.frame	$sp,64,$31		# vars= 32, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
$LCFI0:
	sd	$16,32($sp)
$LCFI1:
	move	$16,$4
	sd	$31,48($sp)
$LCFI2:
	sll	$4,$16,3
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	addu	$12,$2,16
	addu	$9,$16,-1
	sw	$16,0($2)
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L55
	move	$8,$12
	.set	macro
	.set	reorder

	lui	$10,%hi(_vt$1D$3ios) # high
	lui	$11,%hi(_vt$1H$3ios) # high
	.p2align 3
$L40:
	addiu	$2,$10,%lo(_vt$1D$3ios) # low
	addu	$3,$8,4
	ld	$4,8($2)
	addiu	$5,$11,%lo(_vt$1H$3ios) # low
	lhu	$7,8($2)
	addu	$9,$9,-1
	ld	$2,%lo(_vt$1D$3ios)($10)
	li	$6,-1			# 0xffffffffffffffff
	sw	$3,0($8)
	sd	$4,8($sp)
	sw	$5,4($8)
	sd	$2,0($sp)
	addu	$8,$8,8
	.set	noreorder
	.set	nomacro
	bne	$9,$6,$L40
	sh	$7,8($sp)
	.set	macro
	.set	reorder

$L55:
	move	$2,$12
	ld	$31,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	v__Fi
$LFE1:
	.p2align 3
	.globl	w__Fv
$LFB2:
	.ent	w__Fv
w__Fv:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI3:
	sd	$31,32($sp)
$LCFI4:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	li	$4,32			# 0x20
	.set	macro
	.set	reorder

	lui	$3,%hi(_vt$1D$3ios) # high
	li	$5,2			# 0x2
	ld	$9,%lo(_vt$1D$3ios)($3)
	addu	$8,$2,16
	addiu	$3,$3,%lo(_vt$1D$3ios) # low
	lui	$4,%hi(_vt$1J$3ios) # high
	ld	$6,8($3)
	li	$10,-1			# 0xffffffffffffffff
	lhu	$7,8($3)
	addiu	$4,$4,%lo(_vt$1J$3ios) # low
	sw	$5,0($2)
	move	$3,$8
	li	$5,1			# 0x1
	.p2align 3
$L96:
	sd	$6,8($sp)
	addu	$2,$3,4
	sw	$2,0($3)
	addu	$5,$5,-1
	sw	$4,4($3)
	sd	$9,0($sp)
	addu	$3,$3,8
	.set	noreorder
	.set	nomacro
	bne	$5,$10,$L96
	sh	$7,8($sp)
	.set	macro
	.set	reorder

	move	$2,$8
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	w__Fv
$LFE2:
	.weak	_vt$1J$3ios
	.rdata
	.align	3
	.type	 _vt$1J$3ios,@object
	.size	 _vt$1J$3ios,16
_vt$1J$3ios:
	.half	-4
	.half	0
	.word	__tf1J
	.half	-4
	.half	0
	.word	_$_1J
	.weak	_vt$1H$3ios
	.align	3
	.type	 _vt$1H$3ios,@object
	.size	 _vt$1H$3ios,16
_vt$1H$3ios:
	.half	-4
	.half	0
	.word	__tf1H
	.half	-4
	.half	0
	.word	_$_1H
	.weak	_vt$1D$3ios
	.align	3
	.type	 _vt$1D$3ios,@object
	.size	 _vt$1D$3ios,16
_vt$1D$3ios:
	.half	-4
	.half	0
	.word	__tf1D
	.half	-4
	.half	0
	.word	_$_1D

	.comm	__ti1J,16,8
	.align	3
$LC0:
	.ascii	"1J\000"
	.align	3
$LC1:
	.word	__ti1D
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x40
	.text
	.p2align 3
	.weak	__tf1J
$LFB3:
	.ent	__tf1J
__tf1J:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI5:
	lui	$3,%hi(__ti1J) # high
	sd	$16,0($sp)
$LCFI6:
	lw	$2,%lo(__ti1J)($3)
	addiu	$16,$3,%lo(__ti1J) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L126
	sd	$31,16($sp)
$LCFI7:
	.set	macro
	.set	reorder

	jal	__tf1D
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

$L126:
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

	.end	__tf1J
$LFE3:
	.p2align 3
	.weak	_$_1J
$LFB4:
	.ent	_$_1J
_$_1J:
	.frame	$sp,80,$31		# vars= 32, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
$LCFI8:
	lui	$2,%hi(_vt$1J$3ios) # high
	sd	$17,48($sp)
$LCFI9:
	sd	$16,32($sp)
$LCFI10:
	move	$17,$5
	sd	$31,64($sp)
$LCFI11:
	move	$16,$4
	addiu	$4,$2,%lo(_vt$1J$3ios) # low
	lw	$7,0($16)
	#nop
	move	$9,$7
	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L98
	sw	$4,0($7)
	.set	macro
	.set	reorder

	lhu	$3,8($4)
	addu	$5,$sp,16
	ld	$6,%lo(_vt$1J$3ios)($2)
	ld	$4,8($4)
	addu	$2,$7,-4
	subu	$2,$16,$2
	sd	$6,16($sp)
	sd	$4,24($sp)
	addu	$3,$3,$2
	sw	$5,0($7)
	sh	$3,24($sp)
$L98:
	lui	$7,%hi(_vt$1D$3ios) # high
	addu	$4,$9,-4
	addiu	$2,$7,%lo(_vt$1D$3ios) # low
	subu	$4,$16,$4
	sw	$2,0($9)
	andi	$8,$17,0x2
	lhu	$3,8($2)
	ld	$6,8($2)
	ld	$5,%lo(_vt$1D$3ios)($7)
	addu	$3,$3,$4
	sd	$6,8($sp)
	sd	$5,0($sp)
	sh	$3,8($sp)
	.set	noreorder
	.set	nomacro
	beq	$8,$0,$L102
	sw	$sp,0($9)
	.set	macro
	.set	reorder

	move	$4,$9
	.set	noreorder
	.set	nomacro
	jal	_$_3ios
	move	$5,$0
	.set	macro
	.set	reorder

$L102:
	andi	$2,$17,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L127
	ld	$31,64($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$16
	.set	macro
	.set	reorder

	ld	$31,64($sp)
$L127:
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	_$_1J
$LFE4:

	.comm	__ti1H,16,8
	.rdata
	.align	3
$LC2:
	.ascii	"1H\000"
	.text
	.p2align 3
	.weak	__tf1H
$LFB5:
	.ent	__tf1H
__tf1H:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI12:
	lui	$3,%hi(__ti1H) # high
	sd	$16,0($sp)
$LCFI13:
	lw	$2,%lo(__ti1H)($3)
	addiu	$16,$3,%lo(__ti1H) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L129
	sd	$31,16($sp)
$LCFI14:
	.set	macro
	.set	reorder

	jal	__tf1D
	lui	$5,%hi($LC2) # high
	lui	$6,%hi($LC1) # high
	addiu	$5,$5,%lo($LC2) # low
	addiu	$6,$6,%lo($LC1) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,1			# 0x1
	.set	macro
	.set	reorder

$L129:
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

	.end	__tf1H
$LFE5:
	.p2align 3
	.weak	_$_1H
$LFB6:
	.ent	_$_1H
_$_1H:
	.frame	$sp,80,$31		# vars= 32, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
$LCFI15:
	lui	$2,%hi(_vt$1H$3ios) # high
	sd	$17,48($sp)
$LCFI16:
	sd	$16,32($sp)
$LCFI17:
	move	$17,$5
	sd	$31,64($sp)
$LCFI18:
	move	$16,$4
	addiu	$4,$2,%lo(_vt$1H$3ios) # low
	lw	$7,0($16)
	#nop
	move	$9,$7
	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L42
	sw	$4,0($7)
	.set	macro
	.set	reorder

	lhu	$3,8($4)
	addu	$5,$sp,16
	ld	$6,%lo(_vt$1H$3ios)($2)
	ld	$4,8($4)
	addu	$2,$7,-4
	subu	$2,$16,$2
	sd	$6,16($sp)
	sd	$4,24($sp)
	addu	$3,$3,$2
	sw	$5,0($7)
	sh	$3,24($sp)
$L42:
	lui	$7,%hi(_vt$1D$3ios) # high
	addu	$4,$9,-4
	addiu	$2,$7,%lo(_vt$1D$3ios) # low
	subu	$4,$16,$4
	sw	$2,0($9)
	andi	$8,$17,0x2
	lhu	$3,8($2)
	ld	$6,8($2)
	ld	$5,%lo(_vt$1D$3ios)($7)
	addu	$3,$3,$4
	sd	$6,8($sp)
	sd	$5,0($sp)
	sh	$3,8($sp)
	.set	noreorder
	.set	nomacro
	beq	$8,$0,$L46
	sw	$sp,0($9)
	.set	macro
	.set	reorder

	move	$4,$9
	.set	noreorder
	.set	nomacro
	jal	_$_3ios
	move	$5,$0
	.set	macro
	.set	reorder

$L46:
	andi	$2,$17,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L130
	ld	$31,64($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$16
	.set	macro
	.set	reorder

	ld	$31,64($sp)
$L130:
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	_$_1H
$LFE6:

	.comm	__ti1D,16,8
	.rdata
	.align	3
$LC3:
	.ascii	"1D\000"
	.align	3
$LC4:
	.word	__ti3ios
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x60
	.text
	.p2align 3
	.weak	__tf1D
$LFB7:
	.ent	__tf1D
__tf1D:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI19:
	lui	$3,%hi(__ti1D) # high
	sd	$16,0($sp)
$LCFI20:
	lw	$2,%lo(__ti1D)($3)
	addiu	$16,$3,%lo(__ti1D) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L132
	sd	$31,16($sp)
$LCFI21:
	.set	macro
	.set	reorder

	jal	__tf3ios
	lui	$5,%hi($LC3) # high
	lui	$6,%hi($LC4) # high
	addiu	$5,$5,%lo($LC3) # low
	addiu	$6,$6,%lo($LC4) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,1			# 0x1
	.set	macro
	.set	reorder

$L132:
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

	.end	__tf1D
$LFE7:
	.p2align 3
	.weak	_$_1D
$LFB8:
	.ent	_$_1D
_$_1D:
	.frame	$sp,64,$31		# vars= 16, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
$LCFI22:
	lui	$2,%hi(_vt$1D$3ios) # high
	sd	$17,32($sp)
$LCFI23:
	sd	$16,16($sp)
$LCFI24:
	move	$17,$4
	sd	$31,48($sp)
$LCFI25:
	addiu	$4,$2,%lo(_vt$1D$3ios) # low
	move	$16,$5
	lw	$6,0($17)
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L22
	sw	$4,0($6)
	.set	macro
	.set	reorder

	ld	$5,%lo(_vt$1D$3ios)($2)
	lhu	$3,8($4)
	addu	$2,$6,-4
	ld	$4,8($4)
	subu	$2,$17,$2
	addu	$3,$3,$2
	sd	$5,0($sp)
	sd	$4,8($sp)
	sh	$3,8($sp)
	sw	$sp,0($6)
$L22:
	andi	$2,$16,0x2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L133
	andi	$2,$16,0x1
	.set	macro
	.set	reorder

	lw	$4,0($17)
	.set	noreorder
	.set	nomacro
	jal	_$_3ios
	move	$5,$0
	.set	macro
	.set	reorder

	andi	$2,$16,0x1
$L133:
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L134
	ld	$31,48($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$17
	.set	macro
	.set	reorder

	ld	$31,48($sp)
$L134:
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	_$_1D
$LFE8:

	.data
	.align	2
	.globl	_GLOBAL_$F$v__Fi
_GLOBAL_$F$v__Fi:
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
	.byte	0x40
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
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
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
	.4byte	$LCFI5-$LFB3
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x90
	.byte	0x4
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
	.byte	0x50
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
	.byte	0x91
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
	.byte	0x90
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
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
	.4byte	$LCFI12-$LFB5
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI14-$LCFI13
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
	.4byte	$LCFI15-$LFB6
	.byte	0xe
	.byte	0x50
	.byte	0x4
	.4byte	$LCFI16-$LCFI15
	.byte	0x91
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI17-$LCFI16
	.byte	0x90
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI18-$LCFI17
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
	.4byte	$LCFI19-$LFB7
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI20-$LCFI19
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI21-$LCFI20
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
	.4byte	$LCFI22-$LFB8
	.byte	0xe
	.byte	0x40
	.byte	0x4
	.4byte	$LCFI23-$LCFI22
	.byte	0x91
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI24-$LCFI23
	.byte	0x90
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI25-$LCFI24
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE15:
	.4byte	0x0
	.align	0
