	.file	1 "gp32-pairs.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	add
	.file	2 "gp32-pairs.c"
	.ent	add
add:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,$8
	sltu	$6,$2,$8
	addu	$3,$5,$9
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$3,$3,$6
	.set	macro
	.set	reorder

	.end	add
	.p2align 3
	.globl	keep_double
	.ent	keep_double
keep_double:
	.frame	$sp,48,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sw	$17,16($sp)
	sw	$16,0($sp)
	sw	$17,4($sp)
	lw	$16,gd
	lw	$17,gd+4
	sw	$31,32($sp)
	jal	g
	sw	$16,gd
	sw	$17,gd+4
	lw	$17,16($sp)
	lw	$31,32($sp)
	lw	$16,0($sp)
	lw	$17,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	keep_double
	.p2align 3
	.globl	keep_long
	.ent	keep_long
keep_long:
	.frame	$sp,48,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sw	$17,16($sp)
	sw	$16,0($sp)
	sw	$17,4($sp)
	lw	$16,gl
	lw	$17,gl+4
	sw	$31,32($sp)
	jal	g
	sw	$16,gl
	sw	$17,gl+4
	lw	$17,16($sp)
	lw	$31,32($sp)
	lw	$16,0($sp)
	lw	$17,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	keep_long
	.p2align 3
	.globl	get_ti
	.ent	get_ti
get_ti:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(gt) # high
	move	$2,$4
	addiu	$3,$3,%lo(gt) # low
	lq $5,0($3)
	.set	noreorder
	.set	nomacro
	j	$31
	sq $5,0($4)
	.set	macro
	.set	reorder

	.end	get_ti
	.p2align 3
	.globl	third_word
	.ent	third_word
third_word:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,8($4)
	.set	macro
	.set	reorder

	.end	third_word
	.p2align 3
	.globl	mod
	.ent	mod
mod:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1759182848			# 0x68db0000
	sra	$5,$4,31
	ori	$2,$2,0x8bad
	li	$3,10000			# 0x2710
	mult	$4,$2
	mfhi	$2
	#nop
	#nop
	sra	$2,$2,12
	subu	$2,$2,$5
	mult	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	mod
