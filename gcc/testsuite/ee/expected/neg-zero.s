	.file	1 "neg-zero.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	nf
	.sdata
	.align	2
	.type	 nf,@object
	.size	 nf,4
nf:
	.word	0x80000000		# 0 (float)
	.globl	nd
	.align	3
	.type	 nd,@object
	.size	 nd,8
nd:
	.word	0x00000000		# 0
	.word	0x80000000
	.globl	f2
	.align	2
	.type	 f2,@object
	.size	 f2,4
f2:
	.word	0x3fc00000		# 1.5 (float)
	.align	3
$LC0:
	.word	0x00000000		# 0
	.word	0x80000000
	.text
	.p2align 3
	.globl	d
	.file	2 "neg-zero.c"
	.ent	d
d:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$fp,0($sp)
	move	$fp,$sp
	ld	$2,$LC0
	b	$L2
	.p2align 2
$L2:
	move	$sp,$fp
	ld	$fp,0($sp)
	addu	$sp,$sp,16
	j	$31
	.end	d
	.sdata
	.align	2
$LC1:
	.word	0x80000000		# 0 (float)
	.text
	.p2align 3
	.globl	ff
	.ent	ff
ff:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$fp,0($sp)
	move	$fp,$sp
	l.s	$f0,$LC1
	b	$L3
	.p2align 2
$L3:
	move	$sp,$fp
	ld	$fp,0($sp)
	addu	$sp,$sp,16
	j	$31
	.end	ff
