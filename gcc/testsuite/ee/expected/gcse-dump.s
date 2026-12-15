	.file	1 "gcse-dump.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "gcse-dump.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L4
	move	$9,$0
	.set	macro
	.set	reorder

	lui	$8,%hi(a) # high
	lui	$7,%hi(q) # high
	sll	$6,$4,2
	addiu	$2,$8,%lo(a) # low
	lw	$5,%lo(q)($7)
	addu	$2,$6,$2
	lw	$4,0($2)
	lw	$3,0($5)
	.set	noreorder
	.set	nomacro
	b	$L3
	addu	$9,$4,$3
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	sll	$6,$4,2
	lui	$8,%hi(a) # high
	lui	$7,%hi(q) # high
$L3:
	lw	$4,%lo(q)($7)
	li	$2,2			# 0x2
	addiu	$3,$8,%lo(a) # low
	sw	$2,0($4)
	addu	$3,$6,$3
	lw	$4,%lo(q)($7)
	lw	$2,0($3)
	lw	$5,0($4)
	addu	$2,$9,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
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
	move	$6,$4
	slt	$2,$5,$6
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L6
	lui	$2,%hi(a) # high
	.set	macro
	.set	reorder

	sll	$3,$5,2
	addiu	$2,$2,%lo(a) # low
	sll	$4,$6,2
	addu	$4,$4,$2
	addu	$3,$3,$2
	lw	$5,0($4)
	lw	$2,0($3)
	.set	noreorder
	.set	nomacro
	j	$31
	mult	$2,$5,$2
	.set	macro
	.set	reorder

	.p2align 2
$L6:
	sll	$5,$5,2
	addiu	$2,$2,%lo(a) # low
	sll	$3,$6,2
	addu	$5,$5,$2
	addu	$3,$3,$2
	lw	$2,0($3)
	lw	$4,0($5)
	#nop
	mult	$3,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$6
	.set	macro
	.set	reorder

	.end	g

	.comm	a,40,8

	.comm	q,4,4
