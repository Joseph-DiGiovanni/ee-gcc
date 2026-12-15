	.file	1 "sibcall-order.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	s3
	.text
	.file	2 "sibcall-order.c"
	.ent	s3
s3:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 90	subsi3_internal	[length = 1]
	sd	$31,0($sp)	 # 92	movdi_internal2/7	[length = 1]
	jal	k	 # 19	call_value_internal1	[length = 1]
	move	$4,$2	 # 21	movsi_internal2/1	[length = 1]
	slt	$2,$4,4	 # 25	slt_si	[length = 1]
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L3	 # 26	branch_zero	[length = 1]
	ld	$31,0($sp)	 # 95	movdi_internal2/5	[length = 1]
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	j	g	 # 31	sibcall_internal1	[length = 1]
	addu	$sp,$sp,16	 # 98	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	.set	noreorder
	.set	nomacro
	bgezl	$4,$L5	 # 43	branch_zero	[length = 1]
	move	$4,$0	 # 60	movsi_internal2/3	[length = 1]
	.set	macro
	.set	reorder

	ld	$31,0($sp)	 # 100	movdi_internal2/5	[length = 1]
	#nop
	.set	noreorder
	.set	nomacro
	j	f	 # 48	sibcall_internal1	[length = 1]
	addu	$sp,$sp,16	 # 103	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.p2align 2
$L5:
	.set	noreorder
	.set	nomacro
	j	g	 # 62	sibcall_internal1	[length = 1]
	addu	$sp,$sp,16	 # 108	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.end	s3
	.p2align 3
	.globl	m1
	.text
	.ent	m1
m1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5	 # 16	mulsi3_mult3_r5900/1	[length = 1]
	mult1	$2,$6,$7	 # 18	mulsi3_mult3_r5900/3	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 36	return	[length = 1]
	addu	$2,$4,$2	 # 22	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.end	m1
