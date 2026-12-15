	.file	1 "r4000-costs.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	div7
	.text
	.file	2 "r4000-costs.c"
	.ent	div7
div7:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	dli	$5,0xffffffff92492493		# -1840700269
	sd	$16,0($sp)
	move	$16,$4
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	move	$4,$16
	.set	macro
	.set	reorder

	dsra	$2,$2,32
	sra	$3,$16,31
	addu	$2,$2,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	sra	$2,$2,2
	subu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	div7
	.p2align 3
	.globl	round8
	.text
	.ent	round8
round8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$3,-1			# 0xffffffffffffffff
	addu	$2,$4,7
	slt	$3,$3,$4
	movn	$2,$4,$3
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,3
	.set	macro
	.set	reorder

	.end	round8
	.p2align 3
	.globl	sel
	.text
	.ent	sel
sel:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$5,$6
	.set	macro
	.set	reorder

	.end	sel
