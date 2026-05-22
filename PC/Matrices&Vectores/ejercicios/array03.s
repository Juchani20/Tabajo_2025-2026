
  .data
# Arreglo de 10 enteros: int vect[N] = {7, 2, 6, 8, 1, 9, 10, 3, 4, 5};
vect:           .word 7, 2, 6, 8, 1, 9, 10, 3, 4, 5

# Cadenas de texto para la impresión dentro del bucle
strIntro:       .asciiz "El programa saca por pantalla los valores que estan dentro del vector"
strVectAbre:    .asciiz "\nvect["
strVectCierra:  .asciiz "] = "

# Cadena de texto final
strTermina:     .asciiz "\nTermina el programa\n"

  .text

main:

  # cout << "El programa saca por pantalla los valores que estan dentro del vector" << std::endl;
  li $v0, 4
  la $a0, strIntro
  syscall

  # indice i
  li $s1, 0
  # Tamaño del vector
  li $s0, 10
  
  # Cargamos la dirrecion del vector
  la $t0, vect
  # Tamaño de almacenamiento tipo entero
  li $t2, 4

inicio_for:
  # Cuando i <= 10, salta fuera del bucle for
  bge $s1, $s0, fin_programa

  # Calculamos el desplazamiento
  mul $t1, $s1, $t2
  add $t1, $t1, $t0
  lw $t3, 0($t1)

  # std::cout << "\nvect[" << std::endl;
  li $v0, 4
  la $a0, strVectAbre
  syscall

  # Imprimimos el indice($s0)
  move $a0, $s1
  li $v0, 1
  syscall

  # std::cout << "] = " << std::endl;
  li $v0, 4
  la $a0, strVectCierra
  syscall

  # Imprimimos el valor del vector
  move $a0, $t3
  li $v0, 1
  syscall

  # Incremento de indice i
  addi $s1, 1
  # Salto a inicio_for
  j inicio_for


fin_programa:


# std::cout << "\nTermina el programa\n" << std::endl;
li $v0, 4
la $a0, strTermina
syscall

# Finaliza el programa
li $v0, 10
syscall

  






