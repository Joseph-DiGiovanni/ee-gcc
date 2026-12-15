	.file	1 "varargs.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	p3
	.file	2 "varargs.c"
	.ent	p3
p3:
	.frame	$sp,144,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-144
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$31,0($sp)
	jal	__builtin_saveregs
	sd	$5,88($sp)
	sd	$6,96($sp)
	move	$5,$2
	sd	$7,104($sp)
	sd	$8,112($sp)
	sd	$9,120($sp)
	sd	$10,128($sp)
	.set	noreorder
	.set	nomacro
	jal	FO
	sd	$11,136($sp)
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	p3
	.p2align 3
	.globl	p4
	.ent	p4
p4:
	.frame	$sp,160,$31		# vars= 0, regs= 2/1, args= 0, extra= 0
	.mask	0x80000000,-160
	.fmask	0x00100000,-144
	subu	$sp,$sp,160
	s.s	$f20,16($sp)
	sd	$4,96($sp)
	mov.s	$f20,$f12
	sd	$5,104($sp)
	move	$4,$0
	sd	$31,0($sp)
	addu	$5,$sp,160
	sd	$6,112($sp)
	sd	$7,120($sp)
	sd	$8,128($sp)
	sd	$9,136($sp)
	sd	$10,144($sp)
	.set	noreorder
	.set	nomacro
	jal	FO
	sd	$11,152($sp)
	.set	macro
	.set	reorder

	mov.s	$f0,$f20
	ld	$31,0($sp)
	l.s	$f20,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,160
	.set	macro
	.set	reorder

	.end	p4
	.p2align 3
	.globl	p1
	.ent	p1
p1:
	.frame	$sp,144,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-144
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$5,88($sp)
	sd	$31,0($sp)
	addu	$5,$sp,88
	sd	$6,96($sp)
	sd	$7,104($sp)
	sd	$8,112($sp)
	sd	$9,120($sp)
	sd	$10,128($sp)
	.set	noreorder
	.set	nomacro
	jal	FO
	sd	$11,136($sp)
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	p1
