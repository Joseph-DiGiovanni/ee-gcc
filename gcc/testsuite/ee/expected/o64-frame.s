	.file	1 "o64-frame.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	h
	.file	2 "o64-frame.c"
	.ent	h
h:
	.frame	$fp,64,$31		# vars= 0, regs= 4/0, args= 32, extra= 0
	.mask	0xc0000000,-16
	.fmask	0x00000000,0
	sll	$4,$4,3
	subu	$sp,$sp,64
	srl	$4,$4,3
	sd	$fp,32($sp)
	addu	$4,$4,22
	sd	$31,48($sp)
	srl	$4,$4,3
	move	$fp,$sp
	sll	$4,$4,3
	subu	$sp,$sp,$4
	addu	$4,$sp,47
	srl	$4,$4,4
	.set	noreorder
	.set	nomacro
	jal	g
	sll	$4,$4,4
	.set	macro
	.set	reorder

	li	$2,1			# 0x1
	move	$sp,$fp
	ld	$31,48($sp)
	ld	$fp,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	h
	.p2align 3
	.globl	get_complex
	.ent	get_complex
get_complex:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$4,%hi(gcd) # high
	ld	$2,%lo(gcd)($4)
	addiu	$4,$4,%lo(gcd) # low
	.set	noreorder
	.set	nomacro
	j	$31
	ld	$3,8($4)
	.set	macro
	.set	reorder

	.end	get_complex

	.comm	gcd,16,8
