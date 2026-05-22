
  .data
mensaje_introducion:      .asciiz "Programa para repasar las tablas de multiplicar.\n"
mensaje_entrada:      .asciiz "¿Qué tabla deseas repasar? Introduce un número (0 para salir): "
mensaje_salida:     .asciiz "Tu porcenaje de aciertos es del "
fin:             .asciiz "Termina el programa.\n"


  .text
main:
  # Mensaje introductorio:
  li $v0, 4
  la $a0, mensaje_introducion
  syscall
  valor_x:
  # Imprime el mensaje de entrada
  li $v0, 4
  la $a0, mensaje_entrada
  syscall
  # Permite la entrada de un valor entero
  li $v0, 5
  syscall
  move $s1, $v0
  # Comprueba que es valor 
  beq $s1, $zero, fin_programa
  # Numero de aciertos ($s0)
  li $s0, 0
  li $s2, 1
  li $s3, 10
  bucle_for:
    bgt $s2, $s3, salida_for
    # Salida del iterador i
    move $a0, $s2
    li $v0, 1
    syscall
    # Salida del caracter "x"
    li $a0, 'x'
    li $v0, 11
    syscall
    # Salida del valor n
    move $a0, $s1
    li $v0, 1
    syscall
    # Salida del caracter "?"
    li $a0, '?'
    li $v0, 11
    syscall
    # Salida del caracter " "
    li $a0, ' '
    li $v0, 11
    syscall
    # Entrada del usuario
    li $v0, 5
    syscall
    move $t0, $v0
    mul $t1, $s2, $s1
    beq $t0, $t1, contador
    addi $s2, 1
    j bucle_for
    contador:
      addi $s0, 1
      addi $s2, 1
      j bucle_for
  salida_for:
    li $t0, 10
    mul $s0, $s0, $t0
    # Mensaje de salida
    li $v0, 4
    la $a0, mensaje_salida
    syscall
    move $a0, $s0
    li $v0, 1
    syscall
    # Salida del caracter "%"
    li $a0, '%'
    li $v0, 11
    syscall
    # Salida del caracter "\n"
    li $a0, '\n'
    li $v0, 11
    syscall
    # Salida del caracter "\n"
    li $a0, '\n'
    li $v0, 11
    syscall
    j valor_x
  fin_programa:
    # Mensaje de salida
    li $v0, 4
    la $a0, fin
    syscall
    li $v0, 10
    syscall