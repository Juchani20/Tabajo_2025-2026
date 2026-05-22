.data
# int numElem = 5;
numElem:        .word 5

# float vectF[numElem] = {1.1, 2.2, 3.3, 4.4, 5.5};
vectF:          .float 1.1, 2.2, 3.3, 4.4, 5.5

# Mensaje de introducción basado en los comentarios del código
strIntro:       .asciiz "Ejemplo sencillo de uso de array: array floats\n"

# Cadenas de texto para la impresión dentro del bucle
strVectAbre:    .asciiz "\nvectF["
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
  la $t0, vectF
  # CCargamos el peso de cada valor
  li $t4, 4


inicio_for:
  # Bucle for, si i >= 5, se termina el bucle
  bge $s1, $s0, fin_programa

  # Calculamos el dezplazamiento
  mul $t1, $s1, $t4
  add $t1, $t1, $t0
  l.s $f4, 0($t1)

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
  mov.s $f12, $f4
  li $v0, 2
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



