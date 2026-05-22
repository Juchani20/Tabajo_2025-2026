
# Autor: Joel Juchani Vargas
# Fecha: 2026-02-25


# #include <iostream>
# #include <vector>
# using namespace std;

#--------------------------------------------------
# int main() {
#   vector<int> num{1,2,3,4,5,6,7,8,9,10};

#   cout << "El resultado es: ";
#   for (size_t i = 0; i < num.size(); i++) {
#     if (num[i] % 2 == 0) {
#       cout << num[i] << " ";
#     }
#   }
#   cout << "\nFin del progama";
#   return 0;
# }
#-------------------------------------------------
# Registros usados:
# num[i] -> $s1
# i -> $s0

  .data

str_resultado:  .asciiz "El resultado es: "
str_fin:  .asciiz "\nFin del progama"

vec:  .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10

  .text

main:
  # cout << "El resultado es: ";
  li $v0, 4
  la $a0, str_resultado
  syscall

  li $s0, 0 # i = 0
# for (
bucle_for:
  li $t0, 10
  # Cuando $s0 >= $t0, se termina el bucle
  bge $s0, $t0, fin_programa
  # Sacarmos el valor (num[i]) del vector
  la $t0, vec # Direccion del vector
  li $t1, 4 # Espacio que ocupa cada valor del vector
  mul $t1, $s0, $t1 # Recorrido por el vector i * 4
  add $t1, $t1, $t0 # Desplazamiento (dir.v + (i*4))
  lw $s1, 0($t1)  # $s1 = num[i]
# if (num[i] % 2 == 0) {
if:
  li $t2, 2 # Constante
  div $s1, $t2
  mfhi $t2 # Se almacena en $t2 el resto
  beqz $t2, imprimir_par
  addi $s0, 1
  j bucle_for

imprimir_par:
  # cout << num[i];
  move $a0, $s1
  li $v0, 1
  syscall
  # cout << << " ";
  li $a0, 32
  li $v0, 11
  syscall
  # i++
  addi $s0, 1
  # Volvemos al bucle bucle_for
  j bucle_for

fin_programa:
# cout << "\nFin del progama";
li $v0, 4
la $a0, str_fin
syscall
# return 0
li $v0, 10
syscall




