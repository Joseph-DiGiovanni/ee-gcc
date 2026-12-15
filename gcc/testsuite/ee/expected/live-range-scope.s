	.file	1 "live-range-scope.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "live-range-scope.i",100,0,0,$Ltext0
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
	.globl	walk
.stabs "live-range-scope.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,8,$LM1
.stabs "live-range-scope.c",132,0,0,$Ltext0
	.ent	walk
walk:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$31,80($sp)
	sd	$20,64($sp)
	sd	$19,48($sp)
	sd	$18,32($sp)
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$19,$4
	move	$18,$5
$LM2:
	.stabn 68,0,9,$LM2
$LBB2:
$LM3:
	.stabn 68,0,11,$LM3
	move	$16,$0
	.set	noreorder
	.set	nomacro
	blez	$19,$L8
	move	$17,$0
	.set	macro
	.set	reorder

$LBB3:
	lui	$2,%hi(w) # high
	addiu	$20,$2,%lo(w) # low
	.p2align 3
$L6:
$LM4:
	.stabn 68,0,12,$LM4
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	andi	$3,$16,0xf
	sll	$3,$3,2
	addu	$3,$3,$20
	lw	$3,0($3)
	#nop
	mult	$3,$18,$3
	addu	$3,$3,$2
$LM5:
	.stabn 68,0,11,$LM5
	addu	$16,$16,1
	slt	$2,$16,$19
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L6
	addu	$17,$17,$3
	.set	macro
	.set	reorder

$LBE3:
$L8:
$LM6:
	.stabn 68,0,13,$LM6
	move	$2,$17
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

$LM7:
	.stabn 68,0,14,$LM7
$LBE2:
	.end	walk
.stabs "walk:F1",36,0,8,walk
.stabs "n:P1",64,0,7,19
.stabs "k:P1",64,0,7,18
.stabs "i:r1",64,0,9,16
.stabs "s:r1",64,0,9,17
.stabn 192,0,0,$LBB2
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-walk
.stabs "w:G20=ar1;0;15;1",32,0,4,0

	.comm	w,64,8
