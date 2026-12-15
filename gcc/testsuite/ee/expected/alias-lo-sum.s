	.file	1 "alias-lo-sum.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	gN
	.data
	.align	2
	.type	 gN,@object
	.size	 gN,4
gN:
	.word	-1
	.globl	gS
	.align	2
	.type	 gS,@object
	.size	 gS,4
gS:
	.word	-1
	.globl	gC
	.align	2
	.type	 gC,@object
	.size	 gC,4
gC:
	.word	-1
	.text
	.p2align 3
	.globl	f4
	.file	2 "alias-lo-sum.c"
	.ent	f4
f4:
	.frame	$sp,80,$31		# vars= 32, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	li	$3,-1			# 0xffffffffffffffff
	sd	$17,48($sp)
	lui	$17,%hi(gN) # high
	sd	$31,64($sp)
	#.set	volatile
	lw	$2,%lo(gN)($17)
	#.set	novolatile
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$3,$L5
	sd	$16,32($sp)
	.set	macro
	.set	reorder

	lui	$16,%hi(gS) # high
	#.set	volatile
	lw	$2,%lo(gS)($16)
	#.set	novolatile
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$3,$L7
	ld	$31,64($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L6
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 2
$L5:
	lui	$16,%hi(gS) # high
	li	$2,1			# 0x1
$L6:
	sw	$0,20($sp)
	sw	$2,4($sp)
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	NS
	sw	$2,8($sp)
	.set	macro
	.set	reorder

	move	$4,$sp
	#.set	volatile
	sw	$2,%lo(gN)($17)
	#.set	novolatile
	jal	NS
	#.set	volatile
	sw	$2,%lo(gS)($16)
	#.set	novolatile
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	NS
	sw	$0,8($sp)
	.set	macro
	.set	reorder

	lui	$3,%hi(gC) # high
	#.set	volatile
	sw	$2,%lo(gC)($3)
	#.set	novolatile
	ld	$31,64($sp)
$L7:
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f4
