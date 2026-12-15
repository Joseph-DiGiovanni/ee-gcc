	.file	1 "live-range-gdb.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "live-range-gdb.i",100,0,0,$Ltext0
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
	.globl	scan
.stabs "live-range-gdb.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,10,$LM1
.stabs "live-range-gdb.c",132,0,0,$Ltext0
	.ent	scan
scan:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
$LBB2:
	subu	$sp,$sp,80
	move	$2,$4
	sd	$18,32($sp)
	sd	$17,16($sp)
$LM2:
	.stabn 68,0,11,$LM2
	li	$18,-1			# 0xffffffffffffffff
$LM3:
	.stabn 68,0,10,$LM3
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,64($sp)
$LM4:
	.stabn 68,0,13,$LM4
	move	$16,$0
$LM5:
	.stabn 68,0,10,$LM5
$LM6:
	.stabn 68,0,13,$LM6
	.set	noreorder
	.set	nomacro
	blez	$17,$L14
	sd	$19,48($sp)
	.set	macro
	.set	reorder

$LR0:
.stabs "#1=",68,0,0,$LR0
	lui	$9,%hi(hits) # high
	move	$4,$16
	lw	$3,%lo(hits)($9)
	move	$7,$18
	move	$8,$2
	.p2align 3
$L6:
$LM7:
	.stabn 68,0,14,$LM7
	lw	$2,0($8)
	#nop
	.set	noreorder
	.set	nomacro
	bnel	$2,$6,$L17
	addu	$4,$4,1
	.set	macro
	.set	reorder

$LM8:
	.stabn 68,0,16,$LM8
	move	$7,$4
$LM9:
	.stabn 68,0,17,$LM9
	addu	$3,$3,1
$LM10:
	.stabn 68,0,13,$LM10
	addu	$4,$4,1
$L17:
	slt	$2,$4,$5
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L6
	addu	$8,$8,4
	.set	macro
	.set	reorder

$LR1:
.stabs "#2=",68,0,0,$LR1
	sw	$3,%lo(hits)($9)
	move	$17,$5
	move	$18,$7
$L14:
$LM11:
	.stabn 68,0,19,$LM11
	.set	noreorder
	.set	nomacro
	blez	$17,$L15
	move	$16,$0
	.set	macro
	.set	reorder

	lui	$19,%hi(v) # high
	.p2align 3
$L12:
$LM12:
	.stabn 68,0,20,$LM12
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$4,$18,$16
	.set	macro
	.set	reorder

	andi	$4,$16,0x1f
	addiu	$3,$19,%lo(v) # low
	sll	$4,$4,2
$LM13:
	.stabn 68,0,19,$LM13
	addu	$16,$16,1
$LM14:
	.stabn 68,0,20,$LM14
	addu	$4,$4,$3
$LM15:
	.stabn 68,0,19,$LM15
	slt	$5,$16,$17
$LM16:
	.stabn 68,0,20,$LM16
	lw	$3,0($4)
	#nop
	addu	$3,$3,$2
$LM17:
	.stabn 68,0,19,$LM17
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L12
	sw	$3,0($4)
	.set	macro
	.set	reorder

$L15:
$LM18:
	.stabn 68,0,21,$LM18
	move	$2,$18
	ld	$31,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

$LM19:
	.stabn 68,0,22,$LM19
$LBE2:
	.end	scan
.stabs "scan:F1",36,0,10,scan
.stabs "p:P20=*1",64,0,9,2
.stabs "#3=n:P1",64,0,9,17
.stabs "#4=key:P1",64,0,9,6
.stabs "#5=i:r1",64,0,11,16
.stabs "#5:r1;l(#1,#2)",64,0,0,4
.stabs "#6=found:r1",64,0,11,18
.stabs "#6:r1;l(#1,#2)",64,0,0,7
.stabn 192,0,0,$LBB2
.stabn 224,0,0,$LBE2
.stabs "#3:r1;l(#1,#2)",64,0,0,5
.stabs "#4:r1;l(#1,#2)",64,0,0,6
$Lscope0:
.stabs "",36,0,0,$Lscope0-scan
	.p2align 3
	.globl	count
$LM20:
	.stabn 68,0,26,$LM20
.stabs "live-range-gdb.c",132,0,0,$Ltext0
	.ent	count
count:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
$LM21:
	.stabn 68,0,27,$LM21
$LBB3:
$LM22:
	.stabn 68,0,30,$LM22
$LBB4:
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$17,16($sp)
	sll	$18,$4,1
	sd	$16,0($sp)
$LM23:
	.stabn 68,0,32,$LM23
	move	$17,$0
$LM24:
	.stabn 68,0,30,$LM24
	sd	$31,48($sp)
$LM25:
	.stabn 68,0,32,$LM25
	.set	noreorder
	.set	nomacro
	blez	$18,$L24
	move	$16,$0
	.set	macro
	.set	reorder

$LR2:
.stabs "#7=",68,0,0,$LR2
	.p2align 3
$L22:
$LM26:
	.stabn 68,0,33,$LM26
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

$LM27:
	.stabn 68,0,32,$LM27
	addu	$16,$16,1
$LM28:
	.stabn 68,0,33,$LM28
	addu	$17,$17,$2
$LM29:
	.stabn 68,0,32,$LM29
	slt	$2,$16,$18
	bne	$2,$0,$L22
$LR3:
.stabs "#8=",68,0,0,$LR3
$L24:
$LM30:
	.stabn 68,0,34,$LM30
$LBE4:
$LM31:
	.stabn 68,0,35,$LM31
	move	$2,$17
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

$LM32:
	.stabn 68,0,36,$LM32
$LBE3:
	.end	count
.stabs "count:F1",36,0,26,count
.stabs "n:P1",64,0,25,4
.stabs "#9=i:r1",64,0,27,16
.stabs "#9:r1;l(#7,#8)",64,0,0,16
.stabs "#10=c:r1",64,0,27,17
.stabs "#10:r1;l(#7,#8)",64,0,0,17
.stabn 192,0,0,$LBB3
.stabs "#11=lim:r1",64,0,30,18
.stabs "#11:r1;l(#7,#8)",64,0,0,18
.stabn 192,0,0,$LBB4
.stabn 224,0,0,$LBE4
.stabn 224,0,0,$LBE3
$Lscope1:
.stabs "",36,0,0,$Lscope1-count
.stabs "hits:S1",40,0,5,hits
	.section	.bss
hits:
	.align	2
	.space	4
	.previous
.stabs "v:G21=ar1;0;31;1",32,0,6,0

	.comm	v,128,8
