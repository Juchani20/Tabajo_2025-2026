.data
  vector: .word   -1, 1, 3, 4, -2, 8, 10, 12, 6, -6
  dim:    .word   10

  .text

minvect:
  move $t0, $a0
  addi $t1,$a1,-1
  lw $v0, 0($t0)

loop:
  ble $t1, $zero, fin_loop
  addi $t0,4
  lw $t2, 0($t0)
  bge $t2, $v0, next
  move $v0, $t2

next:
  addi $t1, -1
  j loop

fin_loop:
  jr $ra

main:

  la $a0, vector
  lw $a1, dim
  jal minvect

  move $a0, $v0
  li $v0, 1
  syscall

  li $v0, 10
  syscall


