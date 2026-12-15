	.file	1 "edge-pre.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	u
	.file	2 "edge-pre.c"
	.ent	u
u:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L4
	move	$4,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(g) # high
	.set	noreorder
	.set	nomacro
	b	$L3
	lw	$4,%lo(g)($2)
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	lui	$2,%hi(g) # high
$L3:
	lw	$2,%lo(g)($2)
	lui	$3,%hi(fl) # high
	li.s	$f0,1.00000000000000000000e0
	addu	$2,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,%lo(fl)($3)
	.set	macro
	.set	reorder

	.end	u
	.p2align 3
	.globl	v
	.ent	v
v:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L7
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,0($5)
	.set	noreorder
	.set	nomacro
	b	$L6
	move	$5,$2
	.set	macro
	.set	reorder

	.p2align 2
$L7:
	lw	$5,0($5)
$L6:
	li.s	$f0,2.00000000000000000000e0
	addu	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,0($6)
	.set	macro
	.set	reorder

	.end	v
	.p2align 3
	.globl	s
	.ent	s
s:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$6,$4
	.set	noreorder
	.set	nomacro
	blez	$6,$L15
	move	$5,$0
	.set	macro
	.set	reorder

	lui	$7,%hi(p) # high
	.p2align 3
$L12:
	lw	$2,%lo(p)($7)
	#nop
	lw	$3,0($2)
	#nop
	addu	$3,$3,$5
	addu	$5,$5,1
	sw	$3,0($2)
	slt	$4,$5,$6
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L12
	nop
	.set	macro
	.set	reorder

$L15:
	j	$31
	.end	s
	.p2align 3
	.globl	t
	.ent	t
t:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$8,$4
	move	$9,$5
	.set	noreorder
	.set	nomacro
	blez	$8,$L23
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$7,%hi(g) # high
	.p2align 3
$L20:
	sll	$2,$6,2
	lw	$3,%lo(g)($7)
	addu	$2,$2,$9
	addu	$6,$6,1
	lw	$4,0($2)
	slt	$5,$6,$8
	addu	$3,$3,$4
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L20
	sw	$3,%lo(g)($7)
	.set	macro
	.set	reorder

$L23:
	j	$31
	.end	t
	.p2align 3
	.globl	bar
	.ent	bar
bar:
	.frame	$sp,64,$31		# vars= 16, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$17,32($sp)
	move	$17,$4
	sd	$16,16($sp)
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	use
	move	$4,$sp
	.set	macro
	.set	reorder

	move	$16,$0
	.set	noreorder
	.set	nomacro
	blez	$17,$L30
	move	$4,$0
	.set	macro
	.set	reorder

	lw	$3,4($sp)
	.p2align 3
$L28:
	addu	$16,$16,$3
	addu	$4,$4,1
	sw	$16,8($sp)
	slt	$2,$4,$17
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L28
$L30:
	lw	$2,8($sp)
	ld	$31,48($sp)
	addu	$2,$16,$2
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	bar

	.comm	g,4,4

	.comm	p,4,4

	.comm	fl,4,4
