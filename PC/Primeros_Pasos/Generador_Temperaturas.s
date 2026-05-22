# Autor: Joel Juchani Vargas
# Fecha: 2026-03-09

# #include <iostream>

# int main() {
#     float celsius, fahrenheit;
#     int inicio, fin;
#     const float UMBRAL_PELIGRO = 100.0; # Grados Fahrenheit

#     std::cout << "--- Generador de Tabla de Temperaturas ---" << std::endl;
    
#     # Validación de rango
#     do {
#         std::cout << "Celsius inicial: ";
#         std::cin >> inicio;
#         std::cout << "Celsius final: ";
#         std::cin >> fin;
#         if (inicio > fin) std::cout << "Error: El inicio debe ser <= al fin." << std::endl;
#     } while (inicio > fin);

#     for (int i = inicio; i <= fin; i++) {
#         # Fórmula: F = (C * 9/5) + 32
#         celsius = (float)i;
#         fahrenheit = (celsius * 1.8) + 32.0;

#         std::cout << i << " C -> " << fahrenheit << " F";

#         # Lógica de alerta
#         if (fahrenheit > UMBRAL_PELIGRO) {
#             std::cout << " [ALERTA: PELIGRO DE CALOR]";
#         }
#         std::cout << std::endl;
#     }
#     std::cout << "Proceso finalizado." << std::endl;
#     return 0;
# }

# Registros usados:
# inicio -> $s1
# fin -> $s2
# fahrenheit -> $f20

  .data
str_intro:  .asciiz "--- Generador de Tabla de Temperaturas ---\n"
str_inicio:  .asciiz "Celsius inicial: "
str_final:  .asciiz "Celsius final: "
str_error:  .asciiz "Error: El inicio debe ser <= al fin.\n" 
str_C:  .asciiz " C -> "
str_F:  .asciiz " F\n"
str_peligro:  .asciiz " [ALERTA: PELIGRO DE CALOR]"
str_fin:  .asciiz "\nProceso finalizado.\n"

const_1:  .float 1.8
const_2:  .float 32.0
const_3:  .float 100.0


  .text

main:
  # std::cout << "--- Generador de Tabla de Temperaturas ---" << std::endl;
  li $v0, 4
  la $a0, str_intro
  syscall

while:

  # std::cout << "Celsius inicial: ";
  li $v0, 4
  la $a0, str_inicio
  syscall

  # std::cin >> inicio;
  li $v0, 5
  syscall
  move $s1, $v0

  # std::cout << "Celsius final: ";
  li $v0, 4
  la $a0, str_final
  syscall

  # std::cin >> fin;
  li $v0, 5
  syscall
  move $s2, $v0

  # while(inicio > fin)
  bgt $s1, $s2, while


for:
  # El bucle termina cuando $s1(i) > $s2(fin)
  bgt $s1, $s2, fin_programa

  # Celsius = (float)i
  mtc1 $s1, $f4
  cvt.s.w $f4, $f4

  # fahrenheit = (celsius * 1.8) + 32.0;
  l.s $f5, const_1  # $f5 = 1.8
  l.s $f6, const_2  # $f6 = 32.0
  # $f4 = $f4 * $f5
  mul.s $f4, $f4, $f5
  # $f20 = $f4 + $f6
  add.s $f20, $f4, $f6

  # std::cout << i;
  move $a0, $s1
  li $v0, 1
  syscall
  # std::cout << " C -> ";
  li $v0, 4
  la $a0, str_C
  syscall
  #  std::cout << fahrenheit;
  mov.s $f12, $f20
  li $v0, 2
  syscall
  #  std::cout << " F";
  li $v0, 4
  la $a0, str_F
  syscall

  # Cargamos 100.0 = $f4 
  l.s $f4, const_3
  # Si $f20 <= $f4, se termina el programa
  c.le.s $f20, $f4
  bc1t salto

  # std::cout << " [ALERTA: PELIGRO DE CALOR]";
  li $v0, 4
  la $a0, str_peligro
  syscall

salto:
  # i++
  addi $s1, 1
  j for

fin_programa:
  # std::cout << "Proceso finalizado." << std::endl;
  li $v0, 4
  la $a0, str_fin
  syscall

  # return 0;
  li $v0, 10
  syscall






















