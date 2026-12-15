	.file	1 "soft-float-varargs.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	sum
	.text
	.file	2 "soft-float-varargs.c"
	.ent	sum
sum:
	.frame	$sp,112,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-112
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	sd	$5,56($sp)
	sd	$31,0($sp)
	addu	$5,$sp,112
	sd	$6,64($sp)
	sd	$7,72($sp)
	sd	$8,80($sp)
	sd	$9,88($sp)
	sd	$10,96($sp)
	.set	noreorder
	.set	nomacro
	jal	vs
	sd	$11,104($sp)
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	sum
	.p2align 3
	.globl	dsum
	.text
	.ent	dsum
dsum:
	.frame	$sp,128,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-112
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$16,0($sp)
	move	$16,$4
	sd	$5,72($sp)
	sd	$31,16($sp)
	move	$4,$0
	sd	$6,80($sp)
	addu	$5,$sp,128
	sd	$7,88($sp)
	sd	$8,96($sp)
	sd	$9,104($sp)
	sd	$10,112($sp)
	.set	noreorder
	.set	nomacro
	jal	vs
	sd	$11,120($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	litodp
	move	$4,$2
	.set	macro
	.set	reorder

	move	$5,$16
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$2
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	dsum
