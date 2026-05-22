# Nombre: Joel Juchani Vargas
# Fecha: 2026-03-04

# #include<iostream>
# #include<cmath>

# int main() {
#   float rad;
#   std::cout << "Introduce el radio:\n";
#   std::cin >> rad;

#   float resultado = M_PI * rad * rad;

#   std::cout << "El radio del circulo es: " << resultado;
#   std::cout << "\n\nFin de programa" << std::endl;

#   return 0;
# }

# Registros usados:
# $f21 -> resultado
# $f4 -> rad
# $f5 -> PI

  .data

str_radio:  .asciiz "Introduce el radio:\n"
str_resultado:  .asciiz "El radio del circulo es: "
str_fin:  .asciiz "\n\nFin de programa"

float_pi:  .float 3.14159

  .text

main:
  # std::cout << "Introduce el radio:\n";
  li $v0, 4
  la $a0, str_radio
  syscall
  # std::cin >> rad;
  li $v0, 6
  syscall
  mov.s $f4, $f0

  # Si es double precisión:
  # li $v0, 7
  # syscall
  # mov.d $f4, $f0

  #  $f5 = M_PI
  l.s $f5, float_pi # l.d $f6, float_pi
  # $f4 = rad * rad  
  mul.s $f4, $f4, $f4 # mul.d $f4, $f4, $f4
  # $f20 = $f4 * $f5
  mul.s $f20, $f4, $f5 # mul.d $f20, $f4, $f6

  # std::cout << "El era del circulo es: ";
  li $v0, 4
  la $a0, str_resultado
  syscall
  # std::cout << resultado;
  mov.s $f12, $f20
  li $v0, 2
  syscall

  # Si fuera ddouble precision:
  # mov.d $f12, $f20
  # li $v0, 3
  # syscall

fin_programa:
  #  std::cout << "\n\nFin de programa" << std::endl;
  li $v0, 4
  la $a0, str_fin
  syscall
  
  # Finaliza el programa
  li $v0, 10
  syscall










