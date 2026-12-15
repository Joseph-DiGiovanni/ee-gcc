	.file	1 "single-bit.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	a1
	.file	2 "single-bit.c"
	.ent	a1
a1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sra	$4,$4,$5
	andi	$4,$4,0x1
	beq	$4,$0,$L4
	j	f
	.p2align 2
$L4:
	j	$31
	.end	a1
	.p2align 3
	.globl	a2
	.ent	a2
a2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sra	$4,$4,$5
	andi	$4,$4,0x1
	beq	$4,$0,$L7
	j	f
	.p2align 2
$L7:
	j	$31
	.end	a2
	.p2align 3
	.globl	a5
	.ent	a5
a5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sra	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x1
	.set	macro
	.set	reorder

	.end	a5
	.p2align 3
	.globl	a6
	.ent	a6
a6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x1
	sll	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	and	$2,$2,$4
	.set	macro
	.set	reorder

	.end	a6
	.p2align 3
	.globl	a7
	.ent	a7
a7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	srl	$4,$4,$5
	andi	$4,$4,0x1
	beq	$4,$0,$L12
	j	f
	.p2align 2
$L12:
	j	$31
	.end	a7
	.p2align 3
	.globl	b1
	.ent	b1
b1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sra	$4,$4,$5
	andi	$4,$4,0x1
	beq	$4,$0,$L15
	j	f
	.p2align 2
$L15:
	j	$31
	.end	b1
	.p2align 3
	.globl	b2
	.ent	b2
b2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x1
	sll	$2,$2,$5
	andi	$2,$2,0xffff
	and	$2,$2,$4
	beq	$2,$0,$L18
	j	f
	.p2align 2
$L18:
	j	$31
	.end	b2
	.p2align 3
	.globl	b3
	.ent	b3
b3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sra	$4,$4,$5
	andi	$4,$4,0x1
	beq	$4,$0,$L21
	j	f
	.p2align 2
$L21:
	j	$31
	.end	b3
	.p2align 3
	.globl	b4
	.ent	b4
b4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	srl	$4,$4,$5
	andi	$4,$4,0x1
	beq	$4,$0,$L24
	j	f
	.p2align 2
$L24:
	j	$31
	.end	b4
