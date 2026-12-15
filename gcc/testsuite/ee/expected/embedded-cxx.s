	.file	1 "embedded-cxx.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	_$_1A
	.file	2 "embedded-cxx.cc"
	.ent	_$_1A
_$_1A:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(__vt_1A) # high
	andi	$5,$5,0x1
	addiu	$2,$2,%lo(__vt_1A) # low
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L6
	sw	$2,4($4)
	.set	macro
	.set	reorder

	j	__builtin_delete
	.p2align 2
$L6:
	j	$31
	.end	_$_1A
	.p2align 3
	.globl	f__1Ai
	.ent	f__1Ai
f__1Ai:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f__1Ai
	.p2align 3
	.globl	f__1Ci
	.ent	f__1Ci
f__1Ci:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,8($4)
	dsll	$5,$5,33
	dsra	$5,$5,32
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f__1Ci
	.p2align 3
	.globl	g__FP1C
	.ent	g__FP1C
g__FP1C:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	lw	$3,4($4)
	#nop
	lw	$2,12($3)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	lui	$3,%hi(_1N$n) # high
	ld	$31,0($sp)
	lw	$4,%lo(_1N$n)($3)
	#nop
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	g__FP1C
	.weak	__vt_1C
	.rdata
	.align	3
	.type	 __vt_1C,@object
	.size	 __vt_1C,16
__vt_1C:
	.word	0
	.word	0
	.word	_$_1C
	.word	f__1Ci
	.weak	__vt_1A
	.align	3
	.type	 __vt_1A,@object
	.size	 __vt_1A,16
__vt_1A:
	.word	0
	.word	0
	.word	_$_1A
	.word	f__1Ai
	.text
	.p2align 3
	.weak	_$_1C
	.ent	_$_1C
_$_1C:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(__vt_1C) # high
	move	$3,$4
	addiu	$2,$2,%lo(__vt_1C) # low
	.set	noreorder
	.set	nomacro
	j	_$_1A
	sw	$2,4($3)
	.set	macro
	.set	reorder

	.end	_$_1C
	.globl	_1N$n
	.data
	.align	2
	.type	 _1N$n,@object
	.size	 _1N$n,4
_1N$n:
	.space	4
