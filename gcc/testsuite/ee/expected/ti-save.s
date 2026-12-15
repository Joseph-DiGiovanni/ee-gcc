	.file	1 "ti-save.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.text
	.file	2 "ti-save.c"
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	por $16,$0,$4
	.set	macro
	.set	reorder

	por $2,$0,$16
	ld	$31,16($sp)
	lq $16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f
	.p2align 3
	.globl	h
	.text
	.ent	h
h:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$16,$4
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,16($sp)
	lq $16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	h
	.p2align 3
	.globl	s
	.text
	.ent	s
s:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L7
	por $2,$0,$6
	.set	macro
	.set	reorder

	por $2,$0,$5
$L7:
	j	$31
	.end	s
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
	j	$31
	lq $2,0($4)
	.set	macro
	.set	reorder

	.end	ld
