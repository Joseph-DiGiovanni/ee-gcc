	.file	1 "user-label.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "user-label.c"
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L4
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	ld	$16,0($sp)
	li	$5,2			# 0x2
	.set	noreorder
	.set	nomacro
	j	m
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	m
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	move	$4,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	li	$5,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	m
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	move	$5,$0
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	m
	move	$16,$4
	.set	macro
	.set	reorder

	move	$4,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	li	$5,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	m
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L11
	li	$2,3			# 0x3
	.set	macro
	.set	reorder

	li	$2,2			# 0x2
	sw	$2,4($4)
	li	$2,3			# 0x3
$L11:
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,8($4)
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g4
	move	$4,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L22
	move	$4,$0
	.set	macro
	.set	reorder

	li	$4,1			# 0x1
$L22:
	lui	$3,%hi(heap) # high
	ld	$31,0($sp)
	lw	$2,%lo(heap)($3)
	sw	$4,%lo(heap)($3)
	addu	$2,$2,-8
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	lui	$17,%hi(heap) # high
	sd	$31,32($sp)
	move	$16,$5
$L25:
	.set	noreorder
	.set	nomacro
	jal	g4
	move	$4,$16
	.set	macro
	.set	reorder

	li	$2,5			# 0x5
	.set	noreorder
	.set	nomacro
	b	$L25
	sw	$2,%lo(heap)($17)
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	lw	$6,4($4)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L36
	move	$2,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L45
	li	$6,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 2
$L36:
	.set	noreorder
	.set	nomacro
	jal	g4
	move	$4,$2
	.set	macro
	.set	reorder

	lw	$6,4($2)
	li	$2,1			# 0x1
	movn	$6,$2,$6
$L45:
	lui	$4,%hi(heap) # high
	li	$3,3			# 0x3
	lw	$2,%lo(heap)($4)
	ld	$31,0($sp)
	sw	$3,-8($2)
	addu	$2,$2,-8
	sw	$6,4($2)
	lw	$3,%lo(heap)($4)
	#nop
	addu	$3,$3,-8
	sw	$3,%lo(heap)($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6

	.comm	heap,4,4
