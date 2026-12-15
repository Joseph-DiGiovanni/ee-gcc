	.file	1 "frame.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	many
	.file	2 "frame.c"
	.ent	many
many:
	.frame	$sp,160,$31		# vars= 0, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,160
	sd	$22,96($sp)
	move	$22,$4
	sd	$fp,128($sp)
	sd	$23,112($sp)
	move	$fp,$7
	sd	$21,80($sp)
	move	$23,$6
	sd	$20,64($sp)
	sd	$19,48($sp)
	sd	$18,32($sp)
	sd	$17,16($sp)
	sd	$16,0($sp)
	sd	$31,144($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$21,$5
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$21
	.set	macro
	.set	reorder

	move	$19,$2
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$23
	.set	macro
	.set	reorder

	move	$20,$2
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$fp
	.set	macro
	.set	reorder

	move	$17,$2
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$4,$16,$19
	.set	macro
	.set	reorder

	addu	$4,$20,$17
	.set	noreorder
	.set	nomacro
	jal	g
	move	$18,$2
	.set	macro
	.set	reorder

	addu	$17,$17,$2
	addu	$18,$18,$22
	addu	$16,$16,$21
	addu	$19,$19,$20
	addu	$19,$19,$18
	addu	$16,$16,$17
	addu	$16,$16,$19
	ld	$31,144($sp)
	addu	$16,$16,$23
	ld	$22,96($sp)
	addu	$2,$16,$fp
	ld	$23,112($sp)
	ld	$fp,128($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,160
	.set	macro
	.set	reorder

	.end	many
	.p2align 3
	.globl	fmany
	.ent	fmany
fmany:
	.frame	$sp,64,$31		# vars= 0, regs= 2/5, args= 0, extra= 0
	.mask	0x80000000,-64
	.fmask	0x01f00000,-16
	subu	$sp,$sp,64
	s.s	$f23,40($sp)
	mov.s	$f23,$f12
	s.s	$f24,48($sp)
	s.s	$f21,24($sp)
	mov.s	$f24,$f14
	s.s	$f22,32($sp)
	s.s	$f20,16($sp)
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	gf
	mov.s	$f21,$f13
	.set	macro
	.set	reorder

	mov.s	$f20,$f0
	.set	noreorder
	.set	nomacro
	jal	gf
	mov.s	$f12,$f21
	.set	macro
	.set	reorder

	mov.s	$f22,$f0
	.set	noreorder
	.set	nomacro
	jal	gf
	mov.s	$f12,$f24
	.set	macro
	.set	reorder

	mul.s	$f0,$f0,$f23
	ld	$31,0($sp)
	mul.s	$f20,$f20,$f22
	l.s	$f23,40($sp)
	mul.s	$f21,$f21,$f24
	l.s	$f22,32($sp)
	l.s	$f24,48($sp)
	add.s	$f20,$f20,$f0
	add.s	$f0,$f20,$f21
	l.s	$f21,24($sp)
	l.s	$f20,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	fmany
	.p2align 3
	.globl	locals
	.ent	locals
locals:
	.frame	$sp,144,$31		# vars= 80, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$18,112($sp)
	sd	$17,96($sp)
	sll	$18,$4,2
	sd	$16,80($sp)
	move	$17,$0
	sd	$31,128($sp)
	move	$16,$sp
	.p2align 3
$L8:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$17
	.set	macro
	.set	reorder

	addu	$17,$17,1
	sw	$2,0($16)
	slt	$2,$17,20
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L8
	addu	$16,$16,4
	.set	macro
	.set	reorder

	addu	$3,$sp,$18
	ld	$31,128($sp)
	lw	$2,0($3)
	ld	$18,112($sp)
	ld	$17,96($sp)
	ld	$16,80($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	locals
	.p2align 3
	.globl	dyn
	.ent	dyn
dyn:
	.frame	$fp,64,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0xc0000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	addu	$4,$4,15
	sd	$fp,32($sp)
	srl	$4,$4,4
	sll	$4,$4,4
	sd	$31,48($sp)
	move	$fp,$sp
	li	$2,1			# 0x1
	subu	$sp,$sp,$4
	sb	$2,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	move	$sp,$fp
	ld	$31,48($sp)
	ld	$fp,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	dyn
	.p2align 3
	.globl	va
	.ent	va
va:
	.frame	$sp,144,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-144
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	lw	$4,144($sp)
	sd	$31,0($sp)
	sd	$5,88($sp)
	sd	$6,96($sp)
	sd	$7,104($sp)
	sd	$8,112($sp)
	sd	$9,120($sp)
	sd	$10,128($sp)
	.set	noreorder
	.set	nomacro
	jal	g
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

	.end	va
