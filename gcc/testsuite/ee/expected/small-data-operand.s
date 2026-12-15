	.file	1 "small-data-operand.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.text
	.file	2 "small-data-operand.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,s+4	 # 12	movsi_internal2/6	[length = 2]
	j	$31	 # 26	return	[length = 1]
	.end	f1
	.p2align 3
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,arr+4	 # 12	movsi_internal2/6	[length = 2]
	j	$31	 # 26	return	[length = 1]
	.end	f2
	.p2align 3
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31	 # 28	return	[length = 1]
	lh	$2,sh	 # 14	extendhisi2_internal/1	[length = 1]
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31	 # 24	return	[length = 1]
	lw	$2,st	 # 10	movsi_internal2/5	[length = 1]
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(big+4) # high	 # 8	high	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 26	return	[length = 1]
	lw	$2,%lo(big+4)($3)	 # 12	movsi_internal2/5	[length = 1]
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.text
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31	 # 24	return	[length = 1]
	l.s	$f0,fl	 # 10	movsf_internal1/3	[length = 1]
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.text
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0	 # 17	floatsisf2/1	[length = 3]
	cvt.s.w	$f0,$f0
	sw	$4,s+4	 # 12	movsi_internal2/8	[length = 2]
	sw	$4,st	 # 14	movsi_internal2/7	[length = 1]
	sh	$4,sh	 # 16	movhi_internal2/5	[length = 1]
	.set	noreorder
	.set	nomacro
	j	$31	 # 30	return	[length = 1]
	s.s	$f0,fl	 # 19	movsf_internal1/5	[length = 1]
	.set	macro
	.set	reorder

	.end	f8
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
	j	p	 # 10	sibcall_internal1	[length = 1]
	lw	$4,cp	 # 8	movsi_internal2/5	[length = 1]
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
	sw	$4,count	 # 10	movsi_internal2/7	[length = 1]
	.set	noreorder
	.set	nomacro
	j	p	 # 14	sibcall_internal1	[length = 1]
	move	$4,$0	 # 12	movsi_internal2/3	[length = 1]
	.set	macro
	.set	reorder

	.end	h
	.p2align 3
	.globl	k
	.text
	.ent	k
k:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4	 # 4	movsi_internal2/1	[length = 1]
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L13	 # 10	branch_zero	[length = 1]
	sw	$2,count	 # 12	movsi_internal2/7	[length = 1]
	.set	macro
	.set	reorder

$L13:
	j	$31	 # 31	return	[length = 1]
	.end	k
	.p2align 3
	.globl	q
	.text
	.ent	q
q:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31	 # 19	return	[length = 1]
	sd	$0,z	 # 8	movdi_internal2/7	[length = 1]
	.set	macro
	.set	reorder

	.end	q
	.section	.sbss
st:
	.align	2
	.space	4
	.previous

	.comm	big,40,8

	.comm	fl,4,4

	.comm	z,8,8

	.extern	count, 4
	.extern	cp, 4
	.extern	sh, 2
	.extern	arr, 8
	.extern	s, 8
