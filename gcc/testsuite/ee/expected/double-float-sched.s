	.file	1 "double-float-sched.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "double-float-sched.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.d	$f0,$f12,$f13
	li	$3,1			# 0x1
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$2,7			# 0x7
	sw	$3,0($4)
	sw	$2,24($4)
	sw	$5,4($4)
	sw	$6,8($4)
	add.d	$f0,$f0,$f13
	sw	$7,12($4)
	sw	$8,16($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$9,20($4)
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
	div.d	$f0,$f12,$f13
	li	$3,1			# 0x1
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	li	$11,8			# 0x8
	li	$2,9			# 0x9
	sw	$3,0($4)
	sw	$2,32($4)
	sw	$5,4($4)
	sw	$6,8($4)
	sw	$7,12($4)
	sw	$8,16($4)
	sw	$9,20($4)
	sw	$10,24($4)
	sw	$11,28($4)
	.set	noreorder
	.set	nomacro
	j	$31
	add.d	$f0,$f0,$f13
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sqrt.d	$f0,$f12
	li	$3,1			# 0x1
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	li	$7,4			# 0x4
	li	$8,5			# 0x5
	li	$9,6			# 0x6
	li	$10,7			# 0x7
	li	$11,8			# 0x8
	li	$12,9			# 0x9
	li	$13,10			# 0xa
	li	$14,11			# 0xb
	li	$2,12			# 0xc
	sw	$3,0($4)
	sw	$2,44($4)
	sw	$5,4($4)
	sw	$6,8($4)
	sw	$7,12($4)
	sw	$8,16($4)
	sw	$9,20($4)
	sw	$10,24($4)
	sw	$11,28($4)
	sw	$12,32($4)
	sw	$13,36($4)
	sw	$14,40($4)
	.set	noreorder
	.set	nomacro
	j	$31
	add.d	$f0,$f0,$f13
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
	mul.d	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.d	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	f4
