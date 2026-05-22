# Realizar un programa que trabaja con vectores número en punto flotante 
# de doble precisión (double) y permite elevar todos sus elementos a una 
# determinada potencia entera.

# Probar en https://codetest.iaas.ull.es/testeaPrinComp/testea/d86b187431e85739958d612bf5687104

# #include <iostream>
# #include <iomanip>

# const int v1Largo = 10;
# double v1[v1Largo] = {-3.125,  8.875,  7.6875, -0.71875, -5.25, -3.875,
#   -3.3125, -0.375,  0.140625, 0.96875};

# const int v2Largo = 6;
# double v2[v2Largo] = {-1.03125,  5.640625,  2.953125, -1.625, -2.90625, -0.25};

# const int v3Largo = 0;
# double v3[] = { -65535.0 };

# double eleva(double x, int n) {
#   double pot = 1.0;
#   for(int i = 1; i <= n; i++) {
#     pot = pot * x;
#   }
#   return pot;
# }

# double potencia_vect(double* v, int largo, int expo) {
#   double acumulado = 0.0;
#   for(int i = 0; i < largo; i++) {
#     double valor = v[i];
#     double elevado = eleva(valor, expo);
#     v[i] = elevado;
#     acumulado += elevado;
#   }
#   return acumulado;
# }

# void printvec(double *v, const int n) {
#     for (int i = 0; i < n; i++)
#         std::cout << v[i] << " ";

#     std::cout << "\n";
#     return;
# }

# int main() {
#   std::cout << std::setprecision(18);  // ignorar

#   std::cout << "\nPotencia Vectores Doubles\n";

#   while(true) {
#     std::cout << "\nElige vector 1, 2, 3 o 0 para terminar: ";
#     int opcion;
#     std::cin >> opcion;
#     if (opcion == 0) {
#       break;
#     }
#     if ((opcion < 0) || (opcion > 3)) {
#       std::cout << "Opción incorrecta";
#       continue;
#     }
#     double* vTrabajo = v1;
#     int largoTrabajo = v1Largo;
#     if (opcion == 2) {
#       vTrabajo = v2;
#       largoTrabajo = v2Largo;
#     }
#     if (opcion == 3) {
#       vTrabajo = v3;
#       largoTrabajo = v3Largo;
#     }
#     std::cout << "Introduce exponente: ";
#     int n;
#     std::cin >> n;

#     printvec(vTrabajo, largoTrabajo);
#     double suma = potencia_vect(vTrabajo, largoTrabajo, n);
#     std::cout << "\nLa suma es " << suma << '\n';
#     printvec(vTrabajo, largoTrabajo);

#   }
#   std::cout << "\nTermina el programa\n";
# }
	.data
sizeD = 8

v1Largo:	.word 10
v1:		.double	-3.125,  8.875,  7.6875, -0.71875, -5.25, -3.875
		.double	-3.3125, -0.375,  0.140625, 0.96875

v2Largo:	.word 6
v2:		.double -1.03125,  5.640625,  2.953125, -1.625, -2.90625, -0.25

v3Largo:	.word	0
v3:		.double -65535.0

# Cadenas del programa principal
str_titulo:	.asciiz	"\nPotencia Vectores Doubles\n"
str_elige:	.asciiz	"\nElige vector 1, 2, 3 o 0 para terminar: "
str_incorrecta:	.asciiz	"Opción incorrecta"
str_introexpo:	.asciiz	"Introduce exponente: "
str_lasumaes:	.asciiz	"\nLa suma es "
str_termina:	.asciiz	"\nTermina el programa\n"

	.text
  # Tabla de variables a registros:
  # int opcion -> $s1
  # double* vTrabajo -> $s2
  # int largoTrabajo -> $s3
  # int n -> $s4

main:
  #   std::cout << "\nPotencia Vectores Doubles\n";
  li $v0, 4
  la $a0, str_titulo
  syscall


while_main:
  #   while(true){
  # std::cout << "\nElige vector 1, 2, 3 o 0 para terminar: ";
  li $v0, 4
  la $a0, str_elige
  syscall

  #     std::cin >> opcion;
  li $v0, 5
  syscall
  move $s1, $v0

  #     if (opcion == 0) {
  beqz $s1, if_1_main

  # if ((opcion < 0) || (opcion > 3))
  li $t1, 3  # $t1 = 3
  bltz $s1, if_2_main
  bgt $s1, $t1, if_2_main

  #     double* vTrabajo = v1;
  la $s2, v1
  #     int largoTrabajo = v1Largo;
  lw $s3, v1Largo

  # if (opcion == 2)
  li $t1, 2  # $t1 = 2
  beq $s1, $t1, if_3_main

  # if (opcion == 3)
  li $t1, 3  # $t1 = 3
  beq $s1, $t1, if_4_main


exponente_main:
  #     std::cout << "Introduce exponente: ";
  li $v0, 4
  la $a0, str_introexpo
  syscall

  #     std::cin >> n;
  li $v0, 5
  syscall
  move $s4, $v0

  # Pasamos los argumentos de entrada
  move $a0, $s2
  move $a1, $s3
  #     printvec(vTrabajo, largoTrabajo);
  jal printvec

  # Pasamos los argumentos de entrada
  move $a0, $s2
  move $a1, $s3
  move $a2, $s4
  #     double suma = potencia_vect(vTrabajo, largoTrabajo, n);
  jal potencia_vect
  mov.d $f4, $f0

  #     std::cout << "\nLa suma es ";
  li $v0, 4
  la $a0, str_lasumaes
  syscall

  #     std::cout << suma;
  mov.d $f12, $f4
  li $v0, 3
  syscall

  #     std::cout << '\n';
  li $a0, 10
  li $v0, 11
  syscall

  # Pasamos los argumentos de entrada
  move $a0, $s2
  move $a1, $s3
  #     printvec(vTrabajo, largoTrabajo);
  jal printvec

  # Saltamos
  j while_main


if_4_main:
  #     double* vTrabajo = v2;
  la $s2, v3
  #     int largoTrabajo = v2Largo;
  lw $s3, v3Largo

  # Salto
  j exponente_main


if_3_main:
  #     double* vTrabajo = v2;
  la $s2, v2
  #     int largoTrabajo = v2Largo;
  lw $s3, v2Largo

  # Salto
  j exponente_main


if_1_main:
  #       break;
  j fin_main
  #     }
if_2_main:
  #       std::cout << "Opción incorrecta";
  li $v0, 4
  la $a0, str_incorrecta
  syscall

  j while_main

fin_main:
  #std::cout << "\nTermina el programa\n";
  li $v0, 4
  la $a0, str_termina
  syscall

  # Final del programa
  li $v0, 10
  syscall
###############################33

printvec:
  # Tabla de entrada de argumentos
  # double *v -> $a0
  # const int n -> $a1
  # Salida: NO
  # Uso de la pila: Si(Se producen syscall)
  # Tabla de variables a registros:
  # double *v -> $a0 -> $s0
  # const int n -> $a1 -> $s1
  # int i -> $s2
  # double v[i] -> $f4

  # Hacemos un push
  addi $sp, $sp, -16
  sw $ra, 12($sp)
  sw $s0, 8($sp)
  sw $s1, 4($sp)
  sw $s2, 0($sp)

  # Aseguramos los argumentos:
  move $s0, $a0
  move $s1, $a1

  # int i = 0;
  li $s2, 0


for_printvec:
  # Si i>=n , salimos del bucle
  bge $s2, $s1, fin_for_printvec

  # Cargamos v[i]
  mul $t0, $s2, sizeD
  add $t0, $t0, $s0
  l.d $f4, 0($t0)

  # std::cout << v[i];
  mov.d $f12, $f4
  li $v0, 3
  syscall

  # std::cout << " ";
  li $a0, 32
  li $v0, 11
  syscall

  # i++
  addi $s2, $s2, 1
  j for_printvec


fin_for_printvec:
  #     std::cout << "\n";
  li $a0, 10
  li $v0, 11
  syscall

  # Hacemos un pop
  lw $ra, 12($sp)
  lw $s0, 8($sp)
  lw $s1, 4($sp)
  lw $s2, 0($sp)
  addi $sp, $sp, 16

  # return
  jr $ra

printvec_fin:
##########################


eleva:
  # Tabla de entrada de argumentos
  # double x -> $f12
  # const int n -> $a0
  # Salida: double -> $f0
  # Uso de la pila: NO( No hay syscall ni llamdas a otras funciones)
  # Tabla de variables a registros:
  # double x -> $f12
  # const int n -> $a0 
  # int i -> $t1
  # double pot -> $f4

  #   double pot = 1.0;
  li.d $f4, 1.0

  # int i = 0;
  li $t1, 1


for_eleva:
  # Si i > n, salimos del bucle
  bgt $t1, $a0, fin_for_eleva

  # pot = pot * x;
  mul.d $f4, $f4, $f12

  # i++
  addi $t1, $t1, 1
  j for_eleva


fin_for_eleva:
  # return pot;
  mov.d $f0, $f4

  # Salimos de la func
  jr $ra
eleva_fin:
#########################

potencia_vect:
  # Tabla de entrada de argumentos
  # double* v -> $a0
  # int largo -> $a1
  # int expo -> $a2
  # Salida: double -> $f0
  # Uso de la pila: Si( Hay llamdas a otras funciones)
  # Tabla de variables a registros:
  # double* v -> $a0 -> $s0
  # int largo -> $a1 -> $s1
  # int expo -> $a2 -> $s2 
  # int i -> $s3
  # int dir.vec -> $s4
  # double acumulado -> $f20
  # double v[i] -> $f4
  # double elevado -> $f6

  # Hacemos un push
  addi $sp, $sp, -32
  sw $ra, 28($sp)
  s.d $f20, 20($sp)
  sw $s0, 16($sp)
  sw $s1, 12($sp)
  sw $s2, 8($sp)
  sw $s3, 4($sp)
  sw $s4, 0($sp)

  # Aseguramos los argumentos:
  move $s0, $a0
  move $s1, $a1
  move $s2, $a2

  # double acumulado = 0.0;
  li.d $f20, 0.0

  # int i = 0;
  li $s3, 0


for_potencia_vect:
  # Si i >= largo, salimos del bucle
  bge $s3, $s1, fin_for_potencia_vect

  # Cargamos v[i]
  mul $t0, $s3, sizeD
  add $t0, $t0, $s0
  l.d $f4, 0($t0)

  # Guardamos la direccion del vec
  move $s4, $t0

  # Pasamos los argumentos
  mov.d $f12, $f4
  move $a0, $s2

  # double elevado = eleva(valor, expo);
  jal eleva
  mov.d $f6, $f0

  # v[i] = elevado;
  s.d $f6, 0($s4) 

  # acumulado += elevado;
  add.d $f20, $f20, $f6

  # i++
  addi $s3, $s3, 1
  j for_potencia_vect


fin_for_potencia_vect:
  #   return acumulado;
  mov.d $f0, $f20
  
  # Hacemos un pop
  lw $ra, 28($sp)
  l.d $f20, 20($sp)
  lw $s0, 16($sp)
  lw $s1, 12($sp)
  lw $s2, 8($sp)
  lw $s3, 4($sp)
  lw $s4, 0($sp)
  addi $sp, $sp, 32

  # Salimos de la func
  jr $ra


potencia_vect_fin:



  