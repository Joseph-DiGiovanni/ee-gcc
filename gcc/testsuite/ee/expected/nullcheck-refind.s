	.file	1 "nullcheck-refind.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "nullcheck-refind.c"
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$3,%hi($L3) # high	 # 9	high	[length = 1]
	lui	$2,%hi($L4) # high	 # 11	high	[length = 1]
	subu	$sp,$sp,16	 # 73	subsi3_internal	[length = 1]
	addiu	$3,$3,%lo($L3) # low	 # 10	low	[length = 1]
	addiu	$2,$2,%lo($L4) # low	 # 12	low	[length = 1]
	subu	$3,$3,$2	 # 14	subsi3_internal	[length = 1]
	.set	noreorder
	.set	nomacro
	bgez	$3,$L4	 # 16	branch_zero	[length = 1]
	sd	$31,0($sp)	 # 75	movdi_internal2/7	[length = 1]
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	f	 # 38	call_value_internal1	[length = 1]
	addu	$4,$4,-1	 # 36	addsi3_internal	[length = 1]
	.set	macro
	.set	reorder

$L4:
	.set	noreorder
	nop
	.set	reorder	 # 77	nop	[length = 1]
	.set	noreorder
	nop
	.set	reorder	 # 78	nop	[length = 1]
	.set	noreorder
	nop
	.set	reorder	 # 79	nop	[length = 1]
	.set	noreorder
	nop
	.set	reorder	 # 80	nop	[length = 1]
	.set	noreorder
	nop
	.set	reorder	 # 81	nop	[length = 1]
	b	$L4	 # 46	jump	[length = 1]
	.p2align 2
$L3:
	.end	f
