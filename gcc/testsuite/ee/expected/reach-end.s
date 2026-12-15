	.file	1 "reach-end.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	a
	.file	2 "reach-end.c"
	.ent	a
a:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L4
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

$L4:
	j	$31
	.end	a
	.p2align 3
	.globl	d
	.ent	d
d:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	bne	$4,$0,$L7
	j	nr
	.p2align 2
$L7:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.end	d
	.p2align 3
	.globl	exit
	.ent	exit
exit:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	j	g
	.end	exit
	.p2align 3
	.globl	abort
	.ent	abort
abort:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.p2align 3
$L12:
	jal	g
	b	$L12
	.end	abort
	.p2align 3
	.globl	m
	.ent	m
m:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$3,$4
	.set	macro
	.set	reorder

	.end	m
	.p2align 3
	.ent	n
n:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L20
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

$L20:
	j	$31
	.end	n
	.p2align 3
	.globl	p
	.ent	p
p:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	n
	ld	$31,0($sp)
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	p
	.p2align 3
	.globl	q
	.ent	q
q:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,32($sp)
	move	$16,$6
	move	$5,$16
	lw	$2,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	move	$5,$16
	.set	noreorder
	.set	nomacro
	jal	$31,$17
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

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

	.end	q
	.p2align 3
	.globl	k
	.ent	k
k:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L23
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

$L23:
	j	$31
	.end	k
