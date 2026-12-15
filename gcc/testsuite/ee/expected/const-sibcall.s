	.file	1 "const-sibcall.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	fc
	.file	2 "const-sibcall.c"
	.ent	fc
fc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.end	fc
	.p2align 3
	.globl	fg
	.ent	fg
fg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.end	fg
	.p2align 3
	.globl	fd
	.ent	fd
fd:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.end	fd
