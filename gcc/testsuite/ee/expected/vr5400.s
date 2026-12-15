	.file	1 "vr5400.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	mac4
	.file	2 "vr5400.c"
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
	.globl	msac
	.ent	msac
msac:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$5,$6
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$3
	.set	macro
	.set	reorder

	.end	msac
	.p2align 3
	.globl	mscloop
	.ent	mscloop
mscloop:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtlo	$0
	#nop
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L9
	addu	$7,$6,-1
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffffffffffff
	.p2align 3
$L7:
	lw	$3,0($4)
	addu	$7,$7,-1
	lw	$2,0($5)
	addu	$4,$4,4
	addu	$5,$5,4
	msac	$0,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$7,$6,$L7
	nop
	.set	macro
	.set	reorder

$L9:
	mflo	$2
	#nop
	j	$31
	.end	mscloop
	.p2align 3
	.globl	negloop
	.ent	negloop
negloop:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L16
	addu	$7,$6,-1
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffffffffffff
	.p2align 3
$L13:
	lw	$3,0($4)
	addu	$7,$7,-1
	lw	$2,0($5)
	addu	$4,$4,4
	addu	$5,$5,4
	muls	$2,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$7,$6,$L13
	sw	$2,20($5)
	.set	macro
	.set	reorder

$L16:
	j	$31
	.end	negloop
	.p2align 3
	.globl	mulneg
	.ent	mulneg
mulneg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	muls	$2,$4,$5
	.set	macro
	.set	reorder

	.end	mulneg
	.p2align 3
	.globl	neghigh
	.ent	neghigh
neghigh:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	mulshi	$2,$4,$5
	.set	macro
	.set	reorder

	.end	neghigh
	.p2align 3
	.globl	uneghigh
	.ent	uneghigh
uneghigh:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	mulshiu	$2,$4,$5
	.set	macro
	.set	reorder

	.end	uneghigh
	.p2align 3
	.globl	dmsac
	.ent	dmsac
dmsac:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	msac	$0,$5,$6
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$3
	.set	macro
	.set	reorder

	.end	dmsac
	.p2align 3
	.globl	dumsac
	.ent	dumsac
dumsac:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	msacu	$0,$5,$6
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$3
	.set	macro
	.set	reorder

	.end	dumsac
	.p2align 3
	.globl	dmuls
	.ent	dmuls
dmuls:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	muls	$0,$4,$5
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$3
	.set	macro
	.set	reorder

	.end	dmuls
	.p2align 3
	.globl	dmulsu
	.ent	dmulsu
dmulsu:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mulsu	$0,$4,$5
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$3
	.set	macro
	.set	reorder

	.end	dmulsu
	.p2align 3
	.globl	rotr5
	.ent	rotr5
rotr5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	ror	$2,$2,5
	.set	macro
	.set	reorder

	.end	rotr5
	.p2align 3
	.globl	rotl5
	.ent	rotl5
rotl5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	ror	$2,$2,27
	.set	macro
	.set	reorder

	.end	rotl5
	.p2align 3
	.globl	drotr5
	.ent	drotr5
drotr5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	dror	$2,$2,5
	.set	macro
	.set	reorder

	.end	drotr5
	.p2align 3
	.globl	drotl40
	.ent	drotl40
drotl40:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	dror	$2,$2,24
	.set	macro
	.set	reorder

	.end	drotl40
