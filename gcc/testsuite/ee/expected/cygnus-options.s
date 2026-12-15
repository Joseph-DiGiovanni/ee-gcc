	.file	1 "cygnus-options.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 4
	.globl	f1
	.file	2 "cygnus-options.c"
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(b) # high
	subu	$sp,$sp,32
	l.s	$f12,%lo(b)($2)
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	fptodp
	lui	$16,%hi(a) # high
	.set	macro
	.set	reorder

	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	dptofp
	move	$4,$2
	.set	macro
	.set	reorder

	s.s	$f0,%lo(a)($16)
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.p2align 4
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(b) # high
	li.d	$4,1.50000000000000000000e0
	l.s	$f0,%lo(b)($2)
	lui	$3,%hi(a) # high
	lui	$2,%hi(d) # high
	add.s	$f0,$f0,$f0
	sd	$4,%lo(d)($2)
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,%lo(a)($3)
	.set	macro
	.set	reorder

	.end	f2
	.p2align 4
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	move	$18,$4
	sd	$31,48($sp)
	sd	$17,16($sp)
	move	$4,$0
	.set	noreorder
	.set	nomacro
	blez	$18,$L16
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	move	$17,$5
	move	$16,$18
	.p2align 4,,2
$L8:
	lw	$2,0($17)
	#nop
	sll	$3,$2,1
	addu	$3,$3,$2
	addu	$4,$4,$3
	slt	$2,$4,101
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L19
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	jal	g
	move	$4,$2
$L19:
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L8
	addu	$17,$17,4
	.set	macro
	.set	reorder

$L16:
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	beq	$18,$2,$L12
	li	$2,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$18,$2,$L13
	li	$2,16			# 0x10
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L20
	ld	$31,48($sp)
	.set	macro
	.set	reorder

	.p2align 2,,3
$L12:
	li	$4,3			# 0x3
$L13:
	jal	g
	ld	$31,48($sp)
$L20:
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3

	.comm	a,4,4

	.comm	b,4,4

	.comm	d,8,8
