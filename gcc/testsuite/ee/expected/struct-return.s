	.file	1 "struct-return.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "struct-return.c"
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$4
	sd	$5,0($sp)
	sd	$6,8($sp)
	ld	$5,0($sp)
	ld	$3,8($sp)
	sd	$5,0($4)
	sd	$3,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$4
	sw	$0,4($sp)
	sw	$5,8($sp)
	sw	$5,0($sp)
	ldl	$3,7($sp)
	ldr	$3,0($sp)
	lw	$5,8($sp)
	sdl	$3,7($4)
	sdr	$3,0($4)
	sw	$5,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	dli	$3,0x1		# 1
	subu	$sp,$sp,16
	sd	$5,0($2)
	sd	$3,8($2)
	sd	$5,0($sp)
	sd	$3,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dsll	$3,$4,32
	dli	$5,0xffffffff00000000		# -4294967296
	dsrl	$3,$3,32
	and	$2,$2,$5
	or	$2,$2,$3
	dli	$5,0xffffffff		# 4294967295
	and	$2,$2,$5
	subu	$sp,$sp,16
	li	$3,1			# 0x1
	dli	$5,0x100000000		# 4294967296
	sw	$3,4($sp)
	or	$2,$2,$5
	sw	$4,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$4
	s.s	$f12,0($sp)
	s.s	$f12,12($sp)
	s.s	$f12,8($sp)
	s.s	$f12,4($sp)
	ldl	$3,7($sp)
	ldr	$3,0($sp)
	ldl	$5,15($sp)
	ldr	$5,8($sp)
	sdl	$3,7($4)
	sdr	$3,0($4)
	sdl	$5,15($4)
	sdr	$5,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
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
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$4
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	subu	$sp,$sp,16
	sra	$4,$4,24
	dli	$3,0xffffffffffffff00		# -256
	sb	$4,0($sp)
	and	$2,$2,$3
	sb	$4,1($sp)
	dli	$6,0xffffffffffff00ff		# -65281
	andi	$5,$4,0x00ff
	sb	$4,2($sp)
	move	$3,$5
	or	$2,$2,$5
	move	$4,$3
	and	$2,$2,$6
	dsll	$3,$3,8
	dli	$7,0xffffffffff00ffff		# -16711681
	or	$2,$2,$3
	dsll	$4,$4,16
	and	$2,$2,$7
	or	$2,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$3,$4
	.set	macro
	.set	reorder

	.end	f8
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
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f9
