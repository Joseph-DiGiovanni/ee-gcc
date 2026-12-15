	.file	1 "vr5400-sched.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	l1
	.file	2 "vr5400-sched.c"
	.ent	l1
l1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	lw	$3,0($5)
	lw	$4,0($6)
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	l1
	.p2align 3
	.globl	m1
	.ent	m1
m1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,$6
	mult	$6,$6,$4
	mult1	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$6
	.set	macro
	.set	reorder

	.end	m1
	.p2align 3
	.globl	d1
	.ent	d1
d1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	d1
	.p2align 3
	.globl	a1
	.ent	a1
a1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f0,$f12,$f13
	add.s	$f13,$f13,$f14
	add.s	$f14,$f14,$f12
	add.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	a1
	.p2align 3
	.globl	x1
	.ent	x1
x1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	mul.s	$f13,$f13,$f14
	mul.s	$f14,$f14,$f12
	add.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	x1
	.p2align 3
	.globl	x2
	.ent	x2
x2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.d	$f14,$f13,$f14
	mul.d	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.d	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	x2
	.p2align 3
	.globl	q1
	.ent	q1
q1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div.s	$f0,$f12,$f13
	div.s	$f13,$f13,$f14
	div.s	$f14,$f14,$f12
	add.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	q1
	.p2align 3
	.globl	s1
	.ent	s1
s1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sqrt.s	$f0,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f13
	.set	macro
	.set	reorder

	.end	s1
	.p2align 3
	.globl	n1
	.ent	n1
n1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	neg.s	$f0,$f12
	abs.s	$f1,$f13
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f1
	.set	macro
	.set	reorder

	.end	n1
	.p2align 3
	.globl	c1
	.ent	c1
c1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f1
	cvt.s.w	$f1,$f1
	mtc1	$5,$f0
	cvt.s.w	$f0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f1,$f0
	.set	macro
	.set	reorder

	.end	c1
	.p2align 3
	.globl	c2
	.ent	c2
c2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L14
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L14:
	j	$31
	.end	c2
	.p2align 3
	.globl	st
	.ent	st
st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div.s	$f12,$f12,$f13
	li	$2,1			# 0x1
	li	$3,2			# 0x2
	sw	$2,0($4)
	li	$2,6			# 0x6
	sw	$3,4($4)
	li	$5,3			# 0x3
	sw	$2,20($4)
	li	$6,4			# 0x4
	sw	$5,8($4)
	li	$3,5			# 0x5
	sw	$6,12($4)
	sw	$3,16($4)
	cvt.w.s $f0,$f12
	s.s	$f0,24($4)
	j	$31
	.end	st
