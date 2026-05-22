.data
numA:   .word 3     # 3 al cuadrado es 9
numB:   .word 4     # 4 al cuadrado es 16 (Total esperado: 25)
strRes: .asciiz "La suma de los cuadrados es: "

.text
main:

  lw $a1, numA
  lw $a2, numB

  jal suma_cuadrado

  move $t0, $v0 

  li $v0, 4
  la $a0, strRes
  syscall

  move $a0, $t0
  li $v0, 1
  syscall

  li $v0, 10
  syscall


suma_cuadrado:

  addi $sp, $sp, -8
  sw $s0, 4($sp)
  sw $ra, 0($sp)

  move $a0, $a1 
  jal cuadrado
  addi $s0, $v0, 0

  move $a0, $a2
  jal cuadrado
  add $s0, $v0, $s0

  move $v0, $s0

  lw $ra, 0($sp)
  lw $s0, 4($sp)
  addi $sp, $sp, 8

  jr $ra


cuadrado:
  mul $v0, $a0, $a0
  jr $ra
