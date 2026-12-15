	.file	1 "regroup.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	l4
	.file	2 "regroup.c"
	.ent	l4
l4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(a) # high
	lui	$4,%hi(d) # high
	lw	$3,%lo(a)($2)
	lui	$6,%hi(c) # high
	lw	$5,%lo(d)($4)
	lui	$7,%hi(b) # high
	lw	$2,%lo(c)($6)
	lw	$4,%lo(b)($7)
	addu	$3,$3,$5
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	l4
	.p2align 3
	.globl	l5
	.ent	l5
l5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$5,%hi(e) # high
	lui	$6,%hi(c) # high
	lw	$2,%lo(a)($3)
	lw	$4,%lo(e)($5)
	lui	$7,%hi(b) # high
	lw	$3,%lo(c)($6)
	lui	$8,%hi(d) # high
	lw	$5,%lo(b)($7)
	addu	$2,$2,$4
	lw	$6,%lo(d)($8)
	addu	$3,$3,$5
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$6
	.set	macro
	.set	reorder

	.end	l5
	.p2align 3
	.globl	l8
	.ent	l8
l8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$5,%hi(h) # high
	lui	$3,%hi(a) # high
	lw	$2,%lo(h)($5)
	lui	$7,%hi(d) # high
	lui	$8,%hi(f) # high
	lw	$6,%lo(a)($3)
	lw	$4,%lo(d)($7)
	lui	$9,%hi(b) # high
	lw	$5,%lo(f)($8)
	addu	$6,$6,$2
	lui	$10,%hi(c) # high
	lui	$11,%hi(e) # high
	addu	$4,$4,$5
	lui	$12,%hi(g) # high
	lw	$2,%lo(b)($9)
	addu	$6,$6,$4
	lw	$7,%lo(c)($10)
	lw	$3,%lo(e)($11)
	lw	$5,%lo(g)($12)
	addu	$2,$2,$7
	addu	$3,$3,$5
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.end	l8
	.p2align 3
	.globl	l9
	.ent	l9
l9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$4,%hi(h) # high
	lui	$7,%hi(d) # high
	lw	$2,%lo(a)($3)
	lui	$8,%hi(f) # high
	lw	$3,%lo(h)($4)
	lw	$5,%lo(d)($7)
	lui	$9,%hi(b) # high
	lw	$6,%lo(f)($8)
	addu	$2,$2,$3
	lui	$10,%hi(c) # high
	lui	$11,%hi(e) # high
	addu	$5,$5,$6
	lui	$12,%hi(g) # high
	lw	$4,%lo(b)($9)
	addu	$2,$2,$5
	lw	$7,%lo(c)($10)
	lui	$13,%hi(i) # high
	lw	$3,%lo(e)($11)
	lw	$6,%lo(g)($12)
	addu	$4,$4,$7
	lw	$5,%lo(i)($13)
	addu	$3,$3,$6
	addu	$4,$4,$3
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	l9
	.p2align 3
	.globl	r8
	.ent	r8
r8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$5,%hi(b) # high
	lui	$3,%hi(a) # high
	lw	$2,%lo(b)($5)
	lui	$7,%hi(f) # high
	lui	$8,%hi(d) # high
	lw	$6,%lo(a)($3)
	lw	$4,%lo(f)($7)
	lui	$9,%hi(h) # high
	lw	$5,%lo(d)($8)
	addu	$6,$6,$2
	lui	$10,%hi(g) # high
	lui	$11,%hi(e) # high
	addu	$4,$4,$5
	lui	$12,%hi(c) # high
	lw	$2,%lo(h)($9)
	addu	$6,$6,$4
	lw	$7,%lo(g)($10)
	lw	$3,%lo(e)($11)
	lw	$5,%lo(c)($12)
	addu	$2,$2,$7
	addu	$3,$3,$5
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.end	r8
	.p2align 3
	.globl	m8
	.ent	m8
m8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$5,%hi(f) # high
	lui	$3,%hi(a) # high
	lw	$2,%lo(f)($5)
	lui	$7,%hi(e) # high
	lui	$8,%hi(h) # high
	lw	$6,%lo(a)($3)
	lw	$4,%lo(e)($7)
	lui	$9,%hi(b) # high
	lw	$5,%lo(h)($8)
	addu	$6,$6,$2
	lui	$10,%hi(g) # high
	lui	$11,%hi(d) # high
	addu	$4,$4,$5
	lui	$12,%hi(c) # high
	lw	$2,%lo(b)($9)
	addu	$6,$6,$4
	lw	$7,%lo(g)($10)
	lw	$3,%lo(d)($11)
	lw	$5,%lo(c)($12)
	addu	$2,$2,$7
	addu	$3,$3,$5
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.end	m8
	.p2align 3
	.globl	k1
	.ent	k1
k1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$4,%hi(d) # high
	lw	$2,%lo(a)($3)
	lui	$7,%hi(c) # high
	lw	$5,%lo(d)($4)
	lui	$6,%hi(b) # high
	lw	$3,%lo(c)($7)
	addu	$2,$2,$5
	lw	$4,%lo(b)($6)
	addu	$3,$3,7
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	k1
	.p2align 3
	.globl	k2
	.ent	k2
k2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(c) # high
	lui	$2,%hi(a) # high
	lw	$7,%lo(c)($3)
	lui	$6,%hi(b) # high
	lw	$4,%lo(a)($2)
	lui	$5,%hi(d) # high
	lw	$3,%lo(b)($6)
	lw	$2,%lo(d)($5)
	addu	$4,$4,$7
	addu	$3,$3,3
	addu	$4,$4,$3
	addu	$2,$2,5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	k2
	.p2align 3
	.globl	k3
	.ent	k3
k3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$4,%hi(d) # high
	lw	$2,%lo(a)($3)
	lui	$7,%hi(b) # high
	lw	$5,%lo(d)($4)
	lui	$6,%hi(c) # high
	lw	$3,%lo(b)($7)
	addu	$2,$2,$5
	lw	$4,%lo(c)($6)
	addu	$3,$3,7
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	k3
	.p2align 3
	.globl	k4
	.ent	k4
k4:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	m8
	lui	$4,%hi(a) # high
	lui	$5,%hi(b) # high
	lw	$7,%lo(a)($4)
	lui	$6,%hi(c) # high
	lw	$3,%lo(b)($5)
	lw	$4,%lo(c)($6)
	addu	$2,$2,$7
	ld	$31,0($sp)
	addu	$3,$3,$4
	addu	$2,$2,$3
	addu	$2,$2,4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	k4
	.p2align 3
	.globl	t1
	.ent	t1
t1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$5,%hi(e) # high
	lui	$6,%hi(c) # high
	lw	$2,%lo(a)($3)
	lw	$4,%lo(e)($5)
	lui	$7,%hi(b) # high
	lw	$3,%lo(c)($6)
	lui	$8,%hi(d) # high
	lw	$5,%lo(b)($7)
	mult	$2,$2,$4
	lw	$6,%lo(d)($8)
	mult	$3,$3,$5
	mult1	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	mult	$2,$2,$6
	.set	macro
	.set	reorder

	.end	t1
	.p2align 3
	.globl	t2
	.ent	t2
t2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(a) # high
	lui	$10,%hi(d) # high
	lw	$8,%lo(a)($2)
	lui	$3,%hi(c) # high
	lw	$2,%lo(d)($10)
	lui	$4,%hi(b) # high
	lw	$6,%lo(c)($3)
	lui	$9,%hi(e) # high
	lw	$5,%lo(b)($4)
	xor	$3,$8,$2
	lw	$7,%lo(e)($9)
	and	$2,$8,$2
	and	$10,$6,$5
	xor	$4,$6,$5
	and	$2,$2,$10
	xor	$3,$3,$4
	or	$7,$7,$6
	or	$2,$2,$3
	or	$5,$5,$8
	or	$2,$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$5
	.set	macro
	.set	reorder

	.end	t2
	.p2align 3
	.globl	t3
	.ent	t3
t3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(u) # high
	lui	$4,%hi(v) # high
	lw	$3,%lo(u)($2)
	lui	$6,%hi(w) # high
	lw	$9,%lo(v)($4)
	lui	$5,%hi(a) # high
	lui	$7,%hi(b) # high
	lw	$8,%lo(w)($6)
	lw	$2,%lo(a)($5)
	addu	$3,$3,$9
	lw	$4,%lo(b)($7)
	addu	$3,$3,$8
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	t3
	.p2align 3
	.globl	t4
	.ent	t4
t4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$5,%hi(b) # high
	lui	$6,%hi(c) # high
	lw	$2,%lo(a)($3)
	lw	$4,%lo(b)($5)
	lui	$7,%hi(d) # high
	lw	$3,%lo(c)($6)
	lui	$8,%hi(u) # high
	lw	$5,%lo(d)($7)
	addu	$2,$2,$4
	lw	$6,%lo(u)($8)
	addu	$3,$3,$5
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$6
	.set	macro
	.set	reorder

	.end	t4
	.p2align 3
	.globl	t5
	.ent	t5
t5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$4,%hi(b2) # high
	lui	$2,%hi(b3) # high
	lbu	$3,%lo(b2)($4)
	lui	$7,%hi(b1) # high
	lbu	$5,%lo(b3)($2)
	lui	$6,%hi(b0) # high
	lbu	$4,%lo(b1)($7)
	dsll	$3,$3,16
	lbu	$2,%lo(b0)($6)
	dsll	$5,$5,24
	dsll	$4,$4,8
	daddu	$2,$2,$5
	daddu	$3,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$2,$3
	.set	macro
	.set	reorder

	.end	t5
	.p2align 3
	.globl	t6
	.ent	t6
t6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(d) # high
	lui	$3,%hi(b) # high
	lui	$4,%hi(a) # high
	lw	$5,%lo(d)($2)
	lw	$7,%lo(b)($3)
	lui	$2,%hi(p) # high
	lw	$3,%lo(a)($4)
	lui	$6,%hi(c) # high
	lw	$4,%lo(p)($2)
	sll	$5,$5,2
	addu	$3,$3,$7
	lw	$2,%lo(c)($6)
	addu	$4,$4,$5
	sll	$3,$3,2
	addu	$4,$4,$3
	sll	$2,$2,2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	t6
	.p2align 3
	.globl	t7
	.ent	t7
t7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(p) # high
	addu	$4,$4,$6
	lw	$3,%lo(p)($2)
	addu	$5,$5,$4
	sll	$5,$5,2
	addu	$5,$5,$3
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($5)
	.set	macro
	.set	reorder

	.end	t7

	.comm	a,4,4

	.comm	b,4,4

	.comm	c,4,4

	.comm	d,4,4

	.comm	e,4,4

	.comm	f,4,4

	.comm	g,4,4

	.comm	h,4,4

	.comm	i,4,4

	.comm	u,4,4

	.comm	v,4,4

	.comm	w,4,4

	.comm	b0,1,1

	.comm	b1,1,1

	.comm	b2,1,1

	.comm	b3,1,1

	.comm	p,4,4
