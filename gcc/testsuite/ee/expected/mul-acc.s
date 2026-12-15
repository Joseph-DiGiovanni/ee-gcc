	.file	1 "mul-acc.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	a1
	.file	2 "mul-acc.c"
	.ent	a1
a1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$6
	.set	macro
	.set	reorder

	.end	a1
	.p2align 3
	.globl	a2
	.ent	a2
a2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$3,$4
	addu	$4,$6,$7
	slt	$7,$7,4
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L5
	mult	$6,$3,$5
	.set	macro
	.set	reorder

	sll	$2,$4,3
	subu	$2,$2,$4
	addu	$4,$2,2
$L5:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$4
	.set	macro
	.set	reorder

	.end	a2
	.p2align 3
	.globl	b1
	.ent	b1
b1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5
	addu	$2,$6,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	b1
	.p2align 3
	.globl	b2
	.ent	b2
b2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5
	lw	$2,0($6)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	b2
	.p2align 3
	.globl	b4
	.ent	b4
b4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$4,$5
	addu	$6,$6,$7
	sw	$6,0($8)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$6
	.set	macro
	.set	reorder

	.end	b4
	.p2align 3
	.globl	c1
	.ent	c1
c1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$5,$6
	mflo	$2
	#nop
	#nop
	mult	$3,$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$4
	.set	macro
	.set	reorder

	.end	c1
	.p2align 3
	.globl	d1
	.ent	d1
d1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	addu	$4,$2,$6
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,0($7)
	.set	macro
	.set	reorder

	.end	d1
	.p2align 3
	.globl	d2
	.ent	d2
d2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	addu	$4,$2,$6
	sw	$4,4($7)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,0($7)
	.set	macro
	.set	reorder

	.end	d2
