	.file	1 "section-data.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	a
	.section .mysec,"aw",@progbits
	.align	2
	.type	 a,@object
	.size	 a,4
a:
	.word	1
	.globl	b
	.section .sdata,"aw",@progbits
	.align	2
	.type	 b,@object
	.size	 b,4
b:
	.word	1
	.globl	f
	.data
	.align	2
	.type	 f,@object
	.size	 f,4
f:
	.word	1
	.text
	.p2align 3
	.globl	fa
	.file	2 "section-data.c"
	.ent	fa
fa:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,%lo(a)($3)
	.set	macro
	.set	reorder

	.end	fa
	.p2align 3
	.globl	fb
	.ent	fb
fb:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,b
	.set	macro
	.set	reorder

	.end	fb
	.p2align 3
	.globl	ff
	.ent	ff
ff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(f) # high
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,%lo(f)($3)
	.set	macro
	.set	reorder

	.end	ff
