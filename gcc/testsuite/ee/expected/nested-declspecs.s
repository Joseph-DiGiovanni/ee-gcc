	.file	1 "nested-declspecs.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.file	2 "nested-declspecs.c"
	.ent	where.3
where.3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 25	subsi3_internal	[length = 1]
	sw	$2,0($sp)	 # 4	movsi_internal2/7	[length = 1]
	lui	$2,%hi($L3) # high	 # 11	high	[length = 1]
	addiu	$2,$2,%lo($L3) # low	 # 12	low	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 31	return_internal	[length = 1]
	addu	$sp,$sp,16	 # 30	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.end	where.3
	.p2align 3
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32	 # 73	subsi3_internal	[length = 1]
	sd	$31,16($sp)	 # 75	movdi_internal2/7	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	where.3	 # 24	call_value_internal1	[length = 1]
	move	$2,$sp	 # 22	movsi_internal2/1	[length = 1]
	.set	macro
	.set	reorder

$L3:
	.set	noreorder
	.set	nomacro
	jal	exit	 # 55	call_internal1	[length = 1]
	move	$4,$0	 # 53	movsi_internal2/3	[length = 1]
	.set	macro
	.set	reorder

	.end	f
