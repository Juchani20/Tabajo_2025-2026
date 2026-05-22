.data
# int numElem = 6;
numElem:        .word 6

# double vectD[numElem] = {-2.03, 10.33, 4.85, 0.0000000003, 750000.0, 9.022};
vectD:          .double -2.03, 10.33, 4.85, 0.0000000003, 750000.0, 9.022

# Mensaje de introducción basado en los comentarios del código
strIntro:       .asciiz "Ejemplo sencillo de uso de array: array doubles\n"

# Cadenas de texto para la impresión dentro del bucle
strVectAbre:    .asciiz "\nvectD["
strVectCierra:  .asciiz "] = "

# Cadena de texto final
strTermina:     .asciiz "\n\nTermina el programa\n"

  .text

main:

  # std::cout << "Ejemplo sencillo de uso de array: array floats\n" << std::endl;
  li $v0, 4
  la $a0, strIntro
  syscall

  # Cargamos indice i
  li $s1, 0
  # Cargamos tamaño del vector
  lw $s0, numElem

  # Cargamos la direccion del vector
  la $t0, vectD
  # CCargamos el peso de cada valor de doble precision
  li $t4, 8


inicio_for:
  # Bucle for, si i >= 5, se termina el bucle
  bge $s1, $s0, fin_programa

  # Calculamos el dezplazamiento
  mul $t1, $s1, $t4
  add $t1, $t1, $t0
  l.d $f4, 0($t1)

  # std::cout << "\nvectF[";
  li $v0, 4
  la $a0, strVectAbre
  syscall

  # std::cout << i;
  move $a0, $s1
  li $v0, 1
  syscall

  # std::cout << "] = ";
  li $v0, 4
  la $a0, strVectCierra
  syscall

  # std::cout << valor;
  mov.d $f12, $f4
  li $v0, 3
  syscall

  # Incremento de indice
  addi $s1, 1
  # Salto de linea
  j inicio_for


fin_programa:

  # std::cout << "\n\nTermina el programa\n" << std::endl;
  li $v0, 4
  la $a0, strTermina
  syscall

  # Termina el programa
  li $v0, 10
  syscall



