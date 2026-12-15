	.file	1 "live-range.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	sum
	.file	2 "live-range.c"
	.ent	sum
sum:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$5
	sd	$17,16($sp)
	move	$18,$6
	sd	$16,0($sp)
	move	$17,$0
	sd	$31,80($sp)
	move	$16,$0
	.set	noreorder
	.set	nomacro
	blez	$19,$L8
	sd	$20,64($sp)
	.set	macro
	.set	reorder

	move	$20,$4
	.p2align 3
$L6:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,1
	lw	$3,0($20)
	slt	$4,$16,$19
	addu	$20,$20,4
	mult	$3,$3,$18
	addu	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L6
	addu	$17,$17,$3
	.set	macro
	.set	reorder

$L8:
	addu	$2,$17,$18
	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	sum
	.p2align 3
	.globl	fill
	.ent	fill
fill:
	.frame	$sp,128,$31		# vars= 0, regs= 16/0, args= 0, extra= 0
	.mask	0x807f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$21,80($sp)
	sd	$19,48($sp)
	move	$21,$4
	sd	$18,32($sp)
	move	$19,$5
	sd	$31,112($sp)
	move	$18,$0
	sd	$22,96($sp)
	sd	$20,64($sp)
	sd	$17,16($sp)
	.set	noreorder
	.set	nomacro
	blez	$21,$L15
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	lui	$22,%hi(z) # high
	sll	$20,$19,1
	mult	$4,$18,$20
	.p2align 3
$L16:
	andi	$17,$18,0x3
	sll	$17,$17,3
	addiu	$2,$22,%lo(z) # low
	addu	$17,$17,$2
	.set	noreorder
	.set	nomacro
	jal	litodp
	addu	$18,$18,1
	.set	macro
	.set	reorder

	li.d	$5,3.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$4,$2
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	litodp
	move	$4,$19
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$2
	.set	macro
	.set	reorder

	sd	$2,0($17)
	slt	$2,$18,$21
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L16
	mult	$4,$18,$20
	.set	macro
	.set	reorder

$L15:
	ld	$31,112($sp)
	ld	$22,96($sp)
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
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	fill
	.p2align 3
	.globl	nest
	.ent	nest
nest:
	.frame	$sp,128,$31		# vars= 0, regs= 16/0, args= 0, extra= 0
	.mask	0x807f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$22,96($sp)
	sd	$20,64($sp)
	move	$22,$5
	sd	$19,48($sp)
	move	$20,$0
	sd	$18,32($sp)
	move	$19,$0
	sd	$31,112($sp)
	move	$18,$4
	sd	$21,80($sp)
	sd	$17,16($sp)
	.set	noreorder
	.set	nomacro
	blez	$18,$L29
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	lui	$2,%hi(a) # high
	addiu	$21,$2,%lo(a) # low
	.p2align 3
$L21:
	beq	$22,$0,$L22
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$20
	.set	macro
	.set	reorder

$L22:
	.set	noreorder
	.set	nomacro
	blez	$18,$L31
	move	$16,$0
	.set	macro
	.set	reorder

	addu	$17,$20,1
	.p2align 3
$L26:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	sll	$4,$16,2
	addu	$4,$4,$21
	addu	$16,$16,1
	lw	$3,0($4)
	slt	$5,$16,$18
	mult	$3,$3,$20
	addu	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L26
	addu	$19,$19,$3
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L32
	move	$20,$17
	.set	macro
	.set	reorder

	.p2align 2
$L31:
	addu	$17,$20,1
	move	$20,$17
$L32:
	slt	$2,$20,$18
	bne	$2,$0,$L21
$L29:
	move	$2,$19
	ld	$31,112($sp)
	ld	$22,96($sp)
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
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	nest
	.p2align 3
	.globl	pressure
	.ent	pressure
pressure:
	.frame	$sp,208,$31		# vars= 48, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,208
	sd	$16,48($sp)
	sd	$31,192($sp)
	move	$16,$0
	sd	$fp,176($sp)
	sd	$23,160($sp)
	sd	$22,144($sp)
	sd	$21,128($sp)
	sd	$20,112($sp)
	sd	$19,96($sp)
	sd	$18,80($sp)
	sd	$17,64($sp)
	sw	$5,0($sp)
	lw	$2,44($4)
	#nop
	sw	$2,16($sp)
	lw	$2,20($4)
	lw	$3,32($4)
	lw	$23,0($4)
	lw	$8,4($4)
	lw	$fp,8($4)
	lw	$21,12($4)
	lw	$22,16($4)
	lw	$19,24($4)
	lw	$17,28($4)
	sw	$3,4($sp)
	lw	$9,36($4)
	#nop
	sw	$9,8($sp)
	lw	$4,40($4)
	.set	noreorder
	.set	nomacro
	blez	$5,$L40
	sw	$4,12($sp)
	.set	macro
	.set	reorder

	lw	$4,4($sp)
	addu	$3,$21,$2
	addu	$9,$23,$17
	sw	$3,28($sp)
	addu	$18,$2,$4
	sw	$9,24($sp)
	addu	$2,$8,$fp
	addu	$20,$22,$19
	sw	$2,20($sp)
	.p2align 3
$L37:
	mult	$2,$8,$16
	sq $8,32($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$4,$2,$23
	.set	macro
	.set	reorder

	lw	$3,8($sp)
	mult	$6,$19,$17
	lw	$4,12($sp)
	sll	$5,$16,2
	lw	$9,16($sp)
	addu	$16,$16,1
	mult1	$7,$3,$4
	mult	$4,$21,$22
	addu	$2,$2,$9
	lui	$9,%hi(a) # high
	addu	$2,$2,$18
	addu	$6,$6,$7
	addu	$3,$4,$fp
	addiu	$4,$9,%lo(a) # low
	addu	$3,$3,$6
	addu	$5,$5,$4
	addu	$2,$2,$3
	lw	$4,0($sp)
	sw	$2,0($5)
	slt	$7,$16,$4
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L37
	lq $8,32($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L41
	lw	$9,24($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L40:
	addu	$23,$23,$17
	addu	$21,$21,$2
	addu	$8,$8,$fp
	sw	$23,24($sp)
	sw	$21,28($sp)
	addu	$20,$22,$19
	sw	$8,20($sp)
	lw	$9,24($sp)
$L41:
	lw	$3,28($sp)
	lw	$4,20($sp)
	addu	$2,$9,$3
	ld	$31,192($sp)
	addu	$3,$4,$20
	lw	$9,4($sp)
	addu	$2,$2,$3
	lw	$4,12($sp)
	lw	$3,8($sp)
	addu	$2,$2,$9
	lw	$9,16($sp)
	addu	$2,$2,$3
	ld	$fp,176($sp)
	addu	$2,$2,$4
	ld	$23,160($sp)
	ld	$22,144($sp)
	addu	$2,$2,$9
	ld	$21,128($sp)
	ld	$20,112($sp)
	ld	$19,96($sp)
	ld	$18,80($sp)
	ld	$17,64($sp)
	ld	$16,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,208
	.set	macro
	.set	reorder

	.end	pressure

	.comm	a,256,8

	.comm	z,32,8
