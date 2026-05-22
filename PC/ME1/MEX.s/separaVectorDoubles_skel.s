# Realizar un programa que trabaja con vectores número en punto flotante 
# de doble precisión (double) mostrando que elementos son mayores que la media 
# y cuales menores.

# Probar en https://codetest.iaas.ull.es/testeaPrinComp/testea/831320bebaa0281d2ec84ef42594bd8e

# #include <iostream>
# #include <iomanip>

# const int v1Largo = 10;
# double v1[v1Largo] = {-3.125,  8.875,  7.6875, -0.71875, -5.25, -3.875,
#   -3.3125, -0.375,  0.140625, 0.96875};

# const int v2Largo = 6;
# double v2[v2Largo] = {-1.03125,  5.640625,  2.953125, -1.625, -2.90625, -0.25};

# const int v3Largo = 4;
# double v3[] = {0.0, 10.0, 5.0, 5.0};

# double media(double* vect, int n) {
#   double acumulado = 0.0;
#   for(int i = 0; i < n; i++) {
#     acumulado = acumulado + vect[i];
#   }
#   double mediaAritmetica = acumulado / n;
#   return mediaAritmetica;
# }

# void separa(double* v, int largo) {
#   double mediaVector = media(v, largo);
#   std::cout << mediaVector << " es la media\n";
#   for(int i = 0; i < largo; i++) {
#     double valor = v[i];
#     std::cout << valor;
#     if (valor >= mediaVector) {
#       std::cout << " es mayor o igual";
#     } else {
#       std::cout << " es menor";
#     }
#     std::cout << " que la media\n";
#   }
# }

# int main() {
#   std::cout << std::setprecision(18);  // ignorar

#   std::cout << "\nSepara Elementos Vector double Según Media\n";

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
#     separa(vTrabajo, largoTrabajo);
#   }
#   std::cout << "\nTermina el programa\n";
# }


.data
v1Largo:	.word 10
v1:		.double	-3.125,  8.875,  7.6875, -0.71875, -5.25, -3.875
		.double	-3.3125, -0.375,  0.140625, 0.96875

v2Largo:	.word 6
v2:		.double -1.03125,  5.640625,  2.953125, -1.625, -2.90625, -0.25

v3Largo:	.word 4
v3:		.double 0.0, 10.0, 5.0, 5.0

strEsLaMedia:	.asciiz	" es la media\n"
strMayorOIgual:	.asciiz	" es mayor o igual que la media\n"
strMenorMedia:	.asciiz	" es menor que la media\n"

strTitulo:	.asciiz	"\nSepara Elementos Vector double Según Media\n"
strElige:	.asciiz	"\nElige vector 1, 2, 3 o 0 para terminar: "
strOpcionInc:	.asciiz	"Opción incorrecta"
strTermina:	.asciiz	"\nTermina el programa\n"

sizeD = 8

	.text
  # Tabla de variables a registros:
  # int opcion -> $s0
  # double* vTrabajo -> $s1
  # int largoTrabajo -> $s2


main:
  #   std::cout << "\nSepara Elementos Vector double Según Media\n";
  li $v0, 4
  la $a0, strTitulo
  syscall

while_main:
  #   while(true) {

  # std::cout << "\nElige vector 1, 2, 3 o 0 para terminar: ";
  li $v0, 4
  la $a0, strElige
  syscall

  # std::cin >> opcion;
  li $v0, 5
  syscall
  move $s0, $v0

  # if (opcion == 0) {
  beqz $s0, if_1_main

  # if ((opcion < 0) || (opcion > 3)) {
  bltz $s0, if_2_main
  bgt $s0, 3, if_2_main

  # double* vTrabajo = v1;
  la $s1, v1
  # int largoTrabajo = v1Largo;
  lw $s2, v1Largo

  # if (opcion == 2) {
  beq $s0, 2, if_3_main

  # if (opcion == 3) {
  beq $s0, 3, if_4_main

llamada_func_main:
  # Pasamos los arguemntos de entrada
  move $a0, $s1
  move $a1, $s2

  # separa(vTrabajo, largoTrabajo);
  jal separa

  # Saltamos
  j while_main


if_4_main:
  # double* vTrabajo = v1;
  la $s1, v3
  # int largoTrabajo = v1Largo;
  lw $s2, v3Largo

  # saltamos
  j llamada_func_main


if_3_main:
  # double* vTrabajo = v1;
  la $s1, v2
  # int largoTrabajo = v1Largo;
  lw $s2, v2Largo

  # saltamos
  j llamada_func_main


if_2_main:
  # std::cout << "Opción incorrecta";
  li $v0, 4
  la $a0, strOpcionInc
  syscall

  # continue;
  j while_main

if_1_main:
  #       break;
  #     }


fin_while_main:
  # std::cout << "\nTermina el programa\n";
  li $v0, 4
  la $a0, strTermina
  syscall
  
  # }
  li $v0, 10
  syscall
################################


media:
  # Tabla de entrada de argumentos
  # double* vect -> $a0
  # int n -> $a1
  # Salida: double -> $f0
  # Uso de la pila: NO(No hay syscall ni llmadas a otras funciones)
  # Tabla de variables a registros
  # double* vect -> $a0
  # int n -> $a1
  # int i -> $t1
  # double acumulado -> $f4
  # vect[i] -> $f6

  # double acumulado = 0.0;
  li.d $f4, 0.0
  # int i = 0;
  li $t1, 0


for_media:
  # Si i>=n, salimos del bucle
  bge $t1, $a1, fin_for_media

  # Cargamos vect[i]
  mul $t0, $t1, sizeD
  add $t0, $t0, $a0
  l.d $f6, 0($t0)

  # acumulado = acumulado + vect[i];
  add.d $f4, $f4, $f6

  # i++
  addi $t1, $t1, 1
  j for_media


fin_for_media:
  # pasamos de entero a flotante(n)
  mtc1 $a1, $f8
  cvt.d.w $f8, $f8

  # double acumulado = acumulado / n
  div.d $f4, $f4, $f8

  #   return mediaAritmetica;
  mov.d $f0, $f4

  # Salimos de la func
  jr $ra
media_fin:
######################



separa:
  # Tabla de entrada de argumentos
  # double* v -> $a0
  # int largo -> $a1
  # Salida: NO
  # Uso de la pila: SI(Hay syscall y llmadas a otras funciones)
  # Tabla de variables a registros
  # double* v -> $a0 -> $s0
  # int largo -> $a1 -> $s1
  # int i -> $s2
  # double mediaVector -> $f20
  # double valor -> $f22

  # Hacemos un push
  addi $sp, $sp, -32
  sw $ra, 28($sp)
  s.d $f20, 20($sp)
  s.d $f22, 12($sp)
  sw $s2, 8($sp)
  sw $s1, 4($sp)
  sw $s0, 0($sp)

  # Aseguramos los argumentos de entrada
  move $s0, $a0
  move $s1, $a1

  # Pasamos los argumentos de entrada
  move $a0, $s0
  move $a1, $s1

  # double mediaVector = media(v, largo);
  jal media
  mov.d $f20, $f0 

  #   std::cout << mediaVector;
  mov.d $f12, $f20
  li $v0, 3
  syscall

  #   std::cout << " es la media\n";
  li $v0, 4
  la $a0, strEsLaMedia
  syscall

  # int i = 0
  li $s2, 0

for_separa:
  # Si i>=largo, salimos del bucle
  bge $s2, $s1, fin_for_separa

  # Cargamos vect[i]
  mul $t0, $s2, sizeD
  add $t0, $t0, $s0
  l.d $f22, 0($t0)

  # std::cout << vect[i];
  mov.d $f12, $f22
  li $v0, 3
  syscall

  # if (valor >= mediaVector) {
  c.le.d $f20, $f22
  bc1t if_separa

  # std::cout << " es menor que la media\n";
  li $v0, 4
  la $a0, strMenorMedia
  syscall

  # salto
  j incremento_media


if_separa:
  # std::cout << " es mayor o igual que la media\n";
  li $v0, 4
  la $a0, strMayorOIgual
  syscall


incremento_media:
  # i++
  addi $s2, $s2, 1
  j for_separa


fin_for_separa:
  # Hacemos un pop
  lw $ra, 28($sp)
  l.d $f20, 20($sp)
  l.d $f22, 12($sp)
  lw $s2, 8($sp)
  lw $s1, 4($sp)
  lw $s0, 0($sp)
  addi $sp, $sp, 32

  # Salimos de la fucn
  jr $ra
separa_fin:


