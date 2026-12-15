	.file	1 "rtl-dumps.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	msac
	.file	2 "rtl-dumps.c"
	.ent	msac
msac:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtlo	$0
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
	addu	$7,$7,-1
	lw	$2,0($5)
	addu	$4,$4,4
	addu	$5,$5,4
	msac	$0,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$7,$6,$L5
	nop
	.set	macro
	.set	reorder

$L7:
	mflo	$2
	#nop
	j	$31
	.end	msac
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
	.globl	shift
	.ent	shift
shift:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	dsra	$2,$4,$5
	.set	macro
	.set	reorder

	.end	shift
