# Autor: Joel Juchani Vargas
# Fecha: 2026-03-07
#
# /*
# Introducir dos números enteros por consola. Mostrar los números del rango que va
# desde el menor al mayor con paso 1, normalizados como flotantes entre cero y uno.
# Por ejemplo, si se introduce 0 y 5 deberá producir 0, 0.2, 0.4, 0.6, 0.8, 1.
# */

# #include<iostream>
# #include <iomanip>

# int main(void) {
#     int min,max,distancia;
#     float normalizado;
#     std::cout << std::fixed << std::setprecision(8);  // Ignorar

#     std::cout << "Normalizar un rango de enteros a flotantes entre 0 y 1."
#             << "\nIntroduzca los limites del rango [min,max].\n";
#     do {
#         std::cout << "Introduzca limite inferior del rango (min): ";
#         std::cin >> min;
#         std::cout << "Introduzca limite superior del rango (max): ";
#         std::cin >> max;
#         if (max <= min)
#             std::cout << "Error. min tiene que ser menor estrictamente que max.\n";
#     } while (max <= min);
#     int i;
#     for (i = min ; i <= max ; i++) {
#         normalizado = float((i - min)) / float((max - min));
#         std::cout << "Normalizado(" << i << ") = " << normalizado << std::endl;
#     }
#     std::cout << "\nFIN DEL PROGRAMA.\n";
# }

 .data 
titulo: .ascii  "Normalizar un rango de enteros a flotantes entre 0 y 1."
        .asciiz "\nIntroduzca los limites del rango [min,max].\n"
cadmin: .asciiz "Introduzca limite inferior del rango (min): "
cadmax: .asciiz "Introduzca limite superior del rango (max): "
caderr: .asciiz "Error. min tiene que ser menor estrictamente que max.\n"
cadfin: .asciiz "\nFIN DEL PROGRAMA.\n"
cadnor: .asciiz "Normalizado("
cadigu: .asciiz ") = "

# Registros usados: 
# $s1 -> min
# $s2 -> max
# Nomalizado -> $f20
# $s0 -> $i

  .text

main:
  # std::cout << "Normalizar un rango de enteros a flotantes entre 0 y 1. \nIntroduzca los limites del rango [min,max].\n";
  li $v0, 4
  la $a0, titulo
  syscall


while:
# std::cout << "Introduzca limite inferior del rango (min): ";
li $v0, 4
la $a0, cadmin
syscall

# std::cin >> min;
li $v0, 5
syscall
move $s1, $v0

# std::cout << "Introduzca limite superior del rango (max): ";
li $v0, 4
la $a0, cadmax
syscall

# std::cin >> max;
li $v0, 5
syscall
move $s2, $v0

# if (max <= min)
ble $s2, $s1, error

# Sino se cumple el while (max <= min), sales del while
j fin_while

error:
  # std::cout << "Error. min tiene que ser menor estrictamente que max.\n";
  li $v0, 4
  la $a0, caderr
  syscall

  j while

fin_while:
  # int i = min;
  move $s0, $s1

for:
  # El bucle for termina cuando  $s0 > $s2
  bgt $s0, $s2, fin_for
  # i - min 
  sub $t1, $s0, $s1
  # max - min
  sub $t2, $s2, $s1

  # Convertimos los enteros($t1, $t2) en flotantes
  # $t1 -> $f4
  mtc1 $t1, $f4
  cvt.s.w $f4, $f4
  # $t2 -> $f5
  mtc1 $t2, $f5
  cvt.s.w $f5, $f5

  # normalizado = float((i - min)) / float((max - min));
  div.s $f20, $f4, $f5 

  # std::cout << "Normalizado(";
  li $v0, 4
  la $a0, cadnor
  syscall 

  # std::cout << i;
  move $a0, $s0
  li $v0, 1
  syscall

  # std::cout << ") = ";
  li $v0, 4
  la $a0, cadigu
  syscall

  # std::cout << normalizado;
  mov.s $f12, $f20
  li $v0, 2
  syscall

# std::cout << std::endl;
  li $a0, 10
  li $v0, 11
  syscall

# i++
addi $s0, $s0, 1
j for

fin_for:
  # std::cout << "\nFIN DEL PROGRAMA.\n";
  li $v0, 4
  la $a0, cadfin
  syscall

  # Finaliza el programa
  li $v0, 10
  syscall















