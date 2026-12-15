	.file	1 "loop-exit-test.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f30
	.file	2 "loop-exit-test.c"
	.ent	f30
f30:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$4
	.set	noreorder
	.set	nomacro
	b	$L8
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L5:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$9
	.set	macro
	.set	reorder

	move	$9,$2
$L8:
	lw	$4,28($9)
	lw	$6,20($9)
	lw	$2,0($9)
	lw	$3,12($9)
	addu	$2,$2,$4
	lw	$7,8($9)
	addu	$3,$3,$6
	lw	$5,4($9)
	lw	$6,24($9)
	addu	$2,$2,$3
	lw	$4,16($9)
	addu	$5,$5,$7
	lw	$3,32($9)
	addu	$4,$4,$6
	lw	$7,36($9)
	addu	$5,$5,$4
	lw	$6,40($9)
	addu	$2,$2,$5
	lw	$8,44($9)
	addu	$2,$2,$3
	lw	$5,48($9)
	addu	$2,$2,$7
	lw	$4,52($9)
	addu	$2,$2,$6
	lw	$3,56($9)
	addu	$2,$2,$8
	addu	$2,$2,$5
	addu	$2,$2,$4
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L5
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f30
	.p2align 3
	.globl	f31
	.ent	f31
f31:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	move	$9,$4
	sd	$16,0($sp)
	sd	$31,16($sp)
	li	$16,65536			# 0x10000
	.set	noreorder
	.set	nomacro
	b	$L15
	ori	$16,$16,0x86a0
	.set	macro
	.set	reorder

	.p2align 3
$L12:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$9
	.set	macro
	.set	reorder

	move	$9,$2
$L15:
	lw	$4,28($9)
	lw	$6,20($9)
	lw	$2,0($9)
	lw	$3,12($9)
	addu	$2,$2,$4
	lw	$7,8($9)
	addu	$3,$3,$6
	lw	$5,4($9)
	lw	$6,24($9)
	addu	$2,$2,$3
	lw	$4,16($9)
	addu	$5,$5,$7
	lw	$3,32($9)
	addu	$4,$4,$6
	lw	$7,36($9)
	addu	$5,$5,$4
	lw	$6,40($9)
	addu	$2,$2,$5
	lw	$8,44($9)
	addu	$2,$2,$3
	lw	$5,48($9)
	addu	$2,$2,$7
	lw	$4,52($9)
	addu	$2,$2,$6
	lw	$3,56($9)
	addu	$2,$2,$8
	addu	$2,$2,$5
	addu	$2,$2,$4
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	bne	$2,$16,$L12
	ld	$31,16($sp)
	.set	macro
	.set	reorder

	move	$2,$0
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f31
