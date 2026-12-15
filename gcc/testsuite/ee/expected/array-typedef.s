	.file	1 "array-typedef.ii"
	#@stabs
gcc2_compiled.:
__gnu_compiled_cplusplus:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "array-typedef.ii",100,0,0,$Ltext0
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
.stabs "__int128_t:t12=r1;02000000000000000000000000000000000000000000;01777777777777777777777777777777777777777777;",128,0,0,0
.stabs "__uint128_t:t13=r1;00000000000000000000000000000000000000000000;03777777777777777777777777777777777777777777;",128,0,0,0
.stabs "float:t14=r1;4;0;",128,0,0,0
.stabs "double:t15=r1;8;0;",128,0,0,0
.stabs "long double:t16=r1;8;0;",128,0,0,0
.stabs "complex int:t17=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t18=r18;4;0;",128,0,0,0
.stabs "complex double:t19=r19;8;0;",128,0,0,0
.stabs "complex long double:t20=r20;8;0;",128,0,0,0
.stabs "bool:t21=@s32;-16;",128,0,0,0
.stabs "void:t22=22",128,0,0,0
.stabs "__wchar_t:t23=r1;00000000000000000000000000000000020000000000;00000000000000000000000000000000017777777777;",128,0,0,0
.stabs "__vtbl_ptr_type:t24=s8__delta:8,0,16;__index:8,16,16;__pfn:25=*22,32,32;__delta2:8,32,16;;",128,0,0,0
.stabs "int_array:t26=27=ar1;0;19;1",128,0,2,0
.stabs "cia:t28=29=ar1;0;2;1",128,0,4,0
.stabs "S:T30=s80a:26,0,640;__as::31=##32=&30;:RC1S;2A.;S::33=##34=*30;:RC1S;2A.35=##34;:;2A.;;",128,0,0,0
.stabs "S:Tt30",128,0,6,0
	.p2align 3
	.globl	f__FRA19_i
$LFB1:
.stabs "array-typedef.cc",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,7,$LM1
.stabs "array-typedef.cc",132,0,0,$Ltext0
	.ent	f__FRA19_i
f__FRA19_i:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$fp,16($sp)
$LCFI1:
	move	$fp,$sp
$LCFI2:
	sw	$4,0($fp)
$LM2:
	.stabn 68,0,7,$LM2
$LBB2:
	lw	$2,0($fp)
	li	$3,1			# 0x1
	sw	$3,0($2)
$LBE2:
	b	$L3
	b	$L2
	.p2align 2
$L3:
$LM3:
	.stabn 68,0,7,$LM3
$L2:
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	f__FRA19_i
$LFE1:
.stabs "f__FRA19_i:F22",36,0,7,f__FRA19_i
.stabs "r:p36=&26",160,0,7,-32
.stabn 192,0,0,$LBB2
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-f__FRA19_i
	.globl	ia1
	.data
.stabs "ia1:G26",32,0,3,0
	.align	3
	.type	 ia1,@object
	.size	 ia1,80
ia1:
	.space	80
	.rdata
.stabs "x:S29",38,0,5,x
	.align	3
	.type	 x,@object
	.size	 x,12
x:
	.word	1
	.word	2
	.word	3
	.globl	s
	.data
.stabs "s:G30",32,0,6,0
	.align	3
	.type	 s,@object
	.size	 s,80
s:
	.space	80

	.data
	.align	2
	.globl	_GLOBAL_$F$f__FRA19_i
_GLOBAL_$F$f__FRA19_i:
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
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE1:
	.4byte	0x0
	.align	0
