# Autor: Joel Juchani Vargas
# Fecha 2026-03-09

# #include <iostream>

# int main() {
#     int nota, suma = 0, cantidad = 0;
#     float media;
#     const float MIN_APROBADO = 5.0;

#     std::cout << "--- Calculadora de Promedio ---" << std::endl;
    
#     while (cantidad < 4) {
#         std::cout << "Introduzca nota " << cantidad + 1 << " (0-10): ";
#         std::cin >> nota;
        
#         if (nota >= 0 && nota <= 10) {
#             suma += nota;
#             cantidad++;
#         } else {
#             std::cout << "Nota no valida. Intente de nuevo." << std::endl;
#         }
#     }

#     media = (float)suma / (float)cantidad;
#     std::cout << "La media es: " << media << std::endl;

#     if (media >= MIN_APROBADO) {
#         std::cout << "Resultado: APROBADO" << std::endl;
#     } else {
#         std::cout << "Resultado: SUSPENSO" << std::endl;
#     }

#     return 0;
# }

  .data
# Cadenas de texto para la interfaz de usuario
str_tit:        .asciiz "--- Calculadora de Promedio ---\n"
str_nota_1:     .asciiz "Introduzca nota "
str_nota_2:     .asciiz " (0-10): "
str_err:        .asciiz "Nota no valida. Intente de nuevo.\n"
str_med:        .asciiz "La media es: "
str_apro:       .asciiz "\nResultado: APROBADO\n"
str_susp:       .asciiz "\nResultado: SUSPENSO\n"

# Constantes de punto flotante para la lógica
f_min_aprob:    .float 5.0              # Umbral mínimo para aprobar

# Registros Usados:
# nota -> $s1 
# suma -> $s2
# cantidad -> $s0
# media -> $f20

  .text

main:

  # std::cout << "--- Calculadora de Promedio ---" << std::endl;
  li $v0, 4
  la $a0, str_tit
  syscall

  # int cantidad = 1;
  li $s0, 0
  # int suma = 0;
  li $s2, 0

while:

  # $t4 = 4 
  li $t4, 4
  # while (cantidad < 4) {
  bge $s0, $t4, fin_while

  # std::cout << "Introduzca nota ";
  li $v0, 4
  la $a0, str_nota_1
  syscall

  # Operamos, cantidad + 1
  li $t1, 1  # $t1 = 1
  add $t1, $s0, $t1 # $t1 = $t1 + $s0

  # std::cout << cantidad + 1;
  move $a0, $t1
  li $v0, 1
  syscall
  # std::cout << " (0-10): ";
  li $v0, 4
  la $a0, str_nota_2
  syscall

  # std::cin >> nota;
  li $v0, 5
  syscall
  move $s1, $v0

if_1:
  li $t0, 0 # $t0 = 0
  li $t1, 10 # $t1 = 10
  
  # Si $s1 < 0, saltamos a la etiqueta error
  blt $s1, $t0, else_1
  # Si $s1 > 0, saltamos a la etiqueta error
  bgt $s1, $t1, else_1
  # suma += nota;
  add $s2, $s2, $s1
  # cantidad++;
  addi $s0, 1
  j while

else_1:
  # std::cout << "Nota no valida. Intente de nuevo." << std::endl;
  li $v0, 4
  la $a0, str_err
  syscall
  # Salto de etiqueta
  j while

fin_while:
  # (float)suma;
  mtc1 $s2, $f4
  cvt.s.w $f4, $f4
  # (float)cantidad
  mtc1 $s0, $f5
  cvt.s.w $f5, $f5

  # media = (float)suma / (float)cantidad;
  div.s $f20, $f4, $f5

  # std::cout << "La media es: ";
  li $v0, 4
  la $a0, str_med
  syscall

  # std::cout << media;
  mov.s $f12, $f20
  li $v0, 2
  syscall

  # std::cout << std::endl;
  li $a0, 10
  li $v0, 11
  syscall

if_2:

  l.s $f4, f_min_aprob # $f4 = 5.0
  # if (media >= MIN_APROBADO) 
  c.lt.s $f20, $f4 
  bc1t else_2

  # std::cout << "Resultado: APROBADO" << std::endl;
  li $v0, 4
  la $a0, str_apro
  syscall

  # Salto de etiqueta
  j fin_programa

else_2:
  # std::cout << "Resultado: SUSPENSO" << std::endl;
  li $v0, 4
  la $a0, str_susp
  syscall

fin_programa:
  li $v0, 10
  syscall