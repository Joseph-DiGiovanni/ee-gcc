	.file	1 "memset-sibcall.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "memset-sibcall.c"
	.ent	f
f:
	.frame	$sp,192,$31		# vars= 160, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,192
	move	$5,$0
	sd	$16,160($sp)
	li	$6,160			# 0xa0
	move	$16,$4
	sd	$31,176($sp)
	.set	noreorder
	.set	nomacro
	jal	memset
	move	$4,$sp
	.set	macro
	.set	reorder

	andi	$2,$16,0x7
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L3
	move	$3,$sp
	.set	macro
	.set	reorder

	addu	$2,$sp,160
$L5:
	ldl	$4,7($3)
	ldr	$4,0($3)
	ldl	$5,15($3)
	ldr	$5,8($3)
	ldl	$6,23($3)
	ldr	$6,16($3)
	ldl	$7,31($3)
	ldr	$7,24($3)
	sdl	$4,7($16)
	sdr	$4,0($16)
	sdl	$5,15($16)
	sdr	$5,8($16)
	sdl	$6,23($16)
	sdr	$6,16($16)
	sdl	$7,31($16)
	sdr	$7,24($16)
	addu	$3,$3,32
	addu	$16,$16,32
	.set	noreorder
	nop
	.set	reorder
	bne	$3,$2,$L5
	.set	noreorder
	.set	nomacro
	b	$L7
	ld	$31,176($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	addu	$2,$sp,160
$L6:
	ld	$4,0($3)
	ld	$5,8($3)
	ld	$6,16($3)
	ld	$7,24($3)
	sd	$4,0($16)
	sd	$5,8($16)
	sd	$6,16($16)
	sd	$7,24($16)
	addu	$3,$3,32
	addu	$16,$16,32
	.set	noreorder
	nop
	.set	reorder
	bne	$3,$2,$L6
	ld	$31,176($sp)
$L7:
	ld	$16,160($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,192
	.set	macro
	.set	reorder

	.end	f
	.p2align 3
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$2,$5,$4
	andi	$2,$2,0x7
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L9
	addu	$2,$5,160
	.set	macro
	.set	reorder

$L11:
	ldl	$3,7($5)
	ldr	$3,0($5)
	ldl	$6,15($5)
	ldr	$6,8($5)
	ldl	$7,23($5)
	ldr	$7,16($5)
	ldl	$8,31($5)
	ldr	$8,24($5)
	sdl	$3,7($4)
	sdr	$3,0($4)
	sdl	$6,15($4)
	sdr	$6,8($4)
	sdl	$7,23($4)
	sdr	$7,16($4)
	sdl	$8,31($4)
	sdr	$8,24($4)
	addu	$5,$5,32
	addu	$4,$4,32
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$2,$L11
	j	$31
	.p2align 2
$L9:
$L12:
	ld	$3,0($5)
	ld	$6,8($5)
	ld	$7,16($5)
	ld	$8,24($5)
	sd	$3,0($4)
	sd	$6,8($4)
	sd	$7,16($4)
	sd	$8,24($4)
	addu	$5,$5,32
	addu	$4,$4,32
	.set	noreorder
	nop
	.set	reorder
	bne	$5,$2,$L12
	j	$31
	.end	g
	.p2align 3
	.globl	h
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$5,$0
	.set	noreorder
	.set	nomacro
	j	memset
	li	$6,160			# 0xa0
	.set	macro
	.set	reorder

	.end	h
	.p2align 3
	.globl	se
	.ent	se
se:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	sll	$2,$4,1
	subu	$sp,$sp,16
	addu	$2,$2,$4
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	addu	$4,$2,1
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

	.end	se
	.p2align 3
	.globl	se2
	.ent	se2
se2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	sll	$2,$4,1
	subu	$sp,$sp,16
	addu	$2,$2,$4
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	addu	$4,$2,1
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

	.end	se2
