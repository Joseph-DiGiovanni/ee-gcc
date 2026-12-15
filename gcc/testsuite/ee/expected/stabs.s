	.file	1 "stabs.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "stabs.i",100,0,0,$Ltext0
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
.stabs "ti:t20=21=r1;02000000000000000000000000000000000000000000;01777777777777777777777777777777777777777777;",128,0,5,0
.stabs "uti:t22=23=r1;00000000000000000000000000000000000000000000;03777777777777777777777777777777777777777777;",128,0,6,0
	.p2align 3
	.globl	f
.stabs "stabs.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,11,$LM1
.stabs "stabs.c",132,0,0,$Ltext0
	.ent	f
f:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$fp,16($sp)
	move	$fp,$sp
	sw	$4,0($fp)
$LM2:
	.stabn 68,0,11,$LM2
	lw	$2,0($fp)
	lw	$4,z
	addu	$3,$2,$4
	move	$2,$3
	b	$L2
$LM3:
	.stabn 68,0,11,$LM3
	.p2align 2
$L2:
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	f
.stabs "f:F1",36,0,11,f
.stabs "p:p1",160,0,11,-32
$Lscope0:
.stabs "",36,0,0,$Lscope0-f
.stabs "x:G20",32,0,7,0

	.comm	x,16,16
.stabs "y:G22",32,0,8,0

	.comm	y,16,16
.stabs "z:G3",32,0,9,0

	.comm	z,8,8
.stabs "w:G7",32,0,10,0

	.comm	w,8,8
