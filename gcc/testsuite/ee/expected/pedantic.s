	.file	1 "pedantic.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	cmp
	.text
	.file	2 "pedantic.c"
	.ent	cmp
cmp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	cmp

	.comm	ll,8,8

	.comm	z,0,8
