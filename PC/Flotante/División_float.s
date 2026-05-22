
# Autor: Joel Juchani Vargas
# Fecha 2026-03-04

# #include<iostream>
# int main() {
#   float num, den;
#   std::cout << "Introduce el dividendo:\n";
#   std::cin >> num;

#   std::cout << "Introduce el divisor:\n";
#   std::cin >> den;
  
#   if (den == 0) {
#     std::cerr << "Error. El dividendo no puede ser 0\n";
#     std::cout << "Fin del programa" << std::endl;
#     return 1;
#   }

#   float resultado = num / den;
#   std::cout << "El resultado de " << num << "/" << den << " = " << resultado;

#   std::cout << "\n\nFin del programa\n";

#   return 0;
# }

# Registros usados:
# $f21 -> num
# $f22 -> den
# $f20 -> resultado

  .data

str_num:  .asciiz "Introduce el dividendo:\n"
str_den:  .asciiz "Introduce el divisor:\n"
str_error:  .asciiz "Error. El dividendo no puede ser 0\n" 
str_resultado:  .asciiz "El resultado de "
str_fin:  .asciiz "\n\nFin del programa\n"

const_cero:  .float 0.0

  .text

main:
  # std::cout << "Introduce el dividendo:\n";
  li $v0, 4
  la $a0, str_num
  syscall
  # std::cin >> num;
  li $v0, 6
  syscall
  mov.s $f21, $f0

  # std::cout << "Introduce el divisor:\n";
  li $v0, 4
  la $a0, str_den
  syscall
  # std::cin >> den;
  li $v0, 6
  syscall
  mov.s $f22, $f0

  # Si $f22 == 0, entonces salta a la etiqueta error
  l.s $f4, const_cero 
  c.eq.s $f22 $f4
  bc1t error

# float resultado = num / den;
calculo:
  div.s $f20, $f21, $f22
  
  # std::cout << "El resultado de ";
  li $v0, 4
  la $a0, str_resultado
  syscall
  # std::cout << num;
  cvt.w.s $f21, $f21 
  mfc1 $t1, $f21
  move $a0, $t1
  li $v0, 1
  syscall
  # std::cout << "/";
  li $a0, '/'
  li $v0, 11
  syscall
  # std::cout << den;
  cvt.w.s $f22, $f22
  mfc1 $t2, $f22
  move $a0, $t2
  li $v0, 1
  syscall
  # std::cout << "=";
  li $a0, '='
  li $v0, 11
  syscall
  # std::cout << resultado;
  mov.s $f12, $f20
  li $v0, 2
  syscall
  j fin_programa
  
error:
  # std::cerr << "Error. El dividendo no puede ser 0\n";
  li $v0, 4
  la $a0, str_error
  syscall

fin_programa:
  # std::cout << "\n\nFin del programa\n";
  li $v0, 4
  la $a0, str_fin
  syscall
  # Finaliza el programa
  li $v0, 10
  syscall



