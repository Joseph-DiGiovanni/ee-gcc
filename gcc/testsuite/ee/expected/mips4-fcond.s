	.file	1 "mips4-fcond.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "mips4-fcond.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.eq.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L4
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L4:
	j	$31
	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$4,$4,$5
	move	$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	movn	$2,$7,$4
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mov.s	$f0,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	movz.s	$f0,$f13,$4
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.le.s	$f13,$f12
	mov.s	$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	movt.s	$f0,$f15,$fcc0
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1f	$L17
	move	$2,$5
	.set	macro
	.set	reorder

	move	$2,$4
$L17:
	j	$31
	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1f	$L21
	move	$2,$5
	.set	macro
	.set	reorder

	move	$2,$4
$L21:
	j	$31
	.end	f6
