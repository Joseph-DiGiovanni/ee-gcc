	.file	1 "nullcheck-unreachable.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "nullcheck-unreachable.c"
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	addu	$16,$5,-1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L11
	lw	$2,0($4)
	.set	macro
	.set	reorder

	.p2align 3
$L7:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	b	$L7
	.p2align 2
$L11:
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f
	.p2align 3
	.globl	k
	.ent	k
k:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	move	$16,$5
	.p2align 3
$L14:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	b	$L14
	.end	k
