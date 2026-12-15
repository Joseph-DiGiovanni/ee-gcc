	.file	1 "short-loop.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	k0
	.file	2 "short-loop.c"
	.ent	k0
k0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L5:
	addu	$5,$5,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$0,$L5
	j	$31
	.end	k0
	.p2align 3
	.globl	k1
	.ent	k1
k1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L11:
	sw	$6,4($4)
	addu	$5,$5,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$0,$L11
	j	$31
	.end	k1
	.p2align 3
	.globl	k3
	.ent	k3
k3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L16:
	sw	$6,4($4)
	addu	$5,$5,-1
	sw	$6,8($4)
	sw	$6,12($4)
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$0,$L16
	j	$31
	.end	k3
	.p2align 3
	.globl	k4
	.ent	k4
k4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L21:
	sw	$6,4($4)
	addu	$5,$5,-1
	sw	$6,8($4)
	sw	$6,12($4)
	sw	$6,16($4)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L21
	nop
	.set	macro
	.set	reorder

	j	$31
	.end	k4
	.p2align 3
	.globl	k5
	.ent	k5
k5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L26:
	sw	$6,4($4)
	addu	$5,$5,-1
	sw	$6,8($4)
	sw	$6,12($4)
	sw	$6,16($4)
	sw	$6,20($4)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L26
	nop
	.set	macro
	.set	reorder

	j	$31
	.end	k5
	.p2align 3
	.globl	k6
	.ent	k6
k6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L31:
	sw	$6,4($4)
	addu	$5,$5,-1
	sw	$6,8($4)
	sw	$6,12($4)
	sw	$6,16($4)
	sw	$6,20($4)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L31
	sw	$6,24($4)
	.set	macro
	.set	reorder

	j	$31
	.end	k6
	.p2align 3
	.globl	mid
	.ent	mid
mid:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	b	$L38
	sw	$6,8($4)
	.set	macro
	.set	reorder

	.p2align 3
$L37:
	sw	$6,4($4)
	sw	$6,8($4)
$L38:
	addu	$5,$5,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$0,$L37
	j	$31
	.end	mid
	.p2align 3
	.globl	branchy
	.ent	branchy
branchy:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L44:
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L42
	addu	$5,$5,-1
	.set	macro
	.set	reorder

	sw	$6,4($4)
$L42:
	bne	$5,$0,$L44
	j	$31
	.end	branchy
	.p2align 3
	.globl	inf
	.ent	inf
inf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L48:
	#.set	volatile
	sw	$0,0($4)
	#.set	novolatile
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	b	$L48
	.end	inf
	.p2align 3
	.globl	quot
	.ent	quot
quot:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	move	$3,$0
	.p2align 3
$L54:
	div	$0,$2,$5
	.set	noreorder
	beql	$5,$3,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L54
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	quot
	.p2align 3
	.globl	u1
	.ent	u1
u1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L60:
	addu	$4,$4,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$0,$L60
	j	$31
	.end	u1
	.p2align 3
	.globl	u3
	.ent	u3
u3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L65:
	sw	$5,4($4)
	addu	$5,$5,-1
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$0,$L65
	j	$31
	.end	u3
	.p2align 3
	.globl	u4
	.ent	u4
u4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L70:
	sw	$5,4($4)
	sw	$5,8($4)
	sw	$5,12($4)
	addu	$5,$5,-1
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L70
	nop
	.set	macro
	.set	reorder

	j	$31
	.end	u4
	.p2align 3
	.globl	u5
	.ent	u5
u5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L75:
	sw	$5,4($4)
	sw	$5,8($4)
	sw	$5,12($4)
	sw	$5,16($4)
	addu	$5,$5,-1
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L75
	nop
	.set	macro
	.set	reorder

	j	$31
	.end	u5
	.p2align 3
	.globl	u6
	.ent	u6
u6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sw	$5,4($4)
	.p2align 3
$L81:
	sw	$5,8($4)
	sw	$5,12($4)
	sw	$5,16($4)
	sw	$5,20($4)
	addu	$5,$5,-1
	.set	noreorder
	.set	nomacro
	bnel	$5,$0,$L81
	sw	$5,4($4)
	.set	macro
	.set	reorder

	j	$31
	.end	u6
