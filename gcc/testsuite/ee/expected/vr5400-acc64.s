	.file	1 "vr5400-acc64.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	dmacloop
	.file	2 "vr5400-acc64.c"
	.ent	dmacloop
dmacloop:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtlo	$0
	mthi	$0
	#nop
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L7
	addu	$7,$6,-1
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffffffffffff
	.p2align 3
$L5:
	lw	$3,0($4)
	lw	$2,0($5)
	#nop
	macc	$0,$3,$2
	addu	$5,$5,4
	addu	$4,$4,4
	addu	$7,$7,-1
	.set	noreorder
	.set	nomacro
	bne	$7,$6,$L5
	nop
	.set	macro
	.set	reorder

$L7:
	mflo	$4
	#nop
	#nop
	dsll	$4,$4,32
	dsrl	$4,$4,32
	mfhi	$3
	#nop
	#nop
	dsll	$3,$3,32
	or	$3,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	dmacloop
	.p2align 3
	.globl	dumacloop
	.ent	dumacloop
dumacloop:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtlo	$0
	mthi	$0
	#nop
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L13
	addu	$7,$6,-1
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffffffffffff
	.p2align 3
$L11:
	lw	$3,0($4)
	lw	$2,0($5)
	#nop
	maccu	$0,$3,$2
	addu	$5,$5,4
	addu	$4,$4,4
	addu	$7,$7,-1
	.set	noreorder
	.set	nomacro
	bne	$7,$6,$L11
	nop
	.set	macro
	.set	reorder

$L13:
	mflo	$4
	#nop
	#nop
	dsll	$4,$4,32
	dsrl	$4,$4,32
	mfhi	$3
	#nop
	#nop
	dsll	$3,$3,32
	or	$3,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	dumacloop
	.p2align 3
	.globl	sum8
	.ent	sum8
sum8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($4)
	lw	$6,0($5)
	lw	$2,4($4)
	lw	$3,4($5)
	#nop
	mult	$2,$2,$3
	mtlo	$2
	#nop
	#nop
	macc	$0,$7,$6
	lw	$3,8($4)
	lw	$2,8($5)
	#nop
	macc	$0,$3,$2
	lw	$3,12($4)
	lw	$2,12($5)
	.set	noreorder
	.set	nomacro
	j	$31
	macc	$2,$3,$2
	.set	macro
	.set	reorder

	.end	sum8
