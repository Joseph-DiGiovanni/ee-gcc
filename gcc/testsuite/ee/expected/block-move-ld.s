	.file	1 "block-move-ld.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	m1
	.file	2 "block-move-ld.c"
	.ent	m1
m1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(src) # high
	lui	$6,%hi(dst) # high
	ld	$4,%lo(src)($2)
	addiu	$3,$2,%lo(src) # low
	ld	$5,8($3)
	addiu	$2,$6,%lo(dst) # low
	sd	$4,%lo(dst)($6)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$5,8($2)
	.set	macro
	.set	reorder

	.end	m1
	.p2align 3
	.globl	m2
	.ent	m2
m2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(src) # high
	lui	$7,%hi(dst) # high
	ld	$8,%lo(src)($3)
	addiu	$2,$3,%lo(src) # low
	lbu	$9,32($2)
	addiu	$3,$7,%lo(dst) # low
	ld	$4,8($2)
	ld	$5,16($2)
	ld	$6,24($2)
	sd	$8,%lo(dst)($7)
	sb	$9,32($3)
	sd	$4,8($3)
	sd	$5,16($3)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$6,24($3)
	.set	macro
	.set	reorder

	.end	m2
	.p2align 3
	.globl	m3
	.ent	m3
m3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(dst) # high
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$0,%lo(dst)($2)
	.set	macro
	.set	reorder

	.end	m3
	.p2align 3
	.globl	m4
	.ent	m4
m4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$4,%hi(dst) # high
	move	$5,$0
	addiu	$4,$4,%lo(dst) # low
	.set	noreorder
	.set	nomacro
	j	memset
	li	$6,16			# 0x10
	.set	macro
	.set	reorder

	.end	m4
	.p2align 3
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(y) # high
	lui	$6,%hi(x) # high
	ld	$7,%lo(y)($3)
	addiu	$2,$3,%lo(y) # low
	ld	$8,24($2)
	addiu	$3,$6,%lo(x) # low
	ld	$4,8($2)
	ld	$5,16($2)
	sd	$7,%lo(x)($6)
	sd	$8,24($3)
	sd	$4,8($3)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$5,16($3)
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(ty) # high
	lui	$3,%hi(tx) # high
	addiu	$2,$2,%lo(ty) # low
	addiu	$3,$3,%lo(tx) # low
	addu	$4,$2,160
$L8:
	ld	$5,0($2)
	ld	$6,8($2)
	ld	$7,16($2)
	ld	$8,24($2)
	sd	$5,0($3)
	sd	$6,8($3)
	sd	$7,16($3)
	sd	$8,24($3)
	addu	$2,$2,32
	addu	$3,$3,32
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$4,$L8
	j	$31
	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$2,0($5)
	#nop
	sd	$2,0($4)
	ld	$3,8($5)
	#nop
	sd	$3,8($4)
	ld	$2,16($5)
	#nop
	sd	$2,16($4)
	ld	$3,24($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$3,24($4)
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$2,0($5)
	#nop
	sd	$2,0($4)
	ld	$3,8($5)
	#nop
	sd	$3,8($4)
	ld	$2,16($5)
	#nop
	sd	$2,16($4)
	ld	$3,24($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$3,24($4)
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,64,$31		# vars= 32, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	move	$5,$0
	sd	$16,32($sp)
	li	$6,32			# 0x20
	move	$16,$4
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	memset
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$3,0($sp)
	ld	$4,8($sp)
	ld	$5,16($sp)
	ld	$2,24($sp)
	sd	$3,0($16)
	sd	$2,24($16)
	sd	$4,8($16)
	sd	$5,16($16)
	ld	$31,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f5

	.comm	src,80,16

	.comm	dst,80,16

	.comm	x,32,16

	.comm	y,32,16

	.comm	tx,160,16

	.comm	ty,160,16
