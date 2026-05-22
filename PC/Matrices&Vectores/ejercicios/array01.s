

.data

  intro:  .asciiz "Cambiamos un valor dentro del vector.\n"
  mens_vec:  .asciiz "\nEl vector nuevo es:\n"
  fin:  .asciiz "\n\nFin del programa\n"
  vec: .word 7, 2, 6, 8, 1, 9, 10, 3, 4, 5

  .text

main:

  # std::cout << "Cambiamos un valor dentro del vector." << std::endl;
  li $v0, 4
  la $a0, intro
  syscall

  # indice i = 0
  li $s0, 0
  # tamaño del vector
  li $s1, 10
  

inicio_for:
  # Bucle para sacar todos los valores dentro del vector
  bge $s0, $s1, final_for

  # Cargamos la direccion del vector en un registro
  la $t0, vec
  # Realizamos las operaciones necesarias para poder desplazarnos por el vector 
  li $t1, 4
  mul $t1, $s0, $t1
  add  $t1, $t1, $t0
  lw $t2, 0($t1)

  # Sacamos los valores dentro del vector
  move $a0, $t2
  li $v0, 1
  syscall
  # Se imprime un espacio ' '
  li $a0, 32
  li $v0, 11
  syscall

  # i++
  addi $s0, 1
  # salto 
  j inicio_for  


final_for:
  #std::cout << \nEl vector nuevo es: << std::endl;
  li $v0, 4
  la $a0, mens_vec
  syscall

  # Buscamos el indice para cambiar el valor
  li $t3, 3  # Indice 3

  # Cargamos la direccion del vector en un registro
  la $t0, vec
  # El valor nuevo sera 0
  li $t2, 0
  # Realizamos las operaciones necesarias para poder desplazarnos por el vector 
  li $t1, 4
  mul $t1, $t3, $t1
  add  $t1, $t1, $t0
  sw $t2, 0($t1)

  # indice i = 0
  li $s0, 0
  # tamaño del vector
  li $s1, 10

inicio_for_2:

  # Bucle para sacar todos los valores dentro del vector
  bge $s0, $s1, fin_programa

  # Cargamos la direccion del vector en un registro
  la $t0, vec
  # Realizamos las operaciones necesarias para poder desplazarnos por el vector 
  li $t1, 4
  mul $t1, $s0, $t1
  add  $t1, $t1, $t0
  lw $t2, 0($t1)

  # Sacamos los valores dentro del vector
  move $a0, $t2
  li $v0, 1
  syscall
  # Se imprime un espacio ' '
  li $a0, 32
  li $v0, 11
  syscall

  # i++
  addi $s0, 1
  # salto 
  j inicio_for_2


fin_programa:
# std::cout << "\nFin del programa " << std:endl;
li $v0, 4
la $a0, fin
syscall

# Finaliza el programa
li $v0, 10
syscall
