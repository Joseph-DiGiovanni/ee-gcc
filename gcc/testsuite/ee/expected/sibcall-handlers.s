	.file	1 "sibcall-handlers.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f__Fv
$LFB1:
	.file	2 "sibcall-handlers.cc"
	.ent	f__Fv
f__Fv:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	li	$5,1			# 0x1
	sd	$31,16($sp)
$LCFI1:
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	move	$4,$sp
	.set	macro
	.set	reorder

	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	li	$5,2			# 0x2
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f__Fv
$LFE1:
	.globl	gi
	.data
	.align	3
	.type	 gi,@object
	.size	 gi,8
gi:
	.space	8
	.text
	.p2align 3
	.globl	main
$LFB2:
	.ent	main
main:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI2:
	sd	$31,16($sp)
$LCFI3:
	jal	__main
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	li	$5,2			# 0x2
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	main
$LFE2:
	.p2align 3
	.globl	_GLOBAL_$D$f__Fv
$LFB3:
	.ent	_GLOBAL_$D$f__Fv
_GLOBAL_$D$f__Fv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(_vt$1R) # high
	lui	$2,%hi(gi) # high
	addiu	$3,$3,%lo(_vt$1R) # low
	addiu	$4,$2,%lo(gi) # low
	sw	$3,%lo(gi)($2)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,4($4)
	.set	macro
	.set	reorder

	.end	_GLOBAL_$D$f__Fv
$LFE3:
	.p2align 3
	.weak	__1I
$LFB4:
	.ent	__1I
__1I:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(_vt$1I$1H) # high
	lui	$5,%hi(_vt$1I) # high
	move	$2,$4
	addiu	$3,$3,%lo(_vt$1I$1H) # low
	addiu	$5,$5,%lo(_vt$1I) # low
	sw	$3,4($2)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,0($2)
	.set	macro
	.set	reorder

	.end	__1I
$LFE4:
	.p2align 3
	.globl	_GLOBAL_$I$f__Fv
$LFB5:
	.ent	_GLOBAL_$I$f__Fv
_GLOBAL_$I$f__Fv:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI4:
	lui	$4,%hi(gi) # high
	sd	$31,0($sp)
$LCFI5:
	.set	noreorder
	.set	nomacro
	jal	__1I
	addiu	$4,$4,%lo(gi) # low
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_GLOBAL_$I$f__Fv
$LFE5:
	.weak	_vt$1I$1H
	.rdata
	.align	3
	.type	 _vt$1I$1H,@object
	.size	 _vt$1I$1H,16
_vt$1I$1H:
	.half	-4
	.half	0
	.word	__tf1I
	.half	-4
	.half	0
	.word	_$_1I
	.weak	_vt$1I
	.align	3
	.type	 _vt$1I,@object
	.size	 _vt$1I,16
_vt$1I:
	.half	0
	.half	0
	.word	__tf1I
	.half	0
	.half	0
	.word	_$_1I
	.weak	_vt$1R
	.align	3
	.type	 _vt$1R,@object
	.size	 _vt$1R,16
_vt$1R:
	.half	0
	.half	0
	.word	__tf1R
	.half	0
	.half	0
	.word	_$_1R

	.comm	__ti1I,16,8
	.align	3
$LC0:
	.ascii	"1I\000"
	.align	3
$LC1:
	.word	__ti1G
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x40
	.word	__ti1H
	.byte	0x4
	.byte	0x0
	.byte	0x0
	.byte	0x40
	.text
	.p2align 3
	.weak	__tf1I
$LFB6:
	.ent	__tf1I
__tf1I:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI6:
	lui	$3,%hi(__ti1I) # high
	sd	$16,0($sp)
$LCFI7:
	lw	$2,%lo(__ti1I)($3)
	addiu	$16,$3,%lo(__ti1I) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L146
	sd	$31,16($sp)
$LCFI8:
	.set	macro
	.set	reorder

	jal	__tf1H
	jal	__tf1G
	lui	$5,%hi($LC0) # high
	lui	$6,%hi($LC1) # high
	addiu	$5,$5,%lo($LC0) # low
	addiu	$6,$6,%lo($LC1) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,2			# 0x2
	.set	macro
	.set	reorder

$L146:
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

	.end	__tf1I
$LFE6:
	.p2align 3
	.weak	_$_1I
$LFB7:
	.ent	_$_1I
_$_1I:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI9:
	lui	$2,%hi(_vt$1R) # high
	addiu	$2,$2,%lo(_vt$1R) # low
	sd	$31,0($sp)
$LCFI10:
	andi	$5,$5,0x1
	sw	$2,0($4)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L95
	sw	$2,4($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L95:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1I
$LFE7:

	.comm	__ti1H,12,8
	.rdata
	.align	3
$LC2:
	.ascii	"1H\000"
	.text
	.p2align 3
	.weak	__tf1H
$LFB8:
	.ent	__tf1H
__tf1H:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI11:
	lui	$3,%hi(__ti1H) # high
	sd	$16,0($sp)
$LCFI12:
	lw	$2,%lo(__ti1H)($3)
	addiu	$16,$3,%lo(__ti1H) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L148
	sd	$31,16($sp)
$LCFI13:
	.set	macro
	.set	reorder

	jal	__tf1R
	lui	$5,%hi($LC2) # high
	lui	$6,%hi(__ti1R) # high
	addiu	$5,$5,%lo($LC2) # low
	addiu	$6,$6,%lo(__ti1R) # low
	.set	noreorder
	.set	nomacro
	jal	__rtti_si
	move	$4,$16
	.set	macro
	.set	reorder

$L148:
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
$LFE8:

	.comm	__ti1G,12,8
	.rdata
	.align	3
$LC3:
	.ascii	"1G\000"
	.text
	.p2align 3
	.weak	__tf1G
$LFB9:
	.ent	__tf1G
__tf1G:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI14:
	lui	$3,%hi(__ti1G) # high
	sd	$16,0($sp)
$LCFI15:
	lw	$2,%lo(__ti1G)($3)
	addiu	$16,$3,%lo(__ti1G) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L150
	sd	$31,16($sp)
$LCFI16:
	.set	macro
	.set	reorder

	jal	__tf1R
	lui	$5,%hi($LC3) # high
	lui	$6,%hi(__ti1R) # high
	addiu	$5,$5,%lo($LC3) # low
	addiu	$6,$6,%lo(__ti1R) # low
	.set	noreorder
	.set	nomacro
	jal	__rtti_si
	move	$4,$16
	.set	macro
	.set	reorder

$L150:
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

	.end	__tf1G
$LFE9:
	.p2align 3
	.weak	_$_1R
$LFB10:
	.ent	_$_1R
_$_1R:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1R) # high
	subu	$sp,$sp,16
$LCFI17:
	addiu	$2,$2,%lo(_vt$1R) # low
	sd	$31,0($sp)
$LCFI18:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L75
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L75:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1R
$LFE10:

	.comm	__ti1R,8,8
	.rdata
	.align	3
$LC4:
	.ascii	"1R\000"
	.text
	.p2align 3
	.weak	__tf1R
$LFB11:
	.ent	__tf1R
__tf1R:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI19:
	lui	$3,%hi(__ti1R) # high
	sd	$16,0($sp)
$LCFI20:
	lw	$2,%lo(__ti1R)($3)
	addiu	$16,$3,%lo(__ti1R) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L152
	sd	$31,16($sp)
$LCFI21:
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

$L152:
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

	.end	__tf1R
$LFE11:

	.comm	__ti1C,16,8
	.rdata
	.align	3
$LC5:
	.ascii	"1C\000"
	.align	3
$LC6:
	.word	__ti1A
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x40
	.word	__ti1B
	.byte	0x4
	.byte	0x0
	.byte	0x0
	.byte	0x40
	.text
	.p2align 3
	.weak	__1Ci
$LFB12:
	.ent	__1Ci
__1Ci:
	.frame	$sp,48,$31		# vars= 48, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI22:
	move	$24,$5
	.set	noreorder
	.set	nomacro
	beq	$24,$0,$L32
	move	$12,$4
	.set	macro
	.set	reorder

	lui	$2,%hi(_vt$1V) # high
	addu	$3,$12,12
	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$3,0($12)
	sw	$2,12($12)
	sw	$3,4($12)
$L32:
	lw	$13,0($12)
	lui	$3,%hi(_vt$1A$1V) # high
	addiu	$2,$3,%lo(_vt$1A$1V) # low
	lw	$9,4($12)
	sw	$2,0($13)
	lui	$11,%hi(_vt$1B$1V) # high
	lhu	$8,8($2)
	addiu	$7,$11,%lo(_vt$1B$1V) # low
	ld	$6,8($2)
	subu	$5,$12,$9
	ld	$4,%lo(_vt$1A$1V)($3)
	addu	$5,$5,12
	sd	$6,8($sp)
	addu	$3,$13,-4
	sd	$4,0($sp)
	subu	$3,$12,$3
	sw	$sp,0($13)
	addu	$10,$sp,16
	sw	$7,0($9)
	lui	$15,%hi(_vt$1C$1V) # high
	lhu	$2,8($7)
	addu	$8,$8,$3
	ld	$4,8($7)
	addiu	$14,$15,%lo(_vt$1C$1V) # low
	ld	$6,%lo(_vt$1B$1V)($11)
	addu	$2,$2,$5
	sd	$4,24($sp)
	sd	$6,16($sp)
	sw	$10,0($9)
	sh	$8,8($sp)
	sh	$2,24($sp)
	.set	noreorder
	.set	nomacro
	bne	$24,$0,$L54
	sw	$14,0($13)
	.set	macro
	.set	reorder

	ld	$6,%lo(_vt$1C$1V)($15)
	addu	$2,$13,-12
	ld	$4,8($14)
	subu	$2,$12,$2
	lhu	$3,8($14)
	addu	$5,$sp,32
	sd	$4,40($sp)
	sd	$6,32($sp)
	addu	$3,$3,$2
	sw	$5,0($13)
	sh	$3,40($sp)
$L54:
	move	$2,$12
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	__1Ci
$LFE12:
	.p2align 3
	.weak	_$_1C
$LFB13:
	.ent	_$_1C
_$_1C:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI23:
	move	$10,$4
	sd	$31,32($sp)
$LCFI24:
	lui	$2,%hi(_vt$1C$1V) # high
	addiu	$4,$2,%lo(_vt$1C$1V) # low
	move	$12,$5
	lw	$7,0($10)
	#nop
	move	$11,$7
	.set	noreorder
	.set	nomacro
	bne	$12,$0,$L20
	sw	$4,0($7)
	.set	macro
	.set	reorder

	lhu	$3,8($4)
	addu	$5,$sp,16
	ld	$6,%lo(_vt$1C$1V)($2)
	ld	$4,8($4)
	addu	$2,$7,-12
	subu	$2,$10,$2
	sd	$6,16($sp)
	sd	$4,24($sp)
	addu	$3,$3,$2
	sw	$5,0($7)
	sh	$3,24($sp)
$L20:
	lw	$4,4($10)
	lui	$8,%hi(_vt$1B$1V) # high
	addiu	$3,$8,%lo(_vt$1B$1V) # low
	lui	$9,%hi(_vt$1A$1V) # high
	sw	$3,0($4)
	addiu	$5,$9,%lo(_vt$1A$1V) # low
	lhu	$6,8($3)
	subu	$2,$10,$4
	ld	$7,%lo(_vt$1B$1V)($8)
	addu	$2,$2,12
	ld	$8,8($3)
	addu	$6,$6,$2
	sd	$7,0($sp)
	addu	$3,$11,-4
	sd	$8,8($sp)
	subu	$3,$10,$3
	sw	$sp,0($4)
	andi	$8,$12,0x2
	sw	$5,0($11)
	lhu	$2,8($5)
	ld	$4,8($5)
	sh	$6,8($sp)
	addu	$2,$2,$3
	ld	$7,%lo(_vt$1A$1V)($9)
	sd	$4,8($sp)
	sd	$7,0($sp)
	sh	$2,8($sp)
	.set	noreorder
	.set	nomacro
	beq	$8,$0,$L27
	sw	$sp,0($11)
	.set	macro
	.set	reorder

	lui	$2,%hi(_vt$1V) # high
	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$2,0($11)
$L27:
	andi	$2,$12,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L155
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
$L155:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	_$_1C
$LFE13:

	.comm	__ti1B,16,8
	.rdata
	.align	3
$LC7:
	.ascii	"1B\000"
	.align	3
$LC8:
	.word	__ti1V
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.byte	0x60

	.comm	__ti1A,16,8
	.align	3
$LC9:
	.ascii	"1A\000"

	.comm	__ti1V,8,8
	.align	3
$LC10:
	.ascii	"1V\000"
	.weak	_vt$1C$1V
	.align	3
	.type	 _vt$1C$1V,@object
	.size	 _vt$1C$1V,16
_vt$1C$1V:
	.half	-12
	.half	0
	.word	__tf1C
	.half	-12
	.half	0
	.word	_$_1C
	.weak	_vt$1B$1V
	.align	3
	.type	 _vt$1B$1V,@object
	.size	 _vt$1B$1V,16
_vt$1B$1V:
	.half	-8
	.half	0
	.word	__tf1B
	.half	-8
	.half	0
	.word	_$_1B
	.weak	_vt$1A$1V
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
	.text
	.p2align 3
	.weak	__tf1C
$LFB14:
	.ent	__tf1C
__tf1C:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI25:
	lui	$3,%hi(__ti1C) # high
	sd	$16,0($sp)
$LCFI26:
	lw	$2,%lo(__ti1C)($3)
	addiu	$16,$3,%lo(__ti1C) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L154
	sd	$31,16($sp)
$LCFI27:
	.set	macro
	.set	reorder

	jal	__tf1B
	jal	__tf1A
	lui	$5,%hi($LC5) # high
	lui	$6,%hi($LC6) # high
	addiu	$5,$5,%lo($LC5) # low
	addiu	$6,$6,%lo($LC6) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,2			# 0x2
	.set	macro
	.set	reorder

$L154:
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
$LFE14:
	.p2align 3
	.weak	__tf1B
$LFB15:
	.ent	__tf1B
__tf1B:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI28:
	lui	$3,%hi(__ti1B) # high
	sd	$16,0($sp)
$LCFI29:
	lw	$2,%lo(__ti1B)($3)
	addiu	$16,$3,%lo(__ti1B) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L157
	sd	$31,16($sp)
$LCFI30:
	.set	macro
	.set	reorder

	jal	__tf1V
	lui	$5,%hi($LC7) # high
	lui	$6,%hi($LC8) # high
	addiu	$5,$5,%lo($LC7) # low
	addiu	$6,$6,%lo($LC8) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,1			# 0x1
	.set	macro
	.set	reorder

$L157:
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
$LFE15:
	.p2align 3
	.weak	_$_1B
$LFB16:
	.ent	_$_1B
_$_1B:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI31:
	move	$8,$4
	sd	$31,16($sp)
$LCFI32:
	lui	$2,%hi(_vt$1B$1V) # high
	addiu	$4,$2,%lo(_vt$1B$1V) # low
	move	$7,$5
	lw	$6,0($8)
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L15
	sw	$4,0($6)
	.set	macro
	.set	reorder

	ld	$5,%lo(_vt$1B$1V)($2)
	lhu	$3,8($4)
	addu	$2,$6,-8
	ld	$4,8($4)
	subu	$2,$8,$2
	addu	$3,$3,$2
	sd	$5,0($sp)
	sd	$4,8($sp)
	sh	$3,8($sp)
	sw	$sp,0($6)
$L15:
	andi	$2,$7,0x2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L16
	lui	$2,%hi(_vt$1V) # high
	.set	macro
	.set	reorder

	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$2,0($6)
$L16:
	andi	$2,$7,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L162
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
$L162:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	_$_1B
$LFE16:
	.p2align 3
	.weak	__tf1A
$LFB17:
	.ent	__tf1A
__tf1A:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI33:
	lui	$3,%hi(__ti1A) # high
	sd	$16,0($sp)
$LCFI34:
	lw	$2,%lo(__ti1A)($3)
	addiu	$16,$3,%lo(__ti1A) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L159
	sd	$31,16($sp)
$LCFI35:
	.set	macro
	.set	reorder

	jal	__tf1V
	lui	$5,%hi($LC9) # high
	lui	$6,%hi($LC8) # high
	addiu	$5,$5,%lo($LC9) # low
	addiu	$6,$6,%lo($LC8) # low
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_class
	li	$7,1			# 0x1
	.set	macro
	.set	reorder

$L159:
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
$LFE17:
	.p2align 3
	.weak	_$_1A
$LFB18:
	.ent	_$_1A
_$_1A:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI36:
	move	$8,$4
	sd	$31,16($sp)
$LCFI37:
	lui	$2,%hi(_vt$1A$1V) # high
	addiu	$4,$2,%lo(_vt$1A$1V) # low
	move	$7,$5
	lw	$6,0($8)
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L9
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
$L9:
	andi	$2,$7,0x2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L10
	lui	$2,%hi(_vt$1V) # high
	.set	macro
	.set	reorder

	addiu	$2,$2,%lo(_vt$1V) # low
	sw	$2,0($6)
$L10:
	andi	$2,$7,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L163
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
$L163:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	_$_1A
$LFE18:
	.p2align 3
	.weak	_$_1V
$LFB19:
	.ent	_$_1V
_$_1V:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1V) # high
	subu	$sp,$sp,16
$LCFI38:
	addiu	$2,$2,%lo(_vt$1V) # low
	sd	$31,0($sp)
$LCFI39:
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
$LFE19:
	.p2align 3
	.weak	__tf1V
$LFB20:
	.ent	__tf1V
__tf1V:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI40:
	lui	$3,%hi(__ti1V) # high
	sd	$16,0($sp)
$LCFI41:
	lw	$2,%lo(__ti1V)($3)
	addiu	$16,$3,%lo(__ti1V) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L161
	sd	$31,16($sp)
$LCFI42:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC10) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC10) # low
	.set	macro
	.set	reorder

$L161:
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
$LFE20:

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
	.byte	0x20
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
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.align	2
$LEFDE7:
	.4byte	$LEFDE9-$LSFDE9
$LSFDE9:
	.4byte	$LSFDE9-__FRAME_BEGIN__
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.byte	0x4
	.4byte	$LCFI4-$LFB5
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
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
	.4byte	$LCFI6-$LFB6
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
$LEFDE11:
	.4byte	$LEFDE13-$LSFDE13
$LSFDE13:
	.4byte	$LSFDE13-__FRAME_BEGIN__
	.4byte	$LFB7
	.4byte	$LFE7-$LFB7
	.byte	0x4
	.4byte	$LCFI9-$LFB7
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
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
	.4byte	$LCFI11-$LFB8
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI12-$LCFI11
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE15:
	.4byte	$LEFDE17-$LSFDE17
$LSFDE17:
	.4byte	$LSFDE17-__FRAME_BEGIN__
	.4byte	$LFB9
	.4byte	$LFE9-$LFB9
	.byte	0x4
	.4byte	$LCFI14-$LFB9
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
$LEFDE17:
	.4byte	$LEFDE19-$LSFDE19
$LSFDE19:
	.4byte	$LSFDE19-__FRAME_BEGIN__
	.4byte	$LFB10
	.4byte	$LFE10-$LFB10
	.byte	0x4
	.4byte	$LCFI17-$LFB10
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI18-$LCFI17
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE19:
	.4byte	$LEFDE21-$LSFDE21
$LSFDE21:
	.4byte	$LSFDE21-__FRAME_BEGIN__
	.4byte	$LFB11
	.4byte	$LFE11-$LFB11
	.byte	0x4
	.4byte	$LCFI19-$LFB11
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
$LEFDE21:
	.4byte	$LEFDE23-$LSFDE23
$LSFDE23:
	.4byte	$LSFDE23-__FRAME_BEGIN__
	.4byte	$LFB12
	.4byte	$LFE12-$LFB12
	.byte	0x4
	.4byte	$LCFI22-$LFB12
	.byte	0xe
	.byte	0x30
	.align	2
$LEFDE23:
	.4byte	$LEFDE25-$LSFDE25
$LSFDE25:
	.4byte	$LSFDE25-__FRAME_BEGIN__
	.4byte	$LFB13
	.4byte	$LFE13-$LFB13
	.byte	0x4
	.4byte	$LCFI23-$LFB13
	.byte	0xe
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI24-$LCFI23
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE25:
	.4byte	$LEFDE27-$LSFDE27
$LSFDE27:
	.4byte	$LSFDE27-__FRAME_BEGIN__
	.4byte	$LFB14
	.4byte	$LFE14-$LFB14
	.byte	0x4
	.4byte	$LCFI25-$LFB14
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI26-$LCFI25
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI27-$LCFI26
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE27:
	.4byte	$LEFDE29-$LSFDE29
$LSFDE29:
	.4byte	$LSFDE29-__FRAME_BEGIN__
	.4byte	$LFB15
	.4byte	$LFE15-$LFB15
	.byte	0x4
	.4byte	$LCFI28-$LFB15
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI29-$LCFI28
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI30-$LCFI29
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE29:
	.4byte	$LEFDE31-$LSFDE31
$LSFDE31:
	.4byte	$LSFDE31-__FRAME_BEGIN__
	.4byte	$LFB16
	.4byte	$LFE16-$LFB16
	.byte	0x4
	.4byte	$LCFI31-$LFB16
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI32-$LCFI31
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE31:
	.4byte	$LEFDE33-$LSFDE33
$LSFDE33:
	.4byte	$LSFDE33-__FRAME_BEGIN__
	.4byte	$LFB17
	.4byte	$LFE17-$LFB17
	.byte	0x4
	.4byte	$LCFI33-$LFB17
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI34-$LCFI33
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI35-$LCFI34
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE33:
	.4byte	$LEFDE35-$LSFDE35
$LSFDE35:
	.4byte	$LSFDE35-__FRAME_BEGIN__
	.4byte	$LFB18
	.4byte	$LFE18-$LFB18
	.byte	0x4
	.4byte	$LCFI36-$LFB18
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI37-$LCFI36
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE35:
	.4byte	$LEFDE37-$LSFDE37
$LSFDE37:
	.4byte	$LSFDE37-__FRAME_BEGIN__
	.4byte	$LFB19
	.4byte	$LFE19-$LFB19
	.byte	0x4
	.4byte	$LCFI38-$LFB19
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI39-$LCFI38
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE37:
	.4byte	$LEFDE39-$LSFDE39
$LSFDE39:
	.4byte	$LSFDE39-__FRAME_BEGIN__
	.4byte	$LFB20
	.4byte	$LFE20-$LFB20
	.byte	0x4
	.4byte	$LCFI40-$LFB20
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI41-$LCFI40
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI42-$LCFI41
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE39:
	.4byte	0x0
	.align	0
