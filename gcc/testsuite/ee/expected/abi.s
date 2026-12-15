	.file	1 "abi.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	callmany
	.file	2 "abi.c"
	.ent	callmany
callmany:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$2,9			# 0x9
	li	$3,10			# 0xa
	sd	$31,16($sp)
	sw	$2,0($sp)
	li	$4,1			# 0x1
	sw	$3,8($sp)
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	ext
	li	$11,8			# 0x8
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

	.end	callmany
	.p2align 3
	.globl	fcall
	.ent	fcall
fcall:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	li.s	$f1,9.00000000000000000000e0
	subu	$sp,$sp,32
	li.s	$f0,1.15000000000000000000e1
	li	$4,10			# 0xa
	li.s	$f12,1.00000000000000000000e0
	li.s	$f13,2.00000000000000000000e0
	li.s	$f14,3.00000000000000000000e0
	li.s	$f15,4.00000000000000000000e0
	li.s	$f16,5.00000000000000000000e0
	li.s	$f17,6.00000000000000000000e0
	li.s	$f18,7.00000000000000000000e0
	li.s	$f19,8.00000000000000000000e0
	sd	$31,16($sp)
	s.s	$f1,0($sp)
	.set	noreorder
	.set	nomacro
	jal	fext
	s.s	$f0,8($sp)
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

	.end	fcall
	.p2align 3
	.globl	dadd
	.ent	dadd
dadd:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	dpadd
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	dadd
	.p2align 3
	.globl	dconv
	.ent	dconv
dconv:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	fptodp
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	dconv
	.p2align 3
	.globl	fconv
	.ent	fconv
fconv:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	dptofp
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	fconv
	.p2align 3
	.globl	d2i
	.ent	d2i
d2i:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	dptoli
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	d2i
	.p2align 3
	.globl	f2i
	.ent	f2i
f2i:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	cvt.w.s $f0,$f12
	mfc1	$2,$f0
	j	$31
	.end	f2i
	.p2align 3
	.globl	i2f
	.ent	i2f
i2f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0
	cvt.s.w	$f0,$f0
	j	$31
	.end	i2f
	.p2align 3
	.globl	i2d
	.ent	i2d
i2d:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	litodp
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	i2d
	.p2align 3
	.globl	l2
	.ent	l2
l2:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$5
	sd	$18,32($sp)
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	move	$16,$4
	.set	macro
	.set	reorder

	move	$18,$2
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__moddi3
	move	$5,$17
	.set	macro
	.set	reorder

	daddu	$2,$18,$2
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	l2
	.p2align 3
	.globl	div
	.ent	div
div:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	#nop
	mfhi	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	div
	.p2align 3
	.globl	udiv
	.ent	udiv
udiv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	divu	$0,$4,$5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
	j	$31
	.end	udiv
	.p2align 3
	.globl	rets
	.ent	rets
rets:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$2,2			# 0x2
	addu	$3,$5,1
	sw	$2,8($sp)
	sw	$3,4($sp)
	move	$2,$4
	sw	$5,0($sp)
	ldl	$3,7($sp)
	ldr	$3,0($sp)
	lw	$5,8($sp)
	sdl	$3,7($4)
	sdr	$3,0($4)
	sw	$5,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	rets
	.p2align 3
	.globl	rett
	.ent	rett
rett:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	rett
	.p2align 3
	.globl	fcmp
	.ent	fcmp
fcmp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L18
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L18:
	j	$31
	.end	fcmp
	.p2align 3
	.globl	dcmp
	.ent	dcmp
dcmp:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	dpcmp
	dli	$3,0xffffffffffffffff		# -1
	ld	$31,0($sp)
	slt	$3,$3,$2
	xori	$2,$3,0x1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	dcmp
	.p2align 3
	.globl	lmul
	.ent	lmul
lmul:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	__muldi3
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	lmul
	.p2align 3
	.globl	imul
	.ent	imul
imul:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	mult	$2,$4,$5
	.set	macro
	.set	reorder

	.end	imul
