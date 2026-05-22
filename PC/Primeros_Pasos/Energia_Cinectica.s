# Autor: Joel Juchani Vargas
# Fecha: 2026-03-10

# #include <iostream>

# int main() {
#     int masa_i, vel_i;
#     double masa, vel, energia;
#     const double LIMITE = 500.0;

#     std::cout << "--- Calculador de Energia Cinectica (Double) ---" << std::endl;
    
#     std::cout << "Introduzca masa (kg): ";
#     std::cin >> masa_i;
#     std::cout << "Introduzca velocidad (m/s): ";
#     std::cin >> vel_i;

#     # Conversion y calculo: Ec = 0.5 * masa * vel * vel
#     masa = (double)masa_i;
#     vel = (double)vel_i;
#     energia = 0.5 * masa * vel * vel;

#     std::cout << "Energia calculada: " << energia << " Julios" << std::endl;

#     if (energia > LIMITE) {
#         std::cout << "ALERTA: Energia cinetica elevada." << std::endl;
#     }

#     return 0;
# }

  .data
str_tit:    .asciiz "--- Calculador de Energia Cinectica (Double) ---\n"
str_m:      .asciiz "Introduzca masa (kg): "
str_v:      .asciiz "Introduzca velocidad (m/s): "
str_res:    .asciiz "Energia calculada: "
str_uni:    .asciiz " Julios\n"
str_warn:   .asciiz "ALERTA: Energia cinetica elevada.\n"

# Constantes en doble precision
d_cero_cinco: .double 0.5
d_limite:     .double 500.0

  .text
# TABLA DE ASIGNACIÓN DE REGISTROS:
# masa_i     -> $s1 (int)  -> $f4 (double) [cite: 22]
# vel_i      -> $s2 (int)  -> $f6 (double) [cite: 22]
# energia    -> $f20 (double) [cite: 21]
# constante  -> $f8 (0.5 double), $f4 (límite double) [cite: 21]

main:
  # std::cout << "--- Calculador de Energia Cinectica (Double) ---" << std::endl;
  li $v0, 4
  la $a0, str_tit
  syscall

  # std::cout << "Introduzca masa (kg): ";
  li $v0, 4
  la $a0, str_m
  syscall

  # std::cin >> masa_i;
  li $v0, 5
  syscall
  move $s1, $v0

  # std::cout << "Introduzca velocidad (m/s): ";
  li $v0, 4
  la $a0, str_v
  syscall

  # std::cin >> vel_i;
  li $v0, 5
  syscall
  move $s2, $v0

  # Conversion y calculo: Ec = 0.5 * masa * vel * vel
  
  # masa = (double)masa_i;
  mtc1 $s1, $f4
  cvt.d.w $f4, $f4
  # vel = (double)vel_i;
  mtc1 $s2, $f6
  cvt.d.w $f6, $f6

  # energia = 0.5 * masa * vel * vel;
  l.d $f8, d_cero_cinco
  mul.d $f10, $f8, $f4
  mul.d $f10, $f10, $f6
  mul.d $f20, $f10, $f6

  # std::cout << "Energia calculada: ";
  li $v0, 4
  la $a0, str_res
  syscall

  # std::cout << energia;
  mov.d $f12, $f20
  li $v0, 3
  syscall

  # std::cout << " Julios";
  li $v0, 4
  la $a0, str_uni
  syscall

  # std::cout << << std::endl;
  li $a0, 10
  li $v0, 11
  syscall

if:

  # if (energia > LIMITE) 
  l.d $f4, d_limite
  c.le.d $f20, $f4
  bc1t fin_programa

  # std::cout << "ALERTA: Energia cinetica elevada." << std::endl;
  li $v0, 4
  la $a0, str_warn
  syscall

fin_programa:
  li $v0, 10
  syscall












