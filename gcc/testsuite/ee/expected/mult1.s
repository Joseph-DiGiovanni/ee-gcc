	.file	1 "mult1.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	b3
	.file	2 "mult1.c"
	.ent	b3
b3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5
	mult1	$2,$6,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	b3
	.p2align 3
	.globl	g2
	.ent	g2
g2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtlo1	$0
	#nop
	mtlo	$0
	#nop
	.set	noreorder
	.set	nomacro
	blez	$5,$L9
	move	$6,$4
	.set	macro
	.set	reorder

	.p2align 3
$L7:
	lw	$2,0($6)
	addu	$5,$5,-1
	lw	$3,4($6)
	lw	$4,8($6)
	addu	$6,$6,4
	madd	$2,$3
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L7
	madd1	$2,$4
	.set	macro
	.set	reorder

$L9:
	mflo	$3
	#nop
	mflo1	$4
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$4
	.set	macro
	.set	reorder

	.end	g2
	.p2align 3
	.globl	h1
	.ent	h1
h1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mult1	$6,$7
	mflo	$2
	#nop
	#nop
	mfhi	$4
	#nop
	dsll	$2,$2,32
	dsll	$4,$4,32
	dsrl	$2,$2,32
	or	$4,$4,$2
	mflo1	$3
	#nop
	#nop
	dsll	$3,$3,32
	mfhi1	$2
	#nop
	dsrl	$3,$3,32
	dsll	$2,$2,32
	or	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	h1
	.p2align 3
	.globl	h2
	.ent	h2
h2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	div1	$0,$6,$7
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	mflo1	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	h2
	.p2align 3
	.globl	h3
	.ent	h3
h3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	div1	$0,$6,$7
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	mfhi	$3
	#nop
	mfhi1	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	h3
