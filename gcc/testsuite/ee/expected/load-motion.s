	.file	1 "load-motion.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.text
	.file	2 "load-motion.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$4,$L11
	move	$7,$0
	.set	macro
	.set	reorder

	lw	$6,a
	slt	$8,$4,5
	lw	$5,b
	addu	$6,$6,1
	.p2align 3
$L10:
	addu	$5,$5,2
	sw	$6,a
	.set	noreorder
	.set	nomacro
	bne	$8,$0,$L5
	sw	$5,b
	.set	macro
	.set	reorder

	lw	$3,c
	#nop
	sll	$2,$3,1
	addu	$2,$2,$3
	sw	$2,c
$L5:
	addu	$7,$7,1
	slt	$2,$7,$4
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L10
	addu	$6,$6,1
	.set	macro
	.set	reorder

$L11:
	j	$31
	.end	f
	.p2align 3
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,a
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L13
	move	$3,$2
	.set	macro
	.set	reorder

	move	$3,$4
	sw	$3,a
$L13:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$3
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	h
	.text
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$4,$L21
	move	$5,$0
	.set	macro
	.set	reorder

	lw	$6,s
	.p2align 3
$L18:
	lw	$2,s+4
	addu	$5,$5,1
	slt	$3,$5,$4
	addu	$2,$2,3
	sw	$2,s+4
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L18
	nop
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.p2align 2
$L21:
	lw	$6,s
	#nop
	move	$2,$6
	j	$31
	.end	h

	.comm	a,4,4

	.comm	b,4,4

	.comm	c,4,4

	.comm	s,8,8
