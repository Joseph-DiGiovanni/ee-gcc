	.file	1 "block-lcm-edges.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "block-lcm-edges.c"
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	move	$16,$4
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L4
	move	$4,$5
	.set	macro
	.set	reorder

	jal	q
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L6
	li	$2,4			# 0x4
	.set	macro
	.set	reorder

$L4:
	.set	noreorder
	.set	nomacro
	jal	q
	move	$4,$16
	.set	macro
	.set	reorder

$L6:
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
	.globl	h
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$5
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L14
	addu	$3,$4,-1
	.set	macro
	.set	reorder

	li	$4,-1			# 0xffffffffffffffff
	.p2align 3
$L11:
	addu	$2,$2,3
	addu	$3,$3,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$3,$4,$L11
$L14:
	j	$31
	.end	h
	.p2align 3
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L16
	move	$3,$0
	.set	macro
	.set	reorder

	lw	$3,0($5)
$L16:
	lw	$2,0($5)
	li.s	$f0,2.00000000000000000000e0
	addu	$2,$3,$2
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,0($6)
	.set	macro
	.set	reorder

	.end	g
