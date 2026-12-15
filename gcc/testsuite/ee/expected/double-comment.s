	.file	1 "double-comment.i"
	.section	.text
gcc2_compiled.:
__gnu_compiled_c:
	.globl	big
	.data
	.align	3
	.type	 big,@object
	.size	 big,8
big:
	.word	0x00000000		# 18446744073709552000
	.word	0x43f00000
	.globl	bigger
	.align	3
	.type	 bigger,@object
	.size	 bigger,8
bigger:
	.word	0x60913d00		# 10000000000000000000
	.word	0x43e158e4
	.globl	huge
	.align	3
	.type	 huge,@object
	.size	 huge,8
huge:
	.word	0xd6e2ef50		# 1e+021
	.word	0x444b1ae4
	.rdata
	.align	3
$LC0:
	.word	0x00000000		# 18446744073709552000
	.word	0x43f00000
	.text
	.p2align 3
	.globl	f
	.file	2 "double-comment.c"
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	bltz	$4,$L4
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	jal	__floatdidf
	.set	noreorder
	.set	nomacro
	b	$L6
	move	$4,$2
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	dsrl	$2,$4,1
	andi	$4,$4,0x1
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	or	$4,$4,$2
	.set	macro
	.set	reorder

	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$4
	.set	macro
	.set	reorder

	move	$4,$2
$L6:
	lui	$2,%hi($LC0) # high
	.set	noreorder
	.set	nomacro
	jal	dpadd
	ld	$5,%lo($LC0)($2)
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f
