.data
# Matriz cuadrada de 3x3 (N = 3).
# En memoria se guarda plana: [Fila 0] [Fila 1] [Fila 2]
matriz:     .word 1, 2, 3   # Fila 0
            .word 4, 5, 6   # Fila 1
            .word 7, 8, 9   # Fila 2

# Dimensión de la matriz (N = 3, es decir, 3 filas y 3 columnas)
dimension:  .word 3

# Mensaje para mostrar en la consola
msg_res:    .asciiz "La suma de la diagonal principal es: "


  .text

main:

  # Cargamos la direccion de memoria de la matriz
  la $t0, matriz

  # Cargamos la dimencion de la matriz y el tamaño de cada valor
  lw $t2, dimension
  li $t4, 4

  # Inicializamos el contenedor donde se sumara los valores de la diagonal
  li $s0, 0

  # i = 0
  li $t1, 0

for_1:
  # Si $t1 >=  $t2, hemos recorrido todas las filas
  bge $t1, $t2, fin_for_1

  # j =0
  li $t3, 0


for_2:

  # Si $t3 >=  $t2, hemos recorrido todas las columnas de una fila
  bge $t3, $t2, fin_for_2


if:

  bne $t1, $t3, siguiente
  # Calculamos el desplazamiento para movernos dentro de la matriz
  mul $t5, $t1, $t2
  add $t5, $t5, $t3
  mul $t5, $t5, $t4
  add $t5, $t5, $t0
  lw $t5, 0($t5)

  # La suma de valores que se situan en la diagonal
  add $s0, $s0, $t5


siguiente:

  # Incremento y salto
  addi $t3, 1
  j for_2


fin_for_2:

  # Salto e incremento
  addi $t1, 1
  j for_1


fin_for_1:

  # std::cout << "La suma de la diagonal principal es: \n"
  li $v0, 4
  la $a0, msg_res
  syscall

  # std::cout << suma;
  move $a0, $s0
  li $v0, 1
  syscall

  # Termina el programa
  li $v0, 10
  syscall



