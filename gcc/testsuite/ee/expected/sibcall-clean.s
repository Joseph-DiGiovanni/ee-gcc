	.file	1 "sibcall-clean.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	k__FP1F
$LFB1:
	.file	2 "sibcall-clean.cc"
	.ent	k__FP1F
k__FP1F:
	.frame	$sp,128,$31		# vars= 0, regs= 16/0, args= 0, extra= 0
	.mask	0x807f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,128
$LCFI0:
	sd	$20,64($sp)
$LCFI1:
	sd	$31,112($sp)
$LCFI2:
	move	$20,$0
	sd	$22,96($sp)
$LCFI3:
	sd	$21,80($sp)
$LCFI4:
	sd	$19,48($sp)
$LCFI5:
	sd	$18,32($sp)
$LCFI6:
	sd	$17,16($sp)
$LCFI7:
	sd	$16,0($sp)
$LCFI8:
$LEHB23:
$LEHB35:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L9
	move	$19,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	__builtin_new
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	lui	$3,%hi(_vt$1F) # high
	move	$17,$2
	addiu	$3,$3,%lo(_vt$1F) # low
	dli	$20,0x1		# 1
	sw	$3,0($17)
	move	$22,$0
	.set	noreorder
	.set	nomacro
	b	$L10
	move	$18,$17
	.set	macro
	.set	reorder

	.p2align 2
$L9:
	.set	noreorder
	.set	nomacro
	jal	__builtin_new
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	lui	$3,%hi(_vt$1F) # high
	move	$16,$2
	addiu	$3,$3,%lo(_vt$1F) # low
	dli	$19,0x1		# 1
	sw	$3,0($16)
	move	$21,$0
	move	$18,$16
$L10:
$LEHB39:
	beq	$19,$0,$L42
	beq	$21,$0,$L42
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$16
	.set	macro
	.set	reorder

$L42:
$LEHE39:
$LEHB45:
	.set	noreorder
	.set	nomacro
	beq	$20,$0,$L63
	move	$2,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$22,$0,$L64
	ld	$31,112($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$17
	.set	macro
	.set	reorder

$LEHE45:
	.set	noreorder
	.set	nomacro
	b	$L63
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE35:
	.p2align 2
$L36:
	jal	__throw
$LEHE23:
	.p2align 2
$L24:
	jal	__throw
$LEHB60:
	.p2align 2
$L35:
	beq	$19,$0,$L36
	beq	$21,$0,$L36
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$16
	.set	macro
	.set	reorder

	b	$L36
	.p2align 2
$L23:
	beq	$20,$0,$L24
	beq	$22,$0,$L24
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$17
	.set	macro
	.set	reorder

	b	$L24
	.p2align 2
$L39:
	b	$L36
	.p2align 2
$L45:
	b	$L24
$LEHE60:
	.p2align 2
$L60:
	jal	terminate__Fv
	.p2align 2
$L63:
	ld	$31,112($sp)
$L64:
	ld	$22,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	k__FP1F
$LFE1:
	.p2align 3
	.globl	u__Fv
$LFB2:
	.ent	u__Fv
u__Fv:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI9:
	addiu	$2,$2,%lo(_vt$1E) # low
	sw	$2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	u__Fv
$LFE2:
	.p2align 3
	.globl	t__Fv
$LFB3:
	.ent	t__Fv
t__Fv:
	.frame	$sp,80,$31		# vars= 16, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
$LEHB94:
	subu	$sp,$sp,80
$LCFI10:
	lui	$2,%hi(_vt$1G) # high
	sd	$17,32($sp)
$LCFI11:
	li	$4,4			# 0x4
	sd	$18,48($sp)
$LCFI12:
	addiu	$17,$2,%lo(_vt$1G) # low
	sd	$31,64($sp)
$LCFI13:
	lui	$18,%hi(_vt$1E) # high
	sd	$16,16($sp)
$LCFI14:
	.set	noreorder
	.set	nomacro
	jal	__eh_alloc
	sw	$17,0($sp)
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	b	$L119
	sw	$17,0($16)
	.set	macro
	.set	reorder

$LEHE94:
	.p2align 2
$L95:
	jal	__throw
	.p2align 2
$L119:
	addiu	$2,$18,%lo(_vt$1E) # low
	sw	$2,0($sp)
	lw	$3,0($16)
	#nop
	lw	$2,4($3)
	#nop
	jal	$31,$2
	lui	$6,%hi(_$_1G) # high
	move	$5,$2
	addiu	$6,$6,%lo(_$_1G) # low
	.set	noreorder
	.set	nomacro
	jal	__cp_push_exception
	move	$4,$16
	.set	macro
	.set	reorder

	jal	__throw
	.p2align 2
$L94:
	addiu	$2,$18,%lo(_vt$1E) # low
	.set	noreorder
	.set	nomacro
	b	$L95
	sw	$2,0($sp)
	.set	macro
	.set	reorder

	.end	t__Fv
$LFE3:
	.weak	_vt$1G
	.rdata
	.align	3
	.type	 _vt$1G,@object
	.size	 _vt$1G,16
_vt$1G:
	.half	0
	.half	0
	.word	__tf1G
	.half	0
	.half	0
	.word	_$_1G
	.weak	_vt$1F
	.align	3
	.type	 _vt$1F,@object
	.size	 _vt$1F,16
_vt$1F:
	.half	0
	.half	0
	.word	__tf1F
	.half	0
	.half	0
	.word	_$_1F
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

	.comm	__ti1G,12,8
	.align	3
$LC0:
	.ascii	"1G\000"
	.text
	.p2align 3
	.weak	__tf1G
$LFB4:
	.ent	__tf1G
__tf1G:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI15:
	lui	$3,%hi(__ti1G) # high
	sd	$16,0($sp)
$LCFI16:
	lw	$2,%lo(__ti1G)($3)
	addiu	$16,$3,%lo(__ti1G) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L127
	sd	$31,16($sp)
$LCFI17:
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

$L127:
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
$LFE4:
	.p2align 3
	.weak	_$_1G
$LFB5:
	.ent	_$_1G
_$_1G:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI18:
	addiu	$2,$2,%lo(_vt$1E) # low
	sd	$31,0($sp)
$LCFI19:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L68
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L68:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1G
$LFE5:

	.comm	__ti1F,12,8
	.rdata
	.align	3
$LC1:
	.ascii	"1F\000"
	.text
	.p2align 3
	.weak	__tf1F
$LFB6:
	.ent	__tf1F
__tf1F:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI20:
	lui	$3,%hi(__ti1F) # high
	sd	$16,0($sp)
$LCFI21:
	lw	$2,%lo(__ti1F)($3)
	addiu	$16,$3,%lo(__ti1F) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L129
	sd	$31,16($sp)
$LCFI22:
	.set	macro
	.set	reorder

	jal	__tf1E
	lui	$5,%hi($LC1) # high
	lui	$6,%hi(__ti1E) # high
	addiu	$5,$5,%lo($LC1) # low
	addiu	$6,$6,%lo(__ti1E) # low
	.set	noreorder
	.set	nomacro
	jal	__rtti_si
	move	$4,$16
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

	.end	__tf1F
$LFE6:
	.p2align 3
	.weak	_$_1F
$LFB7:
	.ent	_$_1F
_$_1F:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI23:
	addiu	$2,$2,%lo(_vt$1E) # low
	sd	$31,0($sp)
$LCFI24:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L132
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L132:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_1F
$LFE7:
	.p2align 3
	.weak	_$_1E
$LFB8:
	.ent	_$_1E
_$_1E:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$1E) # high
	subu	$sp,$sp,16
$LCFI25:
	addiu	$2,$2,%lo(_vt$1E) # low
	sd	$31,0($sp)
$LCFI26:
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
$LFE8:

	.comm	__ti1E,8,8
	.rdata
	.align	3
$LC2:
	.ascii	"1E\000"
	.text
	.p2align 3
	.weak	__tf1E
$LFB9:
	.ent	__tf1E
__tf1E:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI27:
	lui	$3,%hi(__ti1E) # high
	sd	$16,0($sp)
$LCFI28:
	lw	$2,%lo(__ti1E)($3)
	addiu	$16,$3,%lo(__ti1E) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L134
	sd	$31,16($sp)
$LCFI29:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC2) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC2) # low
	.set	macro
	.set	reorder

$L134:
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
$LFE9:
	.section .gcc_except_table,"aw",@progbits
	.align	2
__EXCEPTION_TABLE__:
	.word	$LEHB23
	.word	$LEHE23
	.word	$L23

	.word	$LEHB35
	.word	$LEHE35
	.word	$L35

	.word	$LEHB39
	.word	$LEHE39
	.word	$L39

	.word	$LEHB45
	.word	$LEHE45
	.word	$L45

	.word	$LEHB60
	.word	$LEHE60
	.word	$L60

	.word	$LEHB94
	.word	$LEHE94
	.word	$L94

$LRTH1:
	.word	-1
	.word	-1


	.data
	.align	2
	.globl	_GLOBAL_$F$k__FP1F
_GLOBAL_$F$k__FP1F:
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
	.byte	0x80,0x1
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x94
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x96
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x95
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0x93
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x92
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x91
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0x90
	.byte	0x10
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI9-$LFB2
	.byte	0xe
	.byte	0x10
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI10-$LFB3
	.byte	0xe
	.byte	0x50
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0x91
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI12-$LCFI11
	.byte	0x92
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI14-$LCFI13
	.byte	0x90
	.byte	0x8
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI15-$LFB4
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI16-$LCFI15
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI17-$LCFI16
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
	.4byte	$LCFI18-$LFB5
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI19-$LCFI18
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
	.4byte	$LCFI20-$LFB6
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI21-$LCFI20
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI22-$LCFI21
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
	.4byte	$LCFI23-$LFB7
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI24-$LCFI23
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
	.4byte	$LCFI25-$LFB8
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI26-$LCFI25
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
	.4byte	$LCFI27-$LFB9
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI28-$LCFI27
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI29-$LCFI28
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE17:
	.4byte	0x0
	.align	0
