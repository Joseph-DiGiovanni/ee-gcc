	.file	1 "hoist-size.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "hoist-size.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L3
	dsra	$3,$2,32
	.set	macro
	.set	reorder

	dsll	$3,$3,32
	dsra	$3,$3,32
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,0($6)
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	lw	$2,4($6)
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	f
	.p2align 3
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L7
	srl	$4,$4,5
	.set	macro
	.set	reorder

	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	beql	$5,$2,$L8
	lw	$2,4($6)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	xor	$2,$4,$5
	.set	macro
	.set	reorder

	.p2align 2
$L7:
	lw	$2,0($6)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.p2align 2
$L8:
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	g
