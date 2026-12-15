	.file	1 "sibcall-stack-args.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "sibcall-stack-args.c"
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 0/0, args= 16, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lw	$2,16($sp)
	#nop
	addu	$2,$2,1
	sw	$2,16($sp)
	.set	noreorder
	.set	nomacro
	j	h
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 0/0, args= 16, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lw	$2,16($sp)
	lw	$3,24($sp)
	sw	$2,24($sp)
	sw	$3,16($sp)
	.set	noreorder
	.set	nomacro
	j	h2
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	addu	$2,$4,$5
	sd	$31,16($sp)
	li	$6,3			# 0x3
	sw	$2,0($sp)
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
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

	.end	f3
