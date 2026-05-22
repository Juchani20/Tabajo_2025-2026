
  .data
strValor:      .asciiz "Ingrese un valor de doble precisión: "
stdError:      .asciiz "Error. el numero deber ser mayor a 0"
stdResultado:  .asciiz "El resultado es: "
stdFin:       .asciiz "Fin del Programa"
precision:    .double 0.00005
const1:       .double 1.0
const2:       .double 0.0
const3:       .double 2.0

  .text
main:

inicio:
  # Cargamos las constantes
  l.d $f24, const2
  l.d $f26, const1
  l.d $f28, const3
  # Imprime "Ingrese un valor de doble precisión: "
  li $v0, 4
  la $a0, strValor
  syscall
  # Entrada del valor
  li $v0, 7
  syscall
  mov.d $f20, $f0
  # Bucle que divide entre 2 hasta que sea menor que 5*10^(-5)
  ldc1 $f22, precision 
Bucle: 
  c.lt.d $f22, $f20
  bc1f resultado
  # Contador
  add.d $f24, $f24, $f26
  # Dividimos
  div.d $f20, $f20, $f28
  j Bucle


resultado:
  # Imprimir "El resultado es: "
  li $v0, 4
  la $a0, stdResultado
  syscall
  # Imprime el resultado
  mov.d $f12, $f24
  li $v0, 3
  syscall
  
finPrograma:
#Salto de linea
  li $a0, '\n'
  li $v0, 11
  syscall
  # Mensaje "Fin del Programa"
  li $v0, 4
  la $a0, stdFin
  syscall
  # Finaliza el programa
  li $v0, 10
  syscall





  



