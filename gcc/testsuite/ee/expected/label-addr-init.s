	.file	1 "label-addr-init.i"
gcc2_compiled.:
__gnu_compiled_c:
	.data
	.align	3
	.type	 where.3,@object
where.3:
	.word	$L3
	.text
	.p2align 3
	.globl	f
	.file	2 "label-addr-init.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f
	.section	.bss
buf.7:
	.align	3
	.space	16
	.previous
	.p2align 3
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(buf.7+4) # high
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,%lo(buf.7+4)($3)
	.set	macro
	.set	reorder

	.end	g
