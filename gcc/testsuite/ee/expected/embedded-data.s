	.file	1 "embedded-data.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	ci
	.rdata
	.align	2
	.type	 ci,@object
	.size	 ci,4
ci:
	.word	3
	.text
	.p2align 3
	.globl	st
	.text
	.file	2 "embedded-data.c"
	.ent	st
st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sw	$4,c
	sw	$4,a
	sw	$4,b
	j	$31
	.end	st
	.p2align 3
	.globl	ld
	.text
	.ent	ld
ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L6
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,a
$L6:
	j	$31
	.end	ld
	.p2align 3
	.globl	stf
	.text
	.ent	stf
stf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	beq	$4,$0,$L9
	li.s	$f0,1.00000000000000000000e0
	#nop
	s.s	$f0,fl
$L9:
	j	$31
	.end	stf
	.p2align 3
	.globl	rd
	.text
	.ent	rd
rd:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,3
	.set	macro
	.set	reorder

	.end	rd

	.comm	a,4,4
	.section	.sbss
b:
	.align	2
	.space	4
	.previous

	.comm	fl,4,4

	.extern	c, 4
