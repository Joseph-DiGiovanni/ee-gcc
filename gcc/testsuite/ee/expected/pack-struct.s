	.file	1 "pack-struct.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	ld
	.text
	.file	2 "pack-struct.c"
	.ent	ld
ld:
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

	.end	ld
	.p2align 3
	.globl	lds
	.text
	.ent	lds
lds:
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

	.end	lds
