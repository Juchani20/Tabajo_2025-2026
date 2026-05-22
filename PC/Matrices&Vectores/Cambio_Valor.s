# Autor: Joel Juchani Vargas
# Fecha: 2026-02-25


# #include <iostream>
# #include <vector>
# using namespace std;

# int main() {
#   vector<int> num{1,2,3,4,5,6,7,8,9,10};
#   int pos = -1;
#   int val;
#   while(pos < 0 || pos > 9) {
#   cout << "Introduce la pocision del vector(0-9) que quieres cambiar:\n";
#   cin >> pos;
#   }
#   cout << "Introduce el valor:\n ";
#   cin >> val;
#   for (size_t i = 0; i < num.size() && pos >= i; i++) {
#     if (i == pos) {
#       num[i] = val;
#     }
#   }
#   for (size_t i = 0; i < num.size(); i++) {
#     cout << num[i] << " ";
#   }
#   cout << "\nFin del progama";
#   return 0;
# }

# Registro usados:
# i -> $s0
# pos -> $s1
# val -> $s2
# num[i] -> $s3

  .data

str_pos:  .asciiz "Introduce la pocision del vector(0-9) que quieres cambiar:\n"
str_val:  .asciiz "Introduce el valor:\n "
str_fin:  .asciiz "\nFin del progama"

vec:  .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10

  .text

main:
# while(pos < 0 || pos > 9)
while:
  # cout << "Introduce la pocision del vector(0-9) que quieres cambiar:\n";
  li $v0, 4
  la $a0, str_pos
  syscall
  # cin >> pos;
  li $v0, 5
  syscall
  move $s1, $v0
  # Si $s1=pos, (pos < 0 || pos > 9), saltamos a while
  blt $s1, $zero, while
  li $t0, 9 # Constante
  bgt $s1, $t0, while

entrada_val:
  # cout << "Introduce el valor:\n ";
  li $v0, 4
  la $a0, str_val
  syscall
  # cin >> val;
  li $v0, 5
  syscall
  move $s2, $v0

  li $s0, 0 # i = 0;
# Bucle para encontrar la posicion del vector y cambiar el valor
for_bucle_1:
  li $t0, 10 # Constante
  bge $s0, $t0, fin_for_bucle_1
  # if (i != pos) { 
  bne $s0, $s1, salto_sig
  # Cargamos el valor dentro del vector secuencialmente
  la $t0, vec
  li $t1, 4 # Constante
  mul $t1, $s0, $t1
  add $t1, $t1, $t0
   #  num[i] = val;
  sw $s2 0($t1)

salto_sig:
  addi $s0, 1 # i++
  j for_bucle_1

fin_for_bucle_1:
  li $s0, 0 # i = 0;
# Bucle para imprimir el vector actual
for_bucle_2:
  li $t0, 10 # Constante
  bge $s0, $t0, fin_programa
  # Cargamos el valor dentro del vector secuencialmente
  la $t0, vec
  li $t1, 4 # Constante
  mul $t1, $s0, $t1
  add $t1, $t1, $t0
  lw $s3, 0($t1) # $s3 = vec[i]
  # cout << num[i];
  move $a0, $s3
  li $v0, 1
  syscall
  # cout << << " ";
  li $a0, 32
  li $v0, 11
  syscall
  # iteracion
  addi $s0, 1
  j for_bucle_2

fin_programa:
  # cout << "\nFin del progama";
  li $v0, 4
  la $a0, str_fin
  syscall
  # return 0;
  li $v0, 10
  syscall




