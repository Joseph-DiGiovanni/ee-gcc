	.file	1 "sibcall-blocks.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "sibcall-blocks.i",100,0,0,$Ltext0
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
	.globl	f1
.stabs "sibcall-blocks.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,10,$LM1
.stabs "sibcall-blocks.c",132,0,0,$Ltext0
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
$LBB2:
$LBB3:
$LBB4:
$LBB5:
$LBE5:
$LBE4:
$LBE3:
$LBB6:
$LBB7:
$LBB8:
$LBE8:
$LBE7:
$LBE6:
$LM2:
	.stabn 68,0,9,$LM2
	sra	$2,$4,8
	subu	$sp,$sp,16
	andi	$4,$4,0xff
	sll	$2,$2,22
	sd	$31,0($sp)
$LM3:
	.stabn 68,0,10,$LM3
	.set	noreorder
	.set	nomacro
	jal	g
	or	$4,$2,$4
	.set	macro
	.set	reorder

	lui	$3,%hi(x) # high
	li	$2,1			# 0x1
	ld	$31,0($sp)
	sw	$2,%lo(x)($3)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$LBE2:
	.end	f1
.stabs "f1:F19",36,0,10,f1
.stabs "dev:P1",64,0,10,4
.stabn 192,0,0,$LBB2
.stabs "d:r1",64,0,10,4
.stabn 192,0,0,$LBB3
.stabn 192,0,0,$LBB4
.stabn 192,0,0,$LBB5
.stabn 224,0,0,$LBE5
.stabn 224,0,0,$LBE4
.stabn 224,0,0,$LBE3
.stabs "d:r1",64,0,10,4
.stabn 192,0,0,$LBB6
.stabs "a:r1",64,0,9,2
.stabn 192,0,0,$LBB7
.stabs "b:r1",64,0,9,4
.stabn 192,0,0,$LBB8
.stabn 224,0,0,$LBE8
.stabn 224,0,0,$LBE7
.stabn 224,0,0,$LBE6
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-f1
	.p2align 3
	.globl	f3
$LM4:
	.stabn 68,0,12,$LM4
.stabs "sibcall-blocks.c",132,0,0,$Ltext0
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
$LBB9:
$LBB10:
$LBB11:
$LBE11:
$LBE10:
$LBB12:
$LBB13:
	subu	$sp,$sp,16
	move	$5,$4
	sd	$31,0($sp)
$LM5:
	.stabn 68,0,11,$LM5
	move	$3,$0
	.set	noreorder
	.set	nomacro
	blez	$5,$L15
	move	$4,$0
	.set	macro
	.set	reorder

	.p2align 3
$L14:
	addu	$4,$4,$3
	addu	$3,$3,1
	slt	$2,$3,$5
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L14
$L15:
$LBE13:
$LBE12:
$LM6:
	.stabn 68,0,12,$LM6
	jal	g
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$LBE9:
	.end	f3
.stabs "f3:F1",36,0,12,f3
.stabs "dev:P1",64,0,12,5
.stabn 192,0,0,$LBB9
.stabs "d:r1",64,0,12,5
.stabn 192,0,0,$LBB10
.stabn 192,0,0,$LBB11
.stabn 224,0,0,$LBE11
.stabn 224,0,0,$LBE10
.stabs "d:r1",64,0,12,5
.stabn 192,0,0,$LBB12
.stabs "s:r1",64,0,11,4
.stabs "i:r1",64,0,11,3
.stabn 192,0,0,$LBB13
.stabn 224,0,0,$LBE13
.stabn 224,0,0,$LBE12
.stabn 224,0,0,$LBE9
$Lscope1:
.stabs "",36,0,0,$Lscope1-f3
	.p2align 3
	.globl	f4
$LM7:
	.stabn 68,0,13,$LM7
.stabs "sibcall-blocks.c",132,0,0,$Ltext0
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
$LBB14:
$LBB15:
$LBB16:
$LBB17:
$LBE17:
$LBE16:
$LBE15:
$LBB18:
$LBB19:
$LBB20:
$LBE20:
$LBE19:
$LBE18:
$LM8:
	.stabn 68,0,9,$LM8
	sra	$2,$4,8
	subu	$sp,$sp,16
	andi	$4,$4,0xff
	sll	$2,$2,22
	sd	$31,0($sp)
$LM9:
	.stabn 68,0,13,$LM9
	.set	noreorder
	.set	nomacro
	jal	g
	or	$4,$2,$4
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

$LBE14:
	.end	f4
.stabs "f4:F1",36,0,13,f4
.stabs "dev:P1",64,0,13,4
.stabn 192,0,0,$LBB14
.stabs "d:r1",64,0,13,4
.stabn 192,0,0,$LBB15
.stabn 192,0,0,$LBB16
.stabn 192,0,0,$LBB17
.stabn 224,0,0,$LBE17
.stabn 224,0,0,$LBE16
.stabn 224,0,0,$LBE15
.stabs "d:r1",64,0,13,4
.stabn 192,0,0,$LBB18
.stabs "a:r1",64,0,9,2
.stabn 192,0,0,$LBB19
.stabs "b:r1",64,0,9,4
.stabn 192,0,0,$LBB20
.stabn 224,0,0,$LBE20
.stabn 224,0,0,$LBE19
.stabn 224,0,0,$LBE18
.stabn 224,0,0,$LBE14
$Lscope2:
.stabs "",36,0,0,$Lscope2-f4
	.p2align 3
	.globl	f5
$LM10:
	.stabn 68,0,14,$LM10
.stabs "sibcall-blocks.c",132,0,0,$Ltext0
	.ent	f5
f5:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
$LBB21:
$LBB22:
$LBB23:
$LBB24:
$LBE24:
$LBE23:
$LBE22:
$LBB25:
$LBB26:
$LBB27:
$LBE27:
$LBE26:
$LBE25:
$LBB28:
$LBB29:
$LBB30:
$LBE30:
$LBE29:
$LBE28:
$LBB31:
$LBB32:
$LBB33:
$LBE33:
$LBE32:
$LBE31:
	subu	$sp,$sp,48
	sd	$16,0($sp)
	move	$16,$4
	sd	$17,16($sp)
$LM11:
	.stabn 68,0,9,$LM11
	sra	$4,$16,8
	andi	$2,$16,0xff
	sll	$4,$4,22
$LM12:
	.stabn 68,0,14,$LM12
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	or	$4,$4,$2
	.set	macro
	.set	reorder

$LM13:
	.stabn 68,0,9,$LM13
	addu	$16,$16,1
$LM14:
	.stabn 68,0,14,$LM14
	move	$17,$2
$LM15:
	.stabn 68,0,9,$LM15
	sra	$4,$16,8
	andi	$16,$16,0xff
	sll	$4,$4,22
$LM16:
	.stabn 68,0,14,$LM16
	.set	noreorder
	.set	nomacro
	jal	g
	or	$4,$4,$16
	.set	macro
	.set	reorder

	addu	$2,$17,$2
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

$LBE21:
	.end	f5
.stabs "f5:F1",36,0,14,f5
.stabs "dev:P1",64,0,14,16
.stabn 192,0,0,$LBB21
.stabs "d:r1",64,0,14,16
.stabn 192,0,0,$LBB22
.stabn 192,0,0,$LBB23
.stabn 192,0,0,$LBB24
.stabn 224,0,0,$LBE24
.stabn 224,0,0,$LBE23
.stabn 224,0,0,$LBE22
.stabs "d:r1",64,0,14,16
.stabn 192,0,0,$LBB25
.stabs "a:r1",64,0,9,4
.stabn 192,0,0,$LBB26
.stabs "b:r1",64,0,9,2
.stabn 192,0,0,$LBB27
.stabn 224,0,0,$LBE27
.stabn 224,0,0,$LBE26
.stabn 224,0,0,$LBE25
.stabn 192,0,0,$LBB28
.stabn 192,0,0,$LBB29
.stabn 192,0,0,$LBB30
.stabn 224,0,0,$LBE30
.stabn 224,0,0,$LBE29
.stabn 224,0,0,$LBE28
.stabs "d:r1",64,0,14,16
.stabn 192,0,0,$LBB31
.stabs "a:r1",64,0,9,4
.stabn 192,0,0,$LBB32
.stabs "b:r1",64,0,9,16
.stabn 192,0,0,$LBB33
.stabn 224,0,0,$LBE33
.stabn 224,0,0,$LBE32
.stabn 224,0,0,$LBE31
.stabn 224,0,0,$LBE21
$Lscope3:
.stabs "",36,0,0,$Lscope3-f5
	.p2align 3
	.globl	f8
$LM17:
	.stabn 68,0,15,$LM17
.stabs "sibcall-blocks.c",132,0,0,$Ltext0
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$L20:
$LBB34:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L21
	sra	$2,$4,8
	.set	macro
	.set	reorder

$LBB35:
$LBB36:
$LBB37:
$LBE37:
$LBE36:
$LBE35:
$LBB38:
$LBB39:
$LBB40:
$LBE40:
$LBE39:
$LBE38:
$LM18:
	.stabn 68,0,9,$LM18
$LBB41:
$LBB42:
$LBB43:
$LBE43:
$LBE42:
$LBE41:
	andi	$3,$4,0xff
	sll	$2,$2,22
$LM19:
	.stabn 68,0,15,$LM19
	.set	noreorder
	.set	nomacro
	b	$L20
	or	$4,$2,$3
	.set	macro
	.set	reorder

	.p2align 2
$L21:
	j	$31
$LBE34:
	.end	f8
.stabs "f8:F19",36,0,15,f8
.stabs "d:P1",64,0,15,4
.stabn 192,0,0,$LBB34
.stabs "d:r1",64,0,15,4
.stabn 192,0,0,$LBB35
.stabs "a:r1",64,0,9,2
.stabn 192,0,0,$LBB36
.stabs "b:r1",64,0,9,3
.stabn 192,0,0,$LBB37
.stabn 224,0,0,$LBE37
.stabn 224,0,0,$LBE36
.stabn 224,0,0,$LBE35
.stabs "d:r1",64,0,15,4
.stabn 192,0,0,$LBB38
.stabn 192,0,0,$LBB39
.stabn 192,0,0,$LBB40
.stabn 224,0,0,$LBE40
.stabn 224,0,0,$LBE39
.stabn 224,0,0,$LBE38
.stabs "d:r1",64,0,15,4
.stabn 192,0,0,$LBB41
.stabn 192,0,0,$LBB42
.stabn 192,0,0,$LBB43
.stabn 224,0,0,$LBE43
.stabn 224,0,0,$LBE42
.stabn 224,0,0,$LBE41
.stabn 224,0,0,$LBE34
$Lscope4:
.stabs "",36,0,0,$Lscope4-f8
.stabs "x:G1",32,0,8,0

	.comm	x,4,4
