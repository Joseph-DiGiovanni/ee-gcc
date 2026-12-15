	.file	1 "div-trap-zero.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "div-trap-zero.c"
	.ent	f1
f1:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 25	subsi3_internal	[length = 1]
	sd	$fp,0($sp)	 # 27	movdi_internal2/7	[length = 1]
	move	$fp,$sp	 # 29	movsi_internal2/1	[length = 1]
	lw	$2,a	 # 8	movsi_internal2/6	[length = 2]
	lw	$3,b	 # 10	movsi_internal2/6	[length = 2]
	div	$0,$2,$3	 # 11	modsi3_internal	[length = 1]
	mfhi	$2	 # 23	movsi_internal2/12	[length = 1]
	move	$4,$0	 # 13	movsi_internal2/3	[length = 1]
	.set	noreorder
	beql	$3,$4,1f	 # 14	div_trap	[length = 2]
	break	7
1:
	.set	reorder
	sw	$2,c	 # 16	movsi_internal2/8	[length = 2]
$L2:
	move	$sp,$fp	 # 34	movsi_internal2/1	[length = 1]
	ld	$fp,0($sp)	 # 36	movdi_internal2/5	[length = 1]
	addu	$sp,$sp,16	 # 39	addsi3_internal	[length = 1]
	j	$31	 # 40	return_internal	[length = 1]
	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 25	subsi3_internal	[length = 1]
	sd	$fp,0($sp)	 # 27	movdi_internal2/7	[length = 1]
	move	$fp,$sp	 # 29	movsi_internal2/1	[length = 1]
	lw	$2,a	 # 8	movsi_internal2/6	[length = 2]
	lw	$3,b	 # 10	movsi_internal2/6	[length = 2]
	div	$0,$2,$3	 # 11	divsi3_internal	[length = 1]
	mflo	$2	 # 23	movsi_internal2/12	[length = 1]
	move	$4,$0	 # 13	movsi_internal2/3	[length = 1]
	.set	noreorder
	beql	$3,$4,1f	 # 14	div_trap	[length = 2]
	break	7
1:
	.set	reorder
	sw	$2,c	 # 16	movsi_internal2/8	[length = 2]
$L3:
	move	$sp,$fp	 # 34	movsi_internal2/1	[length = 1]
	ld	$fp,0($sp)	 # 36	movdi_internal2/5	[length = 1]
	addu	$sp,$sp,16	 # 39	addsi3_internal	[length = 1]
	j	$31	 # 40	return_internal	[length = 1]
	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 25	subsi3_internal	[length = 1]
	sd	$fp,0($sp)	 # 27	movdi_internal2/7	[length = 1]
	move	$fp,$sp	 # 29	movsi_internal2/1	[length = 1]
	lw	$2,ux	 # 8	movsi_internal2/6	[length = 2]
	lw	$3,uy	 # 10	movsi_internal2/6	[length = 2]
	divu	$0,$2,$3	 # 11	umodsi3_internal	[length = 1]
	mfhi	$2	 # 23	movsi_internal2/12	[length = 1]
	move	$4,$0	 # 13	movsi_internal2/3	[length = 1]
	.set	noreorder
	beql	$3,$4,1f	 # 14	div_trap	[length = 2]
	break	7
1:
	.set	reorder
	sw	$2,uz	 # 16	movsi_internal2/8	[length = 2]
$L4:
	move	$sp,$fp	 # 34	movsi_internal2/1	[length = 1]
	ld	$fp,0($sp)	 # 36	movdi_internal2/5	[length = 1]
	addu	$sp,$sp,16	 # 39	addsi3_internal	[length = 1]
	j	$31	 # 40	return_internal	[length = 1]
	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 25	subsi3_internal	[length = 1]
	sd	$fp,0($sp)	 # 27	movdi_internal2/7	[length = 1]
	move	$fp,$sp	 # 29	movsi_internal2/1	[length = 1]
	lw	$2,ux	 # 8	movsi_internal2/6	[length = 2]
	lw	$3,uy	 # 10	movsi_internal2/6	[length = 2]
	divu	$0,$2,$3	 # 11	udivsi3_internal	[length = 1]
	mflo	$2	 # 23	movsi_internal2/12	[length = 1]
	move	$4,$0	 # 13	movsi_internal2/3	[length = 1]
	.set	noreorder
	beql	$3,$4,1f	 # 14	div_trap	[length = 2]
	break	7
1:
	.set	reorder
	sw	$2,uz	 # 16	movsi_internal2/8	[length = 2]
$L5:
	move	$sp,$fp	 # 34	movsi_internal2/1	[length = 1]
	ld	$fp,0($sp)	 # 36	movdi_internal2/5	[length = 1]
	addu	$sp,$sp,16	 # 39	addsi3_internal	[length = 1]
	j	$31	 # 40	return_internal	[length = 1]
	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16	 # 38	subsi3_internal	[length = 1]
	sd	$fp,0($sp)	 # 40	movdi_internal2/7	[length = 1]
	move	$fp,$sp	 # 42	movsi_internal2/1	[length = 1]
	lw	$2,a	 # 8	movsi_internal2/6	[length = 2]
	lw	$3,b	 # 10	movsi_internal2/6	[length = 2]
	div	$0,$2,$3	 # 11	divsi3_internal	[length = 1]
	mflo	$2	 # 33	movsi_internal2/12	[length = 1]
	move	$4,$0	 # 13	movsi_internal2/3	[length = 1]
	.set	noreorder
	beql	$3,$4,1f	 # 14	div_trap	[length = 2]
	break	7
1:
	.set	reorder
	sw	$2,c	 # 16	movsi_internal2/8	[length = 2]
	lw	$2,a	 # 18	movsi_internal2/6	[length = 2]
	lw	$3,b	 # 20	movsi_internal2/6	[length = 2]
	div	$0,$2,$3	 # 21	modsi3_internal	[length = 1]
	mfhi	$2	 # 36	movsi_internal2/12	[length = 1]
	move	$4,$0	 # 23	movsi_internal2/3	[length = 1]
	.set	noreorder
	beql	$3,$4,1f	 # 24	div_trap	[length = 2]
	break	7
1:
	.set	reorder
	sw	$2,d	 # 26	movsi_internal2/8	[length = 2]
$L6:
	move	$sp,$fp	 # 47	movsi_internal2/1	[length = 1]
	ld	$fp,0($sp)	 # 49	movdi_internal2/5	[length = 1]
	addu	$sp,$sp,16	 # 52	addsi3_internal	[length = 1]
	j	$31	 # 53	return_internal	[length = 1]
	.end	f5

	.comm	a,4,4

	.comm	b,4,4

	.comm	c,4,4

	.comm	d,4,4

	.comm	ux,4,4

	.comm	uy,4,4

	.comm	uz,4,4
