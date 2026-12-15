	.file	1 "frame-plus-const.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "frame-plus-const.c"
	.ent	f1
f1:
	.frame	$sp,144,$31		# vars= 112, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	mult	$3,$4,$5
	subu	$sp,$sp,144
	addu	$8,$sp,20
	li	$2,9			# 0x9
	sd	$31,128($sp)
	li	$4,1			# 0x1
	sw	$2,0($sp)
	li	$5,2			# 0x2
	addu	$3,$3,$8
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	sw	$3,8($sp)
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
	.set	macro
	.set	reorder

	ld	$31,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,144,$31		# vars= 112, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	addu	$5,$4,$5
	addu	$2,$sp,20
	li	$3,9			# 0x9
	addu	$5,$5,$2
	sd	$31,128($sp)
	sw	$5,8($sp)
	li	$4,1			# 0x1
	sw	$3,0($sp)
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
	.set	macro
	.set	reorder

	ld	$31,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,144,$31		# vars= 112, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	li	$3,9			# 0x9
	addu	$2,$sp,12
	sd	$31,128($sp)
	addu	$4,$4,$2
	sw	$3,0($sp)
	sw	$4,8($sp)
	li	$5,2			# 0x2
	li	$4,1			# 0x1
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
	.set	macro
	.set	reorder

	ld	$31,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,144,$31		# vars= 112, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sll	$2,$4,2
	li	$4,9			# 0x9
	addu	$3,$sp,20
	addu	$2,$2,$3
	sw	$4,0($sp)
	sd	$31,128($sp)
	li	$4,1			# 0x1
	sw	$2,8($sp)
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
	.set	macro
	.set	reorder

	ld	$31,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,70032,$31		# vars= 70000, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	li	$12,65536			# 0x10000
	li	$3,40000			# 0x9c40
	ori	$12,$12,0x1190
	addu	$4,$4,$3
	subu	$sp,$sp,$12
	li	$5,9			# 0x9
	addu	$13,$12,$sp
	addu	$2,$sp,16
	sd	$31,-16($13)
	addu	$2,$2,$4
	sw	$5,0($sp)
	li	$4,1			# 0x1
	sw	$2,8($sp)
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
	.set	macro
	.set	reorder

	li	$12,65536			# 0x10000
	ori	$12,$12,0x1190
	addu	$13,$12,$sp
	ld	$31,-16($13)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,$12
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	addu	$4,$5,$4
	subu	$sp,$sp,32
	addu	$4,$4,20
	li	$2,9			# 0x9
	sw	$4,8($sp)
	li	$5,2			# 0x2
	sd	$31,16($sp)
	li	$4,1			# 0x1
	sw	$2,0($sp)
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,8			# 0x8
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f6
