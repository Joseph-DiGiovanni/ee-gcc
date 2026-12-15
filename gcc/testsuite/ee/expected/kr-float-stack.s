	.file	1 "kr-float-stack.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "kr-float-stack.c"
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	ld	$4,16($sp)
	sd	$31,0($sp)
	jal	dptofp
	lui	$2,%hi(gf) # high
	ld	$31,0($sp)
	s.s	$f0,%lo(gf)($2)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f
