	.file	1 "new-array-size.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	g__Fv
$LFB1:
	.file	2 "new-array-size.cc"
	.ent	g__Fv
g__Fv:
	.frame	$fp,192,$31		# vars= 32, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,192
$LCFI0:
	sd	$31,176($sp)
$LCFI1:
	sd	$fp,160($sp)
$LCFI2:
	sd	$23,144($sp)
$LCFI3:
	sd	$22,128($sp)
$LCFI4:
	sd	$21,112($sp)
$LCFI5:
	sd	$20,96($sp)
$LCFI6:
	sd	$19,80($sp)
$LCFI7:
	sd	$18,64($sp)
$LCFI8:
	sd	$17,48($sp)
$LCFI9:
	sd	$16,32($sp)
$LCFI10:
	move	$fp,$sp
$LCFI11:
	jal	h__Fv
	sw	$2,0($fp)
	lw	$2,0($fp)
	addu	$16,$2,1
	move	$2,$16
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$2
	jal	__builtin_vec_new
	move	$21,$2
	li	$22,1			# 0x1
$LEHB10:
	addu	$18,$21,16
	addu	$2,$18,-16
	sw	$16,0($2)
	move	$17,$18
	move	$23,$17
	sw	$17,8($fp)
	addu	$2,$16,-1
	sw	$2,12($fp)
	lw	$2,12($fp)
$LEHB12:
	li	$2,-1			# 0xffffffffffffffff
	lw	$3,12($fp)
	beq	$3,$2,$L14
	.p2align 3
$L15:
	lw	$4,8($fp)
	jal	__1B
	lw	$4,8($fp)
	addu	$4,$4,4
	sw	$4,8($fp)
$L17:
	lw	$2,12($fp)
	addu	$2,$2,-1
	sw	$2,12($fp)
	li	$2,-1			# 0xffffffffffffffff
	lw	$3,12($fp)
	bne	$3,$2,$L18
	b	$L14
	.p2align 2
$L18:
	b	$L15
	.p2align 2
$L16:
$L14:
$LEHE12:
	b	$L24
	.p2align 2
$L13:
	jal	__throw
	.p2align 2
$L24:
	move	$2,$23
	move	$22,$0
	sw	$2,4($fp)
$LEHE10:
	b	$L25
	.p2align 2
$L11:
	jal	__throw
	.p2align 2
$L25:
	beq	$22,$0,$L27
	move	$2,$16
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$21
	move	$5,$2
	jal	__vd__1BPvUi
	b	$L27
	.p2align 2
$L26:
$L27:
	b	$L30
$LEHB31:
	.p2align 2
$L12:
	beq	$23,$0,$L20
	lw	$4,12($fp)
	addu	$2,$4,1
	subu	$3,$16,$2
	move	$2,$3
	sll	$3,$2,2
	addu	$2,$23,$3
	sw	$2,16($fp)
	.p2align 3
$L21:
	lw	$3,16($fp)
	bne	$23,$3,$L23
	b	$L22
	.p2align 2
$L23:
	lw	$4,16($fp)
	addu	$4,$4,-4
	sw	$4,16($fp)
	lw	$3,16($fp)
	lw	$2,0($3)
	addu	$19,$2,8
	lh	$2,0($19)
	lw	$4,16($fp)
	addu	$3,$4,$2
	lw	$2,4($19)
	move	$4,$3
	move	$5,$0
	jal	$31,$2
	b	$L21
	.p2align 2
$L22:
	b	$L20
	.p2align 2
$L19:
$L20:
	b	$L13
	.p2align 2
$L10:
	beq	$22,$0,$L29
	lw	$2,0($fp)
	addu	$20,$2,1
	move	$2,$20
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$21
	move	$5,$2
	jal	__vd__1BPvUi
	b	$L29
	.p2align 2
$L28:
$L29:
	b	$L11
$LEHE31:
	b	$L31
	.p2align 2
$L32:
	jal	__throw
	.p2align 2
$L33:
$L31:
	jal	terminate__Fv
	.p2align 2
$L30:
$L9:
	move	$sp,$fp
	ld	$31,176($sp)
	ld	$fp,160($sp)
	ld	$23,144($sp)
	ld	$22,128($sp)
	ld	$21,112($sp)
	ld	$20,96($sp)
	ld	$19,80($sp)
	ld	$18,64($sp)
	ld	$17,48($sp)
	ld	$16,32($sp)
	addu	$sp,$sp,192
	j	$31
	.end	g__Fv
$LFE1:
	.p2align 3
	.globl	f__Fi
$LFB2:
	.ent	f__Fi
f__Fi:
	.frame	$fp,192,$31		# vars= 32, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,192
$LCFI12:
	sd	$31,176($sp)
$LCFI13:
	sd	$fp,160($sp)
$LCFI14:
	sd	$23,144($sp)
$LCFI15:
	sd	$22,128($sp)
$LCFI16:
	sd	$21,112($sp)
$LCFI17:
	sd	$20,96($sp)
$LCFI18:
	sd	$19,80($sp)
$LCFI19:
	sd	$18,64($sp)
$LCFI20:
	sd	$17,48($sp)
$LCFI21:
	sd	$16,32($sp)
$LCFI22:
	move	$fp,$sp
$LCFI23:
	sw	$4,0($fp)
	lw	$16,0($fp)
	move	$2,$16
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$2
	jal	__builtin_vec_new
	move	$21,$2
	li	$22,1			# 0x1
$LEHB35:
	addu	$18,$21,16
	addu	$2,$18,-16
	sw	$16,0($2)
	move	$17,$18
	move	$23,$17
	sw	$17,8($fp)
	addu	$2,$16,-1
	sw	$2,12($fp)
	lw	$2,12($fp)
$LEHB37:
	li	$2,-1			# 0xffffffffffffffff
	lw	$3,12($fp)
	beq	$3,$2,$L39
	.p2align 3
$L40:
	lw	$4,8($fp)
	jal	__1B
	lw	$4,8($fp)
	addu	$4,$4,4
	sw	$4,8($fp)
$L42:
	lw	$2,12($fp)
	addu	$2,$2,-1
	sw	$2,12($fp)
	li	$2,-1			# 0xffffffffffffffff
	lw	$3,12($fp)
	bne	$3,$2,$L43
	b	$L39
	.p2align 2
$L43:
	b	$L40
	.p2align 2
$L41:
$L39:
$LEHE37:
	b	$L49
	.p2align 2
$L38:
	jal	__throw
	.p2align 2
$L49:
	move	$2,$23
	move	$22,$0
	sw	$2,4($fp)
$LEHE35:
	b	$L50
	.p2align 2
$L36:
	jal	__throw
	.p2align 2
$L50:
	beq	$22,$0,$L52
	move	$2,$16
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$21
	move	$5,$2
	jal	__vd__1BPvUi
	b	$L52
	.p2align 2
$L51:
$L52:
	b	$L55
$LEHB56:
	.p2align 2
$L37:
	beq	$23,$0,$L45
	lw	$4,12($fp)
	addu	$2,$4,1
	subu	$3,$16,$2
	move	$2,$3
	sll	$3,$2,2
	addu	$2,$23,$3
	sw	$2,16($fp)
	.p2align 3
$L46:
	lw	$3,16($fp)
	bne	$23,$3,$L48
	b	$L47
	.p2align 2
$L48:
	lw	$4,16($fp)
	addu	$4,$4,-4
	sw	$4,16($fp)
	lw	$3,16($fp)
	lw	$2,0($3)
	addu	$19,$2,8
	lh	$2,0($19)
	lw	$4,16($fp)
	addu	$3,$4,$2
	lw	$2,4($19)
	move	$4,$3
	move	$5,$0
	jal	$31,$2
	b	$L46
	.p2align 2
$L47:
	b	$L45
	.p2align 2
$L44:
$L45:
	b	$L38
	.p2align 2
$L35:
	beq	$22,$0,$L54
	lw	$20,0($fp)
	move	$2,$20
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$21
	move	$5,$2
	jal	__vd__1BPvUi
	b	$L54
	.p2align 2
$L53:
$L54:
	b	$L36
$LEHE56:
	b	$L56
	.p2align 2
$L57:
	jal	__throw
	.p2align 2
$L58:
$L56:
	jal	terminate__Fv
	.p2align 2
$L55:
$L34:
	move	$sp,$fp
	ld	$31,176($sp)
	ld	$fp,160($sp)
	ld	$23,144($sp)
	ld	$22,128($sp)
	ld	$21,112($sp)
	ld	$20,96($sp)
	ld	$19,80($sp)
	ld	$18,64($sp)
	ld	$17,48($sp)
	ld	$16,32($sp)
	addu	$sp,$sp,192
	j	$31
	.end	f__Fi
$LFE2:
	.p2align 3
	.globl	e__Fv
$LFB3:
	.ent	e__Fv
e__Fv:
	.frame	$fp,176,$31		# vars= 16, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,176
$LCFI24:
	sd	$31,160($sp)
$LCFI25:
	sd	$fp,144($sp)
$LCFI26:
	sd	$23,128($sp)
$LCFI27:
	sd	$22,112($sp)
$LCFI28:
	sd	$21,96($sp)
$LCFI29:
	sd	$20,80($sp)
$LCFI30:
	sd	$19,64($sp)
$LCFI31:
	sd	$18,48($sp)
$LCFI32:
	sd	$17,32($sp)
$LCFI33:
	sd	$16,16($sp)
$LCFI34:
	move	$fp,$sp
$LCFI35:
	lw	$16,s
	move	$2,$16
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$2
	jal	__builtin_vec_new
	move	$21,$2
	li	$22,1			# 0x1
$LEHB60:
	addu	$18,$21,16
	addu	$2,$18,-16
	sw	$16,0($2)
	move	$17,$18
	move	$23,$17
	sw	$17,4($fp)
	addu	$2,$16,-1
	sw	$2,8($fp)
	lw	$2,8($fp)
$LEHB62:
	li	$2,-1			# 0xffffffffffffffff
	lw	$3,8($fp)
	beq	$3,$2,$L64
	.p2align 3
$L65:
	lw	$4,4($fp)
	jal	__1B
	lw	$4,4($fp)
	addu	$4,$4,4
	sw	$4,4($fp)
$L67:
	lw	$2,8($fp)
	addu	$2,$2,-1
	sw	$2,8($fp)
	li	$2,-1			# 0xffffffffffffffff
	lw	$3,8($fp)
	bne	$3,$2,$L68
	b	$L64
	.p2align 2
$L68:
	b	$L65
	.p2align 2
$L66:
$L64:
$LEHE62:
	b	$L74
	.p2align 2
$L63:
	jal	__throw
	.p2align 2
$L74:
	move	$2,$23
	move	$22,$0
	sw	$2,0($fp)
$LEHE60:
	b	$L75
	.p2align 2
$L61:
	jal	__throw
	.p2align 2
$L75:
	beq	$22,$0,$L77
	move	$2,$16
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$21
	move	$5,$2
	jal	__vd__1BPvUi
	b	$L77
	.p2align 2
$L76:
$L77:
	b	$L80
$LEHB81:
	.p2align 2
$L62:
	beq	$23,$0,$L70
	lw	$4,8($fp)
	addu	$2,$4,1
	subu	$3,$16,$2
	move	$2,$3
	sll	$3,$2,2
	addu	$2,$23,$3
	sw	$2,12($fp)
	.p2align 3
$L71:
	lw	$3,12($fp)
	bne	$23,$3,$L73
	b	$L72
	.p2align 2
$L73:
	lw	$4,12($fp)
	addu	$4,$4,-4
	sw	$4,12($fp)
	lw	$3,12($fp)
	lw	$2,0($3)
	addu	$19,$2,8
	lh	$2,0($19)
	lw	$4,12($fp)
	addu	$3,$4,$2
	lw	$2,4($19)
	move	$4,$3
	move	$5,$0
	jal	$31,$2
	b	$L71
	.p2align 2
$L72:
	b	$L70
	.p2align 2
$L69:
$L70:
	b	$L63
	.p2align 2
$L60:
	beq	$22,$0,$L79
	lw	$20,s
	move	$2,$20
	sll	$3,$2,2
	addu	$2,$3,16
	move	$4,$21
	move	$5,$2
	jal	__vd__1BPvUi
	b	$L79
	.p2align 2
$L78:
$L79:
	b	$L61
$LEHE81:
	b	$L81
	.p2align 2
$L82:
	jal	__throw
	.p2align 2
$L83:
$L81:
	jal	terminate__Fv
	.p2align 2
$L80:
$L59:
	move	$sp,$fp
	ld	$31,160($sp)
	ld	$fp,144($sp)
	ld	$23,128($sp)
	ld	$22,112($sp)
	ld	$21,96($sp)
	ld	$20,80($sp)
	ld	$19,64($sp)
	ld	$18,48($sp)
	ld	$17,32($sp)
	ld	$16,16($sp)
	addu	$sp,$sp,176
	j	$31
	.end	e__Fv
$LFE3:
	.p2align 3
	.weak	__vd__1BPvUi
$LFB4:
	.ent	__vd__1BPvUi
__vd__1BPvUi:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI36:
	sd	$fp,0($sp)
$LCFI37:
	move	$fp,$sp
$LCFI38:
	move	$2,$4
	move	$3,$5
$L8:
	move	$sp,$fp
	ld	$fp,0($sp)
	addu	$sp,$sp,16
	j	$31
	.end	__vd__1BPvUi
$LFE4:
	.p2align 3
	.weak	__1B
$LFB5:
	.ent	__1B
__1B:
	.frame	$fp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0xc0010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI39:
	sd	$31,32($sp)
$LCFI40:
	sd	$fp,16($sp)
$LCFI41:
	sd	$16,0($sp)
$LCFI42:
	move	$fp,$sp
$LCFI43:
	move	$16,$4
	la	$2,_vt$1B
	sw	$2,0($16)
	jal	k__Fv
$L3:
	move	$2,$16
	b	$L2
$L2:
	move	$sp,$fp
	ld	$31,32($sp)
	ld	$fp,16($sp)
	ld	$16,0($sp)
	addu	$sp,$sp,48
	j	$31
	.end	__1B
$LFE5:

	.comm	__ti1B,8,8
	.rdata
	.align	3
$LC0:
	.ascii	"1B\000"
	.text
	.p2align 3
	.weak	__tf1B
$LFB6:
	.ent	__tf1B
__tf1B:
	.frame	$fp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0xc0000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI44:
	sd	$31,16($sp)
$LCFI45:
	sd	$fp,0($sp)
$LCFI46:
	move	$fp,$sp
$LCFI47:
	lw	$2,__ti1B
	bne	$2,$0,$L85
	la	$4,__ti1B
	la	$5,$LC0
	jal	__rtti_user
$L85:
	la	$2,__ti1B
	b	$L84
	.p2align 2
$L84:
	move	$sp,$fp
	ld	$31,16($sp)
	ld	$fp,0($sp)
	addu	$sp,$sp,32
	j	$31
	.end	__tf1B
$LFE6:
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
$LFB7:
	.ent	_$_1B
_$_1B:
	.frame	$fp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0xc0030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
$LCFI48:
	sd	$31,48($sp)
$LCFI49:
	sd	$fp,32($sp)
$LCFI50:
	sd	$17,16($sp)
$LCFI51:
	sd	$16,0($sp)
$LCFI52:
	move	$fp,$sp
$LCFI53:
	move	$17,$4
	move	$16,$5
	la	$2,_vt$1B
	sw	$2,0($17)
$L5:
	andi	$2,$16,0x1
	beq	$2,$0,$L7
	move	$4,$17
	jal	__builtin_delete
	b	$L7
	.p2align 2
$L6:
$L7:
$L4:
	move	$sp,$fp
	ld	$31,48($sp)
	ld	$fp,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	addu	$sp,$sp,64
	j	$31
	.end	_$_1B
$LFE7:
	.globl	s
	.data
	.align	2
	.type	 s,@object
	.size	 s,4
s:
	.space	4
	.section .gcc_except_table,"aw",@progbits
	.align	2
__EXCEPTION_TABLE__:
	.word	$LEHB10
	.word	$LEHE10
	.word	$L10

	.word	$LEHB12
	.word	$LEHE12
	.word	$L12

	.word	$LEHB31
	.word	$LEHE31
	.word	$L31

	.word	$LEHB35
	.word	$LEHE35
	.word	$L35

	.word	$LEHB37
	.word	$LEHE37
	.word	$L37

	.word	$LEHB56
	.word	$LEHE56
	.word	$L56

	.word	$LEHB60
	.word	$LEHE60
	.word	$L60

	.word	$LEHB62
	.word	$LEHE62
	.word	$L62

	.word	$LEHB81
	.word	$LEHE81
	.word	$L81

$LRTH1:
	.word	-1
	.word	-1


	.data
	.align	2
	.globl	_GLOBAL_$F$g__Fv
_GLOBAL_$F$g__Fv:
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
	.byte	0xc0,0x1
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x9e
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x97
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x96
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0x95
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x94
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x93
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0x92
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
	.byte	0x91
	.byte	0x12
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
	.byte	0x90
	.byte	0x14
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0xc
	.byte	0x1e
	.byte	0xc0,0x1
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI12-$LFB2
	.byte	0xe
	.byte	0xc0,0x1
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI14-$LCFI13
	.byte	0x9e
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI15-$LCFI14
	.byte	0x97
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI16-$LCFI15
	.byte	0x96
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI17-$LCFI16
	.byte	0x95
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI18-$LCFI17
	.byte	0x94
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI19-$LCFI18
	.byte	0x93
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI20-$LCFI19
	.byte	0x92
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI21-$LCFI20
	.byte	0x91
	.byte	0x12
	.byte	0x4
	.4byte	$LCFI22-$LCFI21
	.byte	0x90
	.byte	0x14
	.byte	0x4
	.4byte	$LCFI23-$LCFI22
	.byte	0xc
	.byte	0x1e
	.byte	0xc0,0x1
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI24-$LFB3
	.byte	0xe
	.byte	0xb0,0x1
	.byte	0x4
	.4byte	$LCFI25-$LCFI24
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI26-$LCFI25
	.byte	0x9e
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI27-$LCFI26
	.byte	0x97
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI28-$LCFI27
	.byte	0x96
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI29-$LCFI28
	.byte	0x95
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI30-$LCFI29
	.byte	0x94
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI31-$LCFI30
	.byte	0x93
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI32-$LCFI31
	.byte	0x92
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI33-$LCFI32
	.byte	0x91
	.byte	0x12
	.byte	0x4
	.4byte	$LCFI34-$LCFI33
	.byte	0x90
	.byte	0x14
	.byte	0x4
	.4byte	$LCFI35-$LCFI34
	.byte	0xc
	.byte	0x1e
	.byte	0xb0,0x1
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI36-$LFB4
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI37-$LCFI36
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI38-$LCFI37
	.byte	0xc
	.byte	0x1e
	.byte	0x10
	.align	2
$LEFDE7:
	.4byte	$LEFDE9-$LSFDE9
$LSFDE9:
	.4byte	$LSFDE9-__FRAME_BEGIN__
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.byte	0x4
	.4byte	$LCFI39-$LFB5
	.byte	0xe
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI40-$LCFI39
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI41-$LCFI40
	.byte	0x9e
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI42-$LCFI41
	.byte	0x90
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI43-$LCFI42
	.byte	0xc
	.byte	0x1e
	.byte	0x30
	.align	2
$LEFDE9:
	.4byte	$LEFDE11-$LSFDE11
$LSFDE11:
	.4byte	$LSFDE11-__FRAME_BEGIN__
	.4byte	$LFB6
	.4byte	$LFE6-$LFB6
	.byte	0x4
	.4byte	$LCFI44-$LFB6
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI45-$LCFI44
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI46-$LCFI45
	.byte	0x9e
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI47-$LCFI46
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE11:
	.4byte	$LEFDE13-$LSFDE13
$LSFDE13:
	.4byte	$LSFDE13-__FRAME_BEGIN__
	.4byte	$LFB7
	.4byte	$LFE7-$LFB7
	.byte	0x4
	.4byte	$LCFI48-$LFB7
	.byte	0xe
	.byte	0x40
	.byte	0x4
	.4byte	$LCFI49-$LCFI48
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI50-$LCFI49
	.byte	0x9e
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI51-$LCFI50
	.byte	0x91
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI52-$LCFI51
	.byte	0x90
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI53-$LCFI52
	.byte	0xc
	.byte	0x1e
	.byte	0x40
	.align	2
$LEFDE13:
	.4byte	0x0
	.align	0
