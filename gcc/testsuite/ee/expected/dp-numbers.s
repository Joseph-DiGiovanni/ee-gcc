	.file	1 "dp-numbers.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	foo
	.text
	.file	2 "dp-numbers.c"
	.ent	foo
foo:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lhu	$2,0($4)	 # 16	zero_extendhisi2+1/2	[length = 1]
	#nop
	xori	$2,$2,0x86	 # 18	xorsi3+1/2	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 38	return	[length = 1]
	sltu	$2,$2,1	 # 22	seq_si_zero	[length = 1]
	.set	macro
	.set	reorder

	.end	foo
	.p2align 3
	.globl	g
	.text
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31	 # 44	return	[length = 1]
	move	$2,$4	 # 27	movsi_internal2/1	[length = 1]
	.set	macro
	.set	reorder

	.end	g
	.p2align 3
	.globl	h
	.text
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31	 # 47	return	[length = 1]
	move	$2,$4	 # 27	movsi_internal2/1	[length = 1]
	.set	macro
	.set	reorder

	.end	h
	.p2align 3
	.globl	udiv10
	.text
	.ent	udiv10
udiv10:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 31	subsi3_internal	[length = 1]
	sd	$31,0($sp)	 # 33	movdi_internal2/7	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	__udivdi3	 # 14	call_value_internal1	[length = 1]
	dli	$5,0xa		# 10	 # 12	movdi_internal2/3	[length = 1]
	.set	macro
	.set	reorder

	ld	$31,0($sp)	 # 37	movdi_internal2/5	[length = 1]
	#nop
	.set	noreorder
	.set	nomacro
	j	$31	 # 41	return_internal	[length = 1]
	addu	$sp,$sp,16	 # 40	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.end	udiv10
