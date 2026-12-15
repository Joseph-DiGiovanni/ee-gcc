	.file	1 "variable-size-stab.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "variable-size-stab.i",100,0,0,$Ltext0
	.text
$Ltext0:
.stabs "int:t1=r1;00000000000000000000000000000000020000000000;00000000000000000000000000000000017777777777;",128,0,0,0
.stabs "char:t2=r2;0;127;",128,0,0,0
.stabs "long int:t3=r1;00000000000000000000001000000000000000000000;00000000000000000000000777777777777777777777;",128,0,0,0
.stabs "unsigned int:t4=r1;00000000000000000000000000000000000000000000;00000000000000000000000000000000037777777777;",128,0,0,0
.stabs "long unsigned int:t5=r1;00000000000000000000000000000000000000000000;00000000000000000000001777777777777777777777;",128,0,0,0
.stabs "long long int:t6=r1;00000000000000000000001000000000000000000000;00000000000000000000000777777777777777777777;",128,0,0,0
.stabs "long long unsigned int:t7=r1;00000000000000000000000000000000000000000000;00000000000000000000001777777777777777777777;",128,0,0,0
.stabs "short int:t8=r8;-32768;32767;",128,0,0,0
.stabs "short unsigned int:t9=r9;0;65535;",128,0,0,0
.stabs "signed char:t10=r10;-128;127;",128,0,0,0
.stabs "unsigned char:t11=r11;0;255;",128,0,0,0
.stabs "float:t12=r1;4;0;",128,0,0,0
.stabs "double:t13=r1;8;0;",128,0,0,0
.stabs "long double:t14=r1;8;0;",128,0,0,0
.stabs "complex int:t15=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t16=r16;4;0;",128,0,0,0
.stabs "complex double:t17=r17;8;0;",128,0,0,0
.stabs "complex long double:t18=r18;8;0;",128,0,0,0
.stabs "void:t19=19",128,0,0,0
	.p2align 3
	.globl	unused
.stabs "variable-size-stab.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,8,$LM1
.stabs "variable-size-stab.c",132,0,0,$Ltext0
	.ent	unused
unused:
	.frame	$fp,48,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
$LM2:
	.stabn 68,0,9,$LM2
$LBB2:
	sll	$4,$4,3
	subu	$sp,$sp,48
	srl	$4,$4,3
	sd	$fp,32($sp)
	addu	$4,$4,15
	move	$fp,$sp
	srl	$4,$4,4
	sll	$4,$4,4
	subu	$sp,$sp,$4
	move	$sp,$fp
	ld	$fp,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

$LM3:
	.stabn 68,0,10,$LM3
$LBE2:
	.end	unused
.stabs "unused:F19",36,0,8,unused
.stabs "n:P1",64,0,7,4
.stabs "buf:r20=*21=ar1;0;-1;2",64,0,9,0
.stabn 192,0,0,$LBB2
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-unused
	.p2align 3
	.globl	stored
$LM4:
	.stabn 68,0,14,$LM4
.stabs "variable-size-stab.c",132,0,0,$Ltext0
	.ent	stored
stored:
	.frame	$fp,48,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
$LBB3:
$LBB4:
$LBE4:
	move	$2,$4
	subu	$sp,$sp,48
$LM5:
	.stabn 68,0,15,$LM5
	sll	$3,$2,3
$LM6:
	.stabn 68,0,14,$LM6
	sd	$fp,32($sp)
$LM7:
	.stabn 68,0,15,$LM7
	srl	$3,$3,3
$LM8:
	.stabn 68,0,14,$LM8
	move	$fp,$sp
$LM9:
	.stabn 68,0,15,$LM9
	addu	$3,$3,15
$LM10:
	.stabn 68,0,16,$LM10
	li	$4,1			# 0x1
$LM11:
	.stabn 68,0,15,$LM11
	srl	$3,$3,4
	sll	$3,$3,4
	subu	$sp,$sp,$3
$LM12:
	.stabn 68,0,16,$LM12
	sb	$4,0($sp)
	move	$sp,$fp
	ld	$fp,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

$LM13:
	.stabn 68,0,18,$LM13
$LBE3:
	.end	stored
.stabs "stored:F1",36,0,14,stored
.stabs "n:P1",64,0,13,2
.stabs "buf:r22=*23=ar1;0;-1;2",64,0,15,0
.stabn 192,0,0,$LBB3
.stabn 192,0,0,$LBB4
.stabn 224,0,0,$LBE4
.stabn 224,0,0,$LBE3
$Lscope1:
.stabs "",36,0,0,$Lscope1-stored
