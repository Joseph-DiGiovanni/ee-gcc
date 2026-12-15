	.file	1 "fdiv.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "fdiv.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	div.s	$f0,$f12,$f13
	.set	macro
	.set	reorder

	.end	f
	.p2align 3
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div.s	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	g
	.p2align 3
	.globl	r
	.ent	r
r:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	rsqrt.s	$f0,$f12,$f13
	.set	macro
	.set	reorder

	.end	r
	.p2align 3
	.globl	r1
	.ent	r1
r1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	rsqrt.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	r1
	.p2align 3
	.globl	r2
	.ent	r2
r2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	div.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	r2
