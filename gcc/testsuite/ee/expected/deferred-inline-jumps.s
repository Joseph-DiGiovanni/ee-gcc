	.file	1 "deferred-inline-jumps.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	x
	.file	2 "deferred-inline-jumps.c"
	.ent	x
x:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32	 # 166	subsi3_internal	[length = 1]
	subu	$4,$4,$5	 # 15	subsi3_internal	[length = 1]
	sd	$16,0($sp)	 # 170	movdi_internal2/7	[length = 1]
	li.d	$16,5.00000000000000000000e-1	 # 12	movdf_internal2a/3	[length = 2]
	.set	noreorder
	.set	nomacro
	bgtz	$4,$L3	 # 17	branch_zero	[length = 1]
	sd	$31,16($sp)	 # 168	movdi_internal2/7	[length = 1]
	.set	macro
	.set	reorder

	li.d	$2,-1.00000000000000000000e0	 # 20	movdf_internal2a/3	[length = 2]
	.set	noreorder
	.set	nomacro
	b	$L15	 # 22	jump	[length = 1]
	ld	$31,16($sp)	 # 174	movdi_internal2/5	[length = 1]
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	#nop
	.set	noreorder
	.set	nomacro
	jal	t	 # 36	call_value_internal1	[length = 1]
	move	$4,$16	 # 34	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	move	$16,$2	 # 38	movdf_internal2a/1	[length = 1]
	move	$5,$0	 # 97	movdf_internal2a/1	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	dpcmp	 # 99	call_value_internal1	[length = 1]
	move	$4,$16	 # 95	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	blez	$2,$L6	 # 103	branch_zero_di	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	dptoli	 # 107	call_value_internal1	[length = 1]
	move	$4,$16	 # 105	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	litodp	 # 113	call_value_internal1	[length = 1]
	move	$4,$2	 # 111	movsi_internal2/1	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L16	 # 116	jump	[length = 1]
	move	$5,$2	 # 137	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	.p2align 2
$L6:
	.set	noreorder
	.set	nomacro
	jal	dptoli	 # 122	call_value_internal1	[length = 1]
	move	$4,$16	 # 120	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	litodp	 # 130	call_value_internal1	[length = 1]
	addu	$4,$2,-1	 # 128	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	move	$5,$2	 # 137	movdf_internal2a/1	[length = 1]
$L16:
	.set	noreorder
	.set	nomacro
	jal	y	 # 139	call_value_internal1	[length = 1]
	li	$4,1			# 0x1	 # 135	movsi_internal2/3	[length = 1]
	.set	macro
	.set	reorder

	ld	$31,16($sp)	 # 174	movdi_internal2/5	[length = 1]
$L15:
	ld	$16,0($sp)	 # 176	movdi_internal2/5	[length = 1]
	#nop
	.set	noreorder
	.set	nomacro
	j	$31	 # 180	return_internal	[length = 1]
	addu	$sp,$sp,32	 # 179	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.end	x
	.p2align 3
	.globl	main
	.ent	main
main:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32	 # 98	subsi3_internal	[length = 1]
	sd	$16,0($sp)	 # 102	movdi_internal2/7	[length = 1]
	sd	$31,16($sp)	 # 100	movdi_internal2/7	[length = 1]
	jal	__main	 # 6	call_internal1	[length = 1]
	li.d	$4,5.00000000000000000000e-1	 # 23	movdf_internal2a/3	[length = 2]
	jal	t	 # 24	call_value_internal1	[length = 1]
	move	$16,$2	 # 25	movdf_internal2a/1	[length = 1]
	move	$5,$0	 # 28	movdf_internal2a/1	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	dpcmp	 # 29	call_value_internal1	[length = 1]
	move	$4,$16	 # 27	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	blez	$2,$L11	 # 31	branch_zero_di	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	dptoli	 # 33	call_value_internal1	[length = 1]
	move	$4,$16	 # 32	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	litodp	 # 36	call_value_internal1	[length = 1]
	move	$4,$2	 # 35	movsi_internal2/1	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L17	 # 38	jump	[length = 1]
	move	$5,$2	 # 50	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	.p2align 2
$L11:
	.set	noreorder
	.set	nomacro
	jal	dptoli	 # 42	call_value_internal1	[length = 1]
	move	$4,$16	 # 41	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	litodp	 # 46	call_value_internal1	[length = 1]
	addu	$4,$2,-1	 # 45	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	move	$5,$2	 # 50	movdf_internal2a/1	[length = 1]
$L17:
	.set	noreorder
	.set	nomacro
	jal	y	 # 51	call_value_internal1	[length = 1]
	li	$4,1			# 0x1	 # 49	movsi_internal2/3	[length = 1]
	.set	macro
	.set	reorder

	move	$4,$2	 # 62	movdf_internal2a/1	[length = 1]
	.set	noreorder
	.set	nomacro
	jal	dpcmp	 # 66	call_value_internal1	[length = 1]
	move	$5,$0	 # 64	movdf_internal2a/1	[length = 1]
	.set	macro
	.set	reorder

	slt	$2,$2,1	 # 89	sle_di_const	[length = 1]
	ld	$31,16($sp)	 # 106	movdi_internal2/5	[length = 1]
	ld	$16,0($sp)	 # 108	movdi_internal2/5	[length = 1]
	xori	$2,$2,0x1	 # 75	xorsi3+1/2	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 112	return_internal	[length = 1]
	addu	$sp,$sp,32	 # 111	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

	.end	main
