	.file	1 "loop-threshold.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	g
	.file	2 "loop-threshold.c"
	.ent	g
g:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$4
	sd	$17,16($sp)
	move	$18,$6
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,80($sp)
	move	$16,$0
	.set	noreorder
	.set	nomacro
	blez	$18,$L8
	sd	$20,64($sp)
	.set	macro
	.set	reorder

	li	$20,5			# 0x5
	.p2align 3
$L6:
	jal	f
	#.set	volatile
	sw	$20,0($19)
	#.set	novolatile
	sw	$16,0($17)
	sw	$16,4($17)
	sw	$16,8($17)
	sw	$16,12($17)
	sw	$16,16($17)
	sw	$16,20($17)
	sw	$16,24($17)
	sw	$16,28($17)
	sw	$16,32($17)
	sw	$16,36($17)
	sw	$16,40($17)
	sw	$16,44($17)
	sw	$16,48($17)
	sw	$16,52($17)
	sw	$16,56($17)
	sw	$16,60($17)
	sw	$16,64($17)
	sw	$16,68($17)
	sw	$16,72($17)
	sw	$16,76($17)
	sw	$16,80($17)
	sw	$16,84($17)
	sw	$16,88($17)
	sw	$16,92($17)
	sw	$16,96($17)
	sw	$16,100($17)
	sw	$16,104($17)
	sw	$16,108($17)
	sw	$16,112($17)
	sw	$16,116($17)
	sw	$16,120($17)
	sw	$16,124($17)
	sw	$16,128($17)
	sw	$16,132($17)
	sw	$16,136($17)
	sw	$16,140($17)
	sw	$16,144($17)
	sw	$16,148($17)
	sw	$16,152($17)
	sw	$16,156($17)
	sw	$16,160($17)
	sw	$16,164($17)
	sw	$16,168($17)
	sw	$16,172($17)
	sw	$16,176($17)
	sw	$16,180($17)
	sw	$16,184($17)
	sw	$16,188($17)
	sw	$16,192($17)
	sw	$16,196($17)
	sw	$16,200($17)
	sw	$16,204($17)
	sw	$16,208($17)
	sw	$16,212($17)
	sw	$16,216($17)
	sw	$16,220($17)
	sw	$16,224($17)
	sw	$16,228($17)
	addu	$16,$16,1
	slt	$2,$16,$18
	bne	$2,$0,$L6
$L8:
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

	.end	g
