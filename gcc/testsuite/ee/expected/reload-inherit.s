	.file	1 "reload-inherit.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	k
	.file	2 "reload-inherit.c"
	.ent	k
k:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$3,$f12
	#nop
	move	$2,$3
	li	$4,4294901760			# 0xffff0000
	ori	$4,$4,0xf000
	and	$2,$2,$4
	mtc1	$2,$f0
	#nop
	mul.s	$f12,$f0,$f13
	lui	$2,%hi(g_c) # high
	lui	$3,%hi(g_b) # high
	l.s	$f2,%lo(g_c)($2)
	lui	$5,%hi(g_a) # high
	l.s	$f0,%lo(g_b)($3)
	lui	$2,%hi(g_two) # high
	mul.s	$f2,$f14,$f2
	l.s	$f1,%lo(g_a)($5)
	l.s	$f4,%lo(g_two)($2)
	mul.s	$f3,$f12,$f13
	add.s	$f0,$f0,$f2
	add.s	$f13,$f13,$f3
	mul.s	$f0,$f14,$f0
	add.s	$f1,$f1,$f0
	mul.s	$f14,$f14,$f1
	sub.s	$f14,$f12,$f14
	mfc1	$2,$f14
	sub.s	$f4,$f14,$f4
	mul.s	$f0,$f12,$f14
	div.s	$f0,$f0,$f4
	sub.s	$f0,$f0,$f13
	and	$2,$2,$4
	mtc1	$2,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f1
	.set	macro
	.set	reorder

	.end	k

	.comm	g_two,4,4

	.comm	g_a,4,4

	.comm	g_b,4,4

	.comm	g_c,4,4
