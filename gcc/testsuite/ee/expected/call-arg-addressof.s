	.file	1 "call-arg-addressof.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	h
	.file	2 "call-arg-addressof.c"
	.ent	h
h:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	move	$2,$4
	subu	$sp,$sp,32
	sw	$2,0($sp)
	sd	$31,16($sp)
	jal	f
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	h
