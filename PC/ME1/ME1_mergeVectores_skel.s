# // Principio de Computadores.
# // Operaciones con funciones y direccionamiento indirecto
# // Autores: Carlos Martín Galán y Alberto Hamilton Castro
# // Fecha última modificación: 2025-04-11
# #include <iostream>

# const int n1 = 10;
# double v1[n1] = {10.5, 9.5, 7.25, 6.25, 5.75, 4.5, 4.25, 3.5, -1.5, -2.0};
# const int n2 = 5;
# double v2[n2] = {5.5, 4.5, 4.25, 2.5, 2.5 };
# const int n3 = 4;
# double v3[n3] = {7.0, 5.0, 2.0, 1.0};
 

# void printvec(double* v, const int n) {
#     std::cout << "\nVector con dimension " << n << '\n';
#     for (int i = 0; i < n; i++)
#         std::cout << v[i] << " ";

#     std::cout << "\n";
#     return;
# }

# int ordenado(double* v, const int n) {
#     int resultado = 1;
#     int i = 0;
#     while (i < n-1) {
#         if (v[i+1] >= v[i]) {
#             resultado = 0;
#             break;
#         }
#         i++;
#     }
#     return resultado;
# }

# void merge(double* v1, const int n1,double* v2, const int n2) {

#     int  o1 = ordenado(v1,n1);
#     if (o1 == 0) {
#       std::cout << "Primer vector no ordenado. NO se puede mezclar\n";
#       return;
#     }
#     int o2 = ordenado(v2,n2);
#     if (o2 == 0) {
#       std::cout << "Segundo vector no ordenado. NO se puede mezclar\n";
#       return;
#     }
#     int i = 0; // índice para recorrer el v1
#     int j = 0; // índice para recorrer el v2
#     while ( ( i < n1) && (j < n2) ) {
#         if (v1[i] >= v2[j]) {
#             std::cout << v1[i] << ' ';
#             i++;
#         }
#         else {
#             std::cout << v2[j] << ' ';
#             j++;
#         }
#     }
#     while ( i < n1) {
#         std::cout << v1[i] << ' ';
#         i++;
#     }
#     while ( j < n2) {
#         std::cout << v2[j] << ' ';
#         j++;
#     }
#     std::cout << '\n';
#     return;
# }

# int main(void) {
#   std::cout << "\nPrograma de mezcla de vectores\n";

#   printvec(v1,n1);
#   printvec(v2,n2);
#   printvec(v3,n3);

#   std::cout << "\nIntentando mezcla con dos vectores ...\n";
#   merge(v1,n1,v2,n2);

#   std::cout << "\nIntentando mezcla con dos vectores ...\n";
#   merge(v1,n1,v3,n3);

#   std::cout << "\nIntentando mezcla con dos vectores ...\n";
#   merge(v2,n2,v3,n3);

#   std::cout << "\nFIN DEL PROGRAMA\n";
#   return 0;
# }

sizeD = 8

    .data
n1:     .word 10
v1:     .double 10.5, 9.5, 7.25, 6.25, 5.75, 4.5, 4.25, 3.5, -1.5, -2.0
n2:     .word 5
v2:     .double 5.5, 4.5, 4.25, 2.5, 2.5
n3:     .word 4
v3:     .double 7.0, 5.0, 2.0, 1.0

cad0:	.asciiz	"\nPrograma de mezcla de vectores\n"
cad1:   .asciiz "\nVector con dimension "
cad51:	.asciiz	"Primer vector no ordenado. NO se puede mezclar"
cad52:	.asciiz	"Segundo vector no ordenado. NO se puede mezclar"
cad2:   .asciiz "\nIntentando mezcla con dos vectores ...\n"
cad3:   .asciiz "\nFIN DEL PROGRAMA\n"

    .text

main:
    li $v0, 4
    la $a0, cad0
    syscall

    # printvec(v1,n1);
    la $a0, v1
    lw $a1, n1
    jal printvec

    # printvec(v2,n2);
    la $a0, v2
    lw $a1, n2
    jal printvec

    # printvec(v3,n3);
    la $a0, v3
    lw $a1, n3
    jal printvec

    # ===============================================
    # PRIMERA LLAMADA (v1 y v2)
    # ===============================================
    li $v0, 4
    la $a0, cad2
    syscall

    la $a0, v1      # 1. Puntero a v1
    lw $a1, n1      # 2. Tamaño de v1
    la $a2, v2      # 3. Puntero a v2
    lw $a3, n2      # 4. Tamaño de v2
    jal merge

    # ===============================================
    # SEGUNDA LLAMADA (v1 y v3)
    # ===============================================
    li $v0, 4
    la $a0, cad2
    syscall

    la $a0, v1      # 1. Puntero a v1
    lw $a1, n1      # 2. Tamaño de v1
    la $a2, v3      # 3. Puntero a v3
    lw $a3, n3      # 4. Tamaño de v3
    jal merge

    # ===============================================
    # TERCERA LLAMADA (v2 y v3)
    # ===============================================
    li $v0, 4
    la $a0, cad2
    syscall

    la $a0, v2      # 1. Puntero a v2
    lw $a1, n2      # 2. Tamaño de v2
    la $a2, v3      # 3. Puntero a v3
    lw $a3, n3      # 4. Tamaño de v3
    jal merge

    # FIN DEL PROGRAMA
    li $v0, 4
    la $a0, cad3
    syscall

    li $v0, 10
    syscall

printvec:
    # Parametros de entrada:
    # $a0 -> double* v
    # $a1 -> const int n
    # Salida:
    # La funcion es de tipo void()

    # Uso de la pila: Si (Necesario por el uso de un syscall)

    # Tabla de variables a registro:
    # double* v -> $a0->$s0
    # const int n -> $a1->$s1
    # int i -> $s2

    # Hacemos un push en la pila:
    addi $sp, $sp, -16
    sw $ra, 12($sp)
    sw $s0, 8($sp)
    sw $s1, 4($sp)
    sw $s2, 0($sp)

    # Aseguramos los argumentos pasados
    move $s0, $a0
    move $s1, $a1

    # std::cout << "\nVector con dimension ";
    li $v0, 4
    la $a0, cad1
    syscall

    # std::cout <<  n;
    move $a0, $s1
    li $v0, 1
    syscall

    # std::cout << '\n';
    li $a0, 10
    li $v0, 11
    syscall

    # int i = 0;
    li $s2, 0


for_printvec:
    # Si i >= n, salimos del bucle
    bge $s2, $s1, fin_for_printvec

    # Cargamos v[i]
    mul $t0, $s2, sizeD
    add $t0, $t0, $s0
    l.d $f12, 0($t0) 

    # std::cout << v[i];
    li $v0, 3
    syscall

    # std::cout << " ";
    li $a0, 32
    li $v0, 11
    syscall

    # Incremento y salto
    addi $s2, $s2, 1
    j for_printvec


fin_for_printvec:
    # std::cout << "\n";
    li $a0, 10
    li $v0, 11
    syscall

    # Realizamos un pop en la pila
    lw $ra, 12($sp)
    lw $s0, 8($sp)
    lw $s1, 4($sp)
    lw $s2, 0($sp)
    addi $sp, $sp, 16

    # return
    jr $ra
printvec__MARCAFIN:
######################################

ordenado:
    # Parametros de entrada:
    # $a0 -> double* v
    # $a1 -> const int n
    # Salida:
    # int resultado -> $v0

    # Uso de la pila: NO (No se hace uso de syscall ni llamada a otra funciones)

    # Tabla de variables a registro:
    # int indFil -> $a0->$t0
    # const int n -> $a1->$t1
    # int resultado -> $t2
    # int i -> $t3
    # double v[i] -> $f4
    # double v[i+1] -> $f6
    

    # Establecemos los argumentos en la funcion
    move $t0, $a0  # $t0 = v
    move $t1, $a1  # $t1 = n
    # int resultado = 1;
    li $t2, 1

    # int i = 0;
    li $t3, 0
    
    # Calculamos en $t4 = n-1
    addi $t4, $t1, -1


while_ordenado:
    # Si i >= n-1, salimos del bucle
    bge $t3, $t4, fin_while_ordenado

    # Cargamos v[i]
    mul $t6, $t3, sizeD
    add $t6, $t6, $t0
    l.d $f4, 0($t6)

    # Cargamos v[i+1]
    l.d $f6, 8($t6)

    # if (v[i+1] >= v[i]), entra en el if
    c.le.d $f4, $f6
    bc1t if_ordenado

    # Salto
    j incremento_ordenado


if_ordenado:
    # resultado = 0;
    li $t2, 0
    # break;
    j fin_while_ordenado

incremento_ordenado:
    # Incremento y salto
    addi $t3, $t3, 1
    j while_ordenado

fin_while_ordenado:
    # return resultado;
    move $v0, $t2

    # Salimos de la funcion
    jr $ra
ordenado__MARCAFIN:
#######################

merge:
    # Hacemos un push en la pila:
    addi $sp, $sp, -28
    sw $ra, 24($sp)
    sw $s0, 20($sp)
    sw $s1, 16($sp)
    sw $s2, 12($sp)
    sw $s3, 8($sp)
    sw $s4, 4($sp)
    sw $s5, 0($sp)

    # Aseguramos los argumentos (ORDEN CORRECTO: v1, n1, v2, n2)
    move $s0, $a0  # $s0 = v1
    move $s2, $a1  # $s2 = n1
    move $s1, $a2  # $s1 = v2
    move $s3, $a3  # $s3 = n2

    # Pasamos los argumentos v1,n1
    move $a0, $s0
    move $a1, $s2
    # Llamamos ordenado(v1,n1)
    jal ordenado

    # int o1 = ordenado(v1,n1);
    move $t1, $v0

    # if (o1 == 0), entramos en el if
    beqz $t1, if_1_merge

    # Pasamos los argumentos v2,n2
    move $a0, $s1
    move $a1, $s3
    # Llamamos ordenado(v2,n2)
    jal ordenado

    # int o2 = ordenado(v2,n2);
    move $t2, $v0

    # if (o2 == 0), entramos en el if
    beqz $t2, if_2_merge

    # int i = 0;
    li $s4, 0
    # int j = 0;
    li $s5, 0


while_1_merge:
    # Si ( i >= n1) || (j >= n2), salimos del bucle
    bge $s4, $s2, while_3_merge
    bge $s5, $s3, while_2_merge

    # Cargamos v1[i]
    mul $t0, $s4, sizeD
    add $t0, $t0, $s0 
    l.d $f4, 0($t0)

    # Cargamos v2[j]
    mul $t0, $s5, sizeD
    add $t0, $t0, $s1 
    l.d $f6, 0($t0)

    # if (v1[i] >= v2[j])
    c.le.d $f6, $f4
    bc1t if_3_merge

    # std::cout << v2[j];
    mov.d $f12, $f6
    li $v0, 3
    syscall

    # std::cout << ' '
    li $a0, 32
    li $v0, 11
    syscall

    # j++;
    addi $s5, $s5, 1
    j while_1_merge

if_3_merge:
    # std::cout << v1[i];
    mov.d $f12, $f4
    li $v0, 3
    syscall

    # std::cout << ' '
    li $a0, 32
    li $v0, 11
    syscall

    # i++;
    addi $s4, $s4, 1
    j while_1_merge


while_2_merge:
    # Si (i >= n1), salimos del while
    bge $s4, $s2, salida_f_merge

    # Cargamos v1[i]
    mul $t0, $s4, sizeD
    add $t0, $t0, $s0 
    l.d $f4, 0($t0)

    mov.d $f12, $f4
    li $v0, 3
    syscall

    li $a0, 32
    li $v0, 11
    syscall

    addi $s4, $s4, 1
    j while_2_merge

while_3_merge:
    # Si (j >= n2), salimos del while
    bge $s5, $s3, salida_f_merge

    # Cargamos v2[j]
    mul $t0, $s5, sizeD
    add $t0, $t0, $s1 
    l.d $f6, 0($t0)

    mov.d $f12, $f6
    li $v0, 3
    syscall

    li $a0, 32
    li $v0, 11
    syscall

    addi $s5, $s5, 1
    j while_3_merge

if_1_merge:
    li $v0, 4
    la $a0, cad51
    syscall
    j salida_f_merge

if_2_merge:
    li $v0, 4
    la $a0, cad52
    syscall

salida_f_merge:
    li $a0, 10
    li $v0, 11
    syscall

    # Hacemos un pop
    lw $ra, 24($sp)
    lw $s0, 20($sp)
    lw $s1, 16($sp)
    lw $s2, 12($sp)
    lw $s3, 8($sp)
    lw $s4, 4($sp)
    lw $s5, 0($sp)
    addi $sp, $sp, 28

    jr $ra
merge__MARCAFIN: