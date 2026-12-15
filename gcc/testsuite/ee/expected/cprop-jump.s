	.file	1 "cprop-jump.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	normalize
	.file	2 "cprop-jump.c"
	.ent	normalize
normalize:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$0
	move	$16,$4
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L3
	move	$16,$17
	.set	macro
	.set	reorder

$L3:
	move	$2,$16
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	normalize
