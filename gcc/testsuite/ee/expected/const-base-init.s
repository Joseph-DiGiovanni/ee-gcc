	.file	1 "const-base-init.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.globl	dp
	.data
	.align	3
	.type	 dp,@object
	.size	 dp,4
dp:
	.space	4
	.globl	bp
	.align	2
	.type	 bp,@object
	.size	 bp,4
bp:
	.word	d+4
	.text
	.p2align 3
	.globl	f__Fv
$LFB1:
	.file	2 "const-base-init.cc"
	.ent	f__Fv
f__Fv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(d+4) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo(d+4) # low
	.set	macro
	.set	reorder

	.end	f__Fv
$LFE1:
	.p2align 3
	.globl	_GLOBAL_$I$dp
$LFB2:
	.ent	_GLOBAL_$I$dp
_GLOBAL_$I$dp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(bb) # high
	lui	$3,%hi(dp) # high
	addiu	$2,$2,%lo(bb) # low
	addu	$2,$2,-4
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,%lo(dp)($3)
	.set	macro
	.set	reorder

	.end	_GLOBAL_$I$dp
$LFE2:
	.globl	d
	.data
	.align	3
	.type	 d,@object
	.size	 d,12
d:
	.space	12

	.data
	.align	2
	.globl	_GLOBAL_$F$dp
_GLOBAL_$F$dp:
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.byte	0x0
	.byte	0x1
	.byte	0x78
	.byte	0x40
	.byte	0xc
	.byte	0x1d
	.byte	0x0
	.byte	0x9
	.byte	0x40
	.byte	0x1f
	.align	2
$LECIE1:
	.4byte	$LEFDE1-$LSFDE1
$LSFDE1:
	.4byte	$LSFDE1-__FRAME_BEGIN__
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.align	2
$LEFDE3:
	.4byte	0x0
	.align	0
