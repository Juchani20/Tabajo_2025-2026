  .data
# int numFil = 3;
numFil:         .word 3

# int numCol = 5;
numCol:         .word 5

# int mat[numFil][numCol] = { ... }
# Se guarda como un bloque contiguo en memoria, fila tras fila
mat:            .word 11, 12, 13, 14, 15
                .word 21, 22, 23, 24, 25
                .word 31, 32, 33, 34, 35

# Cadenas de texto para la impresión dentro de los bucles
strMatAbre:     .asciiz "\nmat["
strComa:        .asciiz ","
strMatCierra:   .asciiz "] = "

# Cadena de texto final
strTermina:     .asciiz "\nTermina el programa\n"


  .text

main:
  # Cargamos el indice i & j
  li $s1, 0
  li $s2, 0
  # Cargamos en num de filas y columnas
  lw $s3, numFil
  lw $s4, numCol

inicio_for_1:
  # Bucle que recorre las filas 
  bge $s1, $s3, fin_programa
  # Reinicio de j
  li $s2, 0

inicio_for_2:
  # Bucle que recorre las columnas
  bge $s2, $s4, final_for_2

  # Cargamos la direccion del vector
  la $t0, mat
  # cargamos el peso que tiene cada valor
  li $t4, 4

  # Calculamos el desplazamiento de la matriz 
  # Desplazamiento = (Fila_actual * Total_Columnas + Columna_actual) * Tamaño_del_dato
  mul $t3, $s1, $s4
  add $t3, $t3, $s2
  mul $t3, $t3, $t4

  add $t3, $t3, $t0
  lw $s0, 0($t3)

  # std::cout << "\nmat[";
  li $v0, 4
  la $a0, strMatAbre
  syscall
  
  # std::cout << f;
  move $a0, $s1
  li $v0, 1
  syscall

  # std::cout << ",";
  li $v0, 4
  la $a0, strComa
  syscall

  # std::cout << c;
  move $a0, $s2
  li $v0, 1
  syscall

  # std::cout << "] = ";
  li $v0, 4
  la $a0, strMatCierra
  syscall

  # std::cout << valor;
  move $a0, $s0
  li $v0, 1
  syscall

  # salto 
  addi $s2, 1
  j inicio_for_2


final_for_2:
  # salto
  addi $s1, 1
  j inicio_for_1


fin_programa:

  # std::cout << "\n\nTermina el programa\n" << std::endl;
  li $v0, 4
  la $a0, strTermina
  syscall

  # Termina el programa
  li $v0, 10
  syscall



