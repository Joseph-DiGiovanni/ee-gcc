	.file	1 "ti-const.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	c1
	.text
	.file	2 "ti-const.c"
	.ent	c1
c1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por	$2,$0,$0	 # 8	movti_internal/16	[length = 8]
	dli	$2,74565 			# general li macro
	j	$31	 # 22	return	[length = 1]
	.end	c1
	.p2align 3
	.globl	c2
	.text
	.ent	c2
c2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por	$2,$0,$0	 # 8	movti_internal/16	[length = 8]
	dli	$2,-74565 			# general li macro
	j	$31	 # 22	return	[length = 1]
	.end	c2
	.p2align 3
	.globl	c3
	.text
	.ent	c3
c3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por	$2,$0,$0	 # 8	movti_internal/16	[length = 8]
	dli	$2,2147483648 			# general li macro
	j	$31	 # 22	return	[length = 1]
	.end	c3
	.p2align 3
	.globl	c4
	.text
	.ent	c4
c4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$2,-5	 # 8	movti_internal/17	[length = 15]
	pcpyld	$2,$2,$0
	dli	$2,-5
	j	$31	 # 22	return	[length = 1]
	.end	c4
	.p2align 3
	.globl	c5
	.text
	.ent	c5
c5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$2,0x0	 # 8	movti_internal/17	[length = 15]
	pcpyld	$2,$2,$0
	dli	$2,0x8000000000000000
	j	$31	 # 22	return	[length = 1]
	.end	c5
	.p2align 3
	.globl	c6
	.text
	.ent	c6
c6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$2,0x0	 # 8	movti_internal/17	[length = 15]
	pcpyld	$2,$2,$0
	dli	$2,0xffffffffffffffff
	j	$31	 # 22	return	[length = 1]
	.end	c6
	.p2align 3
	.globl	z
	.text
	.ent	z
z:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$0	 # 20	movti_internal/13	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 24	return	[length = 1]
	sq $2,0($4)	 # 10	movti_internal/8	[length = 1]
	.set	macro
	.set	reorder

	.end	z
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
	j	$31	 # 26	return	[length = 1]
	lq $2,0($4)	 # 12	movti_internal/6	[length = 1]
	.set	macro
	.set	reorder

	.end	ld
