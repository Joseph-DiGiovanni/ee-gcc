	.file	1 "madd-3900.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	mac4
	.file	2 "madd-3900.c"
	.ent	mac4
mac4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	mult	$10,$10,$11
	mult1	$6,$6,$7
	mult	$3,$8,$9
	addu	$4,$2,$10
	addu	$2,$3,$6
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	mac4
	.p2align 3
	.globl	dot8
	.ent	dot8
dot8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,24($5)
	lw	$12,24($4)
	lw	$3,28($5)
	lw	$8,28($4)
	mult	$12,$12,$2
	lw	$6,20($5)
	lw	$9,20($4)
	mult	$8,$8,$3
	lw	$2,8($5)
	lw	$10,8($4)
	mult	$9,$9,$6
	lw	$7,0($4)
	lw	$3,0($5)
	mult	$10,$10,$2
	lw	$6,12($4)
	lw	$11,12($5)
	mult	$2,$7,$3
	mult	$3,$6,$11
	addu	$7,$2,$8
	lw	$2,4($4)
	addu	$6,$3,$9
	lw	$8,4($5)
	lw	$3,16($4)
	addu	$7,$7,$6
	lw	$4,16($5)
	mult	$5,$2,$8
	addu	$2,$5,$10
	mult	$5,$3,$4
	addu	$3,$5,$12
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$7,$2
	.set	macro
	.set	reorder

	.end	dot8
	.p2align 3
	.globl	dot2loop
	.ent	dot2loop
dot2loop:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$8,$4
	move	$7,$5
	mtlo	$0
	#nop
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L9
	addu	$9,$6,-1
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffffffffffff
	.p2align 3
$L7:
	lw	$2,0($7)
	addu	$9,$9,-1
	lw	$4,0($8)
	lw	$5,4($8)
	madd	$4,$2
	lw	$3,4($7)
	addu	$8,$8,8
	addu	$7,$7,8
	.set	noreorder
	.set	nomacro
	bne	$9,$6,$L7
	madd	$5,$3
	.set	macro
	.set	reorder

$L9:
	mflo	$2
	#nop
	j	$31
	.end	dot2loop
	.p2align 3
	.globl	msub
	.ent	msub
msub:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mflo	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	msub
