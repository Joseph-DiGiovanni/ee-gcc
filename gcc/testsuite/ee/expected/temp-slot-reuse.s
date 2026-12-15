	.file	1 "temp-slot-reuse.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "temp-slot-reuse.c"
	.ent	f
f:
	.frame	$sp,80,$31		# vars= 16, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$16,16($sp)
	move	$16,$4
	sd	$18,48($sp)
	sd	$17,32($sp)
	move	$4,$sp
	sd	$31,64($sp)
	.set	noreorder
	.set	nomacro
	jal	u
	addu	$17,$16,1
	.set	macro
	.set	reorder

	li	$18,1			# 0x1
	sll	$16,$16,2
	move	$4,$sp
	addu	$2,$sp,$16
	sw	$18,0($2)
	.set	noreorder
	.set	nomacro
	jal	u
	lw	$16,4($sp)
	.set	macro
	.set	reorder

	sll	$17,$17,2
	ld	$31,64($sp)
	addu	$2,$sp,$17
	sw	$18,0($2)
	ld	$18,48($sp)
	lw	$2,4($sp)
	ld	$17,32($sp)
	addu	$2,$16,$2
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f
	.p2align 3
	.globl	h
	.ent	h
h:
	.frame	$sp,96,$31		# vars= 32, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$16,32($sp)
	move	$16,$4
	sd	$18,64($sp)
	sd	$17,48($sp)
	move	$4,$sp
	sd	$31,80($sp)
	.set	noreorder
	.set	nomacro
	jal	u
	li	$18,1			# 0x1
	.set	macro
	.set	reorder

	sll	$16,$16,2
	addu	$4,$sp,16
	addu	$17,$sp,$16
	sw	$18,0($17)
	lw	$2,4($sp)
	.set	noreorder
	.set	nomacro
	jal	u
	sw	$2,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	u
	move	$4,$sp
	.set	macro
	.set	reorder

	sw	$18,0($17)
	addu	$4,$sp,20
	lw	$2,4($sp)
	.set	noreorder
	.set	nomacro
	jal	u
	sw	$2,20($sp)
	.set	macro
	.set	reorder

	ld	$31,80($sp)
	move	$2,$0
	ld	$18,64($sp)
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	h
	.p2align 3
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	s
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ui
	lw	$4,4($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	t
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	uf
	l.s	$f12,8($sp)
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	g1
	.p2align 3
	.globl	g2
	.ent	g2
g2:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	s
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ui
	lw	$4,4($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	s
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ui
	lw	$4,8($sp)
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	g2
	.p2align 3
	.globl	g3
	.ent	g3
g3:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	t
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	uf
	l.s	$f12,4($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	s
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ui
	lw	$4,8($sp)
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	g3
