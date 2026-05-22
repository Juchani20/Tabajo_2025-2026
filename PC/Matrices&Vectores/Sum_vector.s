
# Autor: Joel Juchani Vargas
# Fecha: 2026-02-21

# Registros usasdos:
# contador -> $s0
# indice -> $s1
# elemento -> $t2

NumElem = 10
taW = 4

  .data
vec:  .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
resultado:  .asciiz "El resultado es: "
fin:  .asciiz "\nFin del programa"

  .text

main:

  # Inicializamos el resultado
  li $s0, 0
  # Inicializamos el indice 
  li $s1, 0

# Bucle for
for_bucle: 
  # Cuando el indice es igual al numero total de elemntos, termina
  beq $s1, NumElem, fin_bucle
  # Cargamos la direccion del vector
  la $t0, vec
  # Multiplicamos el indice por el tamaño de cada elemento (4 bytes)
  mul $t1, $s1, taW
  # Lo sumamos con la direccion del vector, para obtener la posición
  add $t1, $t1, $t0
  # Cargamos el elemento en $t2
  lw $t2 0($t1)

  # Sumamos el elemento
  add $s0, $s0, $t2
  # Incrementamos el indice 
  addi $s1, 1
  # Salto a for_bucle
  j for_bucle

fin_bucle:
  # Imprime el resultado
  li $v0, 4
  la $a0, resultado
  syscall
  # Imprimimos el valor
  move $a0, $s0
  li $v0, 1
  syscall

  # Imprime la salida del programa
  li $v0, 4
  la $a0, fin
  syscall
  # Finaliza el programa
  li $v0, 10
  syscall

