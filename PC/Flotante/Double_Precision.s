
# Autor: Joel Juchani Vargas
# Fecha: 2026-02-14

  .data

str_double:  .asciiz "Ingrese un valor de tipo double: "
str_error:  .asciiz "Error: el valor debe ser positipo. Intente nuevamente.\n"
str_result:  .asciiz "El numero de veces es: "
str_final:  .asciiz "\nFin del programa.\n"

double_cero:  .double 0.0
double_dos:  .double 2.0
limitite:  .double 0.00005
incremento: .double 1.0

  .text

main:
  
entrada_double:
  # Imprimir mensaje de entrada de valor tipo double 
  li $v0, 4
  la $a0, str_double
  syscall
  # Leer el valor double
  li $v0, 7
  syscall
  mov.d $f22, $f0 # Guardar el valor ingresado en $f20

  # Verificamos que es mayor a 0
  l.d $f4, double_cero
  c.lt.d $f22, $f4
  bc1t error_salida

  l.d $f20, double_cero # Inicializamos el contador en 0
  # Bucle para dividir el número entre 2 hasta que sea menor a 0.00005
bucle_division:
  # Verificar si el número es menor a 0.00005
  l.d $f6, limitite # Inicializamos el límite
  c.le.d $f22, $f6
  bc1t resultado
  # Dividir el número entre 2
  l.d $f4, double_dos # Inicializamos el valor 2
  div.d $f22, $f22, $f4
  # Incrementar el contador
  l.d $f8, incremento  # Cargar el valor de incremento (1.0) en $f6
  add.d $f20, $f20, $f8
  j bucle_division

error_salida:
  # Imprimir mensaje de error
  li $v0, 4
  la $a0, str_error
  syscall
  j entrada_double

resultado:
  # Imprimir el resultado
  li $v0, 4
  la $a0, str_result
  syscall
  # Imprimir el contador
  mov.d $f12, $f20
  li $v0, 3
  syscall

fin_programa:
  # Imprimir final del programa
  li $v0, 4
  la $a0, str_final
  syscall
  # Salir del programa
  li $v0, 10
  syscall




