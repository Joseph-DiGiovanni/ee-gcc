	.file	1 "unaligned-pointers.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "unaligned-pointers.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$3,4($4)
	ulw	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$3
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
	lbu	$2,1($4)
	lbu	$3,0($4)
	dsll	$2,$2,8
	or	$2,$2,$3
	dsll	$2,$2,48
	dsra	$2,$2,48
	andi	$2,$2,0xffff
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,16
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
	.set	noreorder
	.set	nomacro
	j	$31
	lhu	$2,0($4)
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
	uld	$2,0($4)
	j	$31
	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,0($4)
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	#nop
	dsll	$2,$2,32
	.set	noreorder
	.set	nomacro
	j	$31
	dsrl	$2,$2,32
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	#nop
	mtc1	$2,$f0
	j	$31
	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$2,0($4)
	j	$31
	.end	f8
	.p2align 3
	.globl	fd
	.ent	fd
fd:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	fptodp
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	fd
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lb	$2,0($4)
	.set	macro
	.set	reorder

	.end	f9
	.p2align 3
	.globl	s1
	.ent	s1
s1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	usw	$5,0($4)
	j	$31
	.end	s1
	.p2align 3
	.globl	s2
	.ent	s2
s2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,16
	sra	$5,$5,16
	dsrl	$2,$5,8
	sb	$5,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$2,1($4)
	.set	macro
	.set	reorder

	.end	s2
	.p2align 3
	.globl	s3
	.ent	s3
s3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$5,$5,0xffff
	dsrl	$2,$5,8
	sb	$5,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$2,1($4)
	.set	macro
	.set	reorder

	.end	s3
	.p2align 3
	.globl	s4
	.ent	s4
s4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	usd	$5,0($4)
	j	$31
	.end	s4
	.p2align 3
	.globl	s5
	.ent	s5
s5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$2,$f12
	#nop
	usw	$2,0($4)
	j	$31
	.end	s5
	.p2align 3
	.globl	m1
	.ent	m1
m1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,9($4)
	lbu	$3,8($4)
	dsll	$2,$2,8
	ulw	$5,4($4)
	or	$2,$2,$3
	dsll	$2,$2,48
	dsra	$2,$2,48
	andi	$2,$2,0xffff
	sll	$2,$2,16
	sra	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	m1
	.p2align 3
	.globl	m2
	.ent	m2
m2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	usw	$5,4($4)
	j	$31
	.end	m2
	.p2align 3
	.globl	m3
	.ent	m3
m3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(gs+4) # high
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,%lo(gs+4)($3)
	.set	macro
	.set	reorder

	.end	m3
	.section	.bss
a.57:
	.align	3
	.space	40
	.previous
	.p2align 3
	.globl	m4
	.ent	m4
m4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(a.57) # high
	sll	$4,$4,2
	addiu	$2,$2,%lo(a.57) # low
	addu	$4,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,0($4)
	.set	macro
	.set	reorder

	.end	m4
	.p2align 3
	.globl	m5
	.ent	m5
m5:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	m5
	.p2align 3
	.globl	b1
	.ent	b1
b1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	#nop
	srl	$2,$2,5
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x7ff
	.set	macro
	.set	reorder

	.end	b1
	.p2align 3
	.globl	b2
	.ent	b2
b2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	li	$3,4294901760			# 0xffff0000
	andi	$5,$5,0x7ff
	ori	$3,$3,0x1f
	sll	$5,$5,5
	and	$2,$2,$3
	or	$2,$2,$5
	usw	$2,0($4)
	j	$31
	.end	b2
	.p2align 3
	.globl	v1
	.ent	v1
v1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	#.set	volatile
	lbu	$6,0($4)
	#.set	novolatile
	#.set	volatile
	lbu	$3,1($4)
	#.set	novolatile
	#.set	volatile
	lbu	$2,2($4)
	#.set	novolatile
	dsll	$3,$3,8
	#.set	volatile
	lbu	$5,3($4)
	#.set	novolatile
	or	$6,$6,$3
	dsll	$2,$2,16
	or	$2,$2,$6
	sll	$5,$5,24
	or	$2,$5,$2
	dsll	$2,$2,32
	dsra	$2,$2,32
	j	$31
	.end	v1
	.p2align 3
	.globl	c1
	.ent	c1
c1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ldl	$2,7($5)
	ldr	$2,0($5)
	ldl	$3,15($5)
	ldr	$3,8($5)
	sdl	$2,7($4)
	sdr	$2,0($4)
	sdl	$3,15($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sdr	$3,8($4)
	.set	macro
	.set	reorder

	.end	c1
	.p2align 3
	.globl	c2
	.ent	c2
c2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ldl	$2,7($5)
	ldr	$2,0($5)
	ldl	$3,15($5)
	ldr	$3,8($5)
	sdl	$2,7($4)
	sdr	$2,0($4)
	sdl	$3,15($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sdr	$3,8($4)
	.set	macro
	.set	reorder

	.end	c2
	.p2align 3
	.globl	c3
	.ent	c3
c3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,1($5)
	lbu	$3,0($5)
	dsll	$2,$2,8
	or	$2,$2,$3
	dsll	$2,$2,48
	dsra	$2,$2,48
	andi	$2,$2,0xffff
	dsrl	$3,$2,8
	sb	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$3,1($4)
	.set	macro
	.set	reorder

	.end	c3
	.p2align 3
	.globl	c4
	.ent	c4
c4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($5)
	#nop
	usw	$2,0($4)
	j	$31
	.end	c4
	.p2align 3
	.globl	c5
	.ent	c5
c5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	#nop
	mtc1	$2,$f0
	lui	$2,%hi(gf) # high
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,%lo(gf)($2)
	.set	macro
	.set	reorder

	.end	c5
	.p2align 3
	.globl	c6
	.ent	c6
c6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(gf) # high
	l.s	$f0,%lo(gf)($2)
	#nop
	mfc1	$2,$f0
	#nop
	usw	$2,0($4)
	j	$31
	.end	c6
	.p2align 3
	.globl	c7
	.ent	c7
c7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(gh) # high
	lhu	$2,%lo(gh)($3)
	#nop
	dsrl	$5,$2,8
	sb	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$5,1($4)
	.set	macro
	.set	reorder

	.end	c7
	.p2align 3
	.globl	c8
	.ent	c8
c8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,52			# 0x34
	li	$3,18			# 0x12
	sb	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$3,1($4)
	.set	macro
	.set	reorder

	.end	c8
	.p2align 3
	.globl	k1
	.ent	k1
k1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,4096
	j	$31
	.end	k1
	.p2align 3
	.globl	k2
	.ent	k2
k2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,4			# 0x4
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	memcmp
	addu	$5,$4,4
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	k2
	.p2align 3
	.globl	i1
	.ent	i1
i1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$3,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L40
	move	$5,$0
	.set	macro
	.set	reorder

	.p2align 3
$L38:
	addu	$4,$4,4
	addu	$5,$5,$3
	ulw	$2,0($4)
	#nop
	move	$3,$2
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L38
$L40:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	i1
	.p2align 3
	.globl	r1
	.ent	r1
r1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$3,0($4)
	#nop
	ulw	$2,0($3)
	j	$31
	.end	r1
	.p2align 3
	.globl	x1
	.ent	x1
x1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$6,0($4)
	uld	$5,8($4)
	move	$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$3,$5
	.set	macro
	.set	reorder

	.end	x1

	.comm	gs,12,8

	.comm	gf,4,4

	.comm	gh,2,2
