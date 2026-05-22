# // Fecha última modificación: 30 ABR 2024

# double v1[] = {10.5, 19.5, 7.25, -76.25, 5.75, 4.5, 4.25, 3.5, -1.5, -2.0};
# int n1 = 10;
# double v2[] = {5.5, 44.5, 24.25, -2.5, 2.5};
# int n2 = 5;
#
# void printvec(double *v, int n) {
#     if (n == 0) {
#         std::cout << std::endl;
#         return;
#     }
#     std::cout << v[0] << " ";
#     
#     printvec(v + 1, n - 1);
# }
#
# double maxvect(double *v, const int n) {
#     double max = 0.0;
#     for (int i = 0 ; i < n ; i++) {
#         double elto = fabs(v[i]);
#         if (elto > max) {
#             max = elto;
#             std::cout << "\nNuevo max: " << max;
#         }
#     }
#     return(max);
# }
#
# void normaliza (double *v, const int n) {
#     double cociente = maxvect(v,n);
#     if (cociente == 0) return;
#     for (int i = 0 ; i < n ; i++) {
#          v[i] = v[i] / cociente;
#     }
#     return;
# }
#
# int main(void) {
#     std::cout << "\nPrincipio de computadores. ME1. Normalizando vector ...\n";
#     printvec(v1,n1);  
#     normaliza(v1,n1); 
#     std::cout << "\nResultado ...\n";
#     printvec(v1,n1);
#     std::cout << "\nPrincipio de computadores. ME1. Normalizando vector ...\n";
#     printvec(v2,n2);
#     normaliza(v2,n2);     
#     std::cout << "\nResultado ...\n";
#     printvec(v2,n2);   
#     return(0);
# }


sizeD = 8
LF = 10
SPACE = 32

    .data
n1:     .word 10
v1:     .double 10.5, 19.5, 7.25, -76.25, 5.75, 4.5, 4.25, 3.5, -1.5, -2.0
n2:     .word 5
v2:     .double 5.5, 44.5, 24.25, -2.5, 2.5
cad1:   .asciiz "\nPrincipio de computadores. ME1. Normalizando vector ...\n"
cad2:   .asciiz "\nNuevo max: "
cad3:   .asciiz "\nResultado ...\n"

    .text

main:
    # Tabla de variables a registros:
    # double *v -> $a0 -> $s0
    # int n -> $a1 -> $s1

    # std::cout << "\nPrincipio de computadores. ME1. Normalizando vector ...\n";
    li $v0, 4
    la $a0, cad1
    syscall

    # Cargamos los argumentos
    la $a0, v1
    lw $a1, n1
    # Aseguramos los argumentos
    move $s0, $a0
    move $s1, $a1
    # printvec(v1,n1);
    jal printvec

    # Cargamos los argumentos
    move $a0, $s0
    move $a1, $s1
    # normaliza(v1,n1);
    jal normaliza

    # std::cout << "\nResultado ...\n";
    li $v0, 4
    la $a0, cad3
    syscall

    # Cargamos los argumentos
    move $a0, $s0
    move $a1, $s1
    # printvec(v1,n1);
    jal printvec


    # std::cout << "\nPrincipio de computadores. ME1. Normalizando vector ...\n";
    li $v0, 4
    la $a0, cad1
    syscall

    # Cargamos los argumentos
    la $a0, v2
    lw $a1, n2
    # Aseguramos los argumentos
    move $s0, $a0
    move $s1, $a1
    # printvec(v2,n2);
    jal printvec

    # Cargamos los argumentos
    move $a0, $s0
    move $a1, $s1
    # normaliza(v2,n2);
    jal normaliza   

    # std::cout << "\nResultado ...\n";
    li $v0, 4
    la $a0, cad3
    syscall

    # Cargamos los argumentos
    move $a0, $s0
    move $a1, $s1
    # printvec(v2,n2);
    jal printvec

    #  return(0);
    li $v0, 10
    syscall



printvec:
    # Tabla de entrada de argumentos
    # double *v -> $a0
    # int n -> $a1
    # Salida:
    # No porque la funcion es tipo void()

    # Uso de la pila: Si(Se producen syscall y llamdas a la mism a funcion)

    # Tabla de varibales a registros:
    # double *v -> $a0 -> $s0
    # int n -> $a1 -> $s1
    # v[0] -> $f4

    # Haces un push en la pila:
    addi $sp, $sp, -12
    sw $ra, 8($sp)
    sw $s0, 4($sp)
    sw $s1, 0($sp)
    
    # Aseguramos los argumentos 
    move $s0, $a0
    move $s1, $a1

    # if (n == 0), entramos dentro del if
    beqz $s1, if_printvec
    # Cargasmos v[0]
    l.d $f4, 0($s0)

    # std::cout << v[0];
    mov.d $f12, $f4
    li $v0, 3
    syscall

    # std::cout << " ";
    li $a0, 32
    li $v0, 11
    syscall

    # Cargamos los argumentos
    addi $a0, $s0, sizeD
    addi $a1, $s1, -1
    #  printvec(v + 1, n - 1);
    jal printvec

    j fin_func_printvec

if_printvec:
    # std::cout << std::endl;
    li $a0, 10
    li $v0, 11
    syscall


fin_func_printvec:
    # Realizamos un pop en la pila
    lw $ra, 8($sp)
    lw $s0, 4($sp)
    lw $s1, 0($sp)
    addi $sp, $sp, 12

    #  return;
    jr $ra
###########################


maxvect:
    # Tabla de entrada de argumentos
    # double *v -> $a0
    # int n -> $a1
    # Salida:
    # double -> $f0

    # Uso de la pila: Si(Se producen syscall)

    # Tabla de varibales a registros:
    # double *v -> $a0 -> $s0
    # int n -> $a1 -> $s1
    # int i -> $s2
    # double max -> $f20
    # double elto -> $f22
    # v[i] -> $f4


    # Haces un push en la pila:
    addi $sp, $sp, -32
    sw $ra, 28($sp)
    s.d $f20, 20($sp)
    s.d $f22, 12($sp)
    sw $s0, 8($sp)
    sw $s1, 4($sp)
    sw $s2, 0($sp)

    # Aseguramos los argumentos
    move $s0, $a0
    move $s1, $a1

    # double max = 0.0;
    li.d $f20, 0.0

    # int i = 0;
    li $s2, 0


for_maxvect:
    # Si i >= n, salimos del bucle 
    bge $s2, $s1, fin_for_maxvect

    # Cargamos fabs(v[i])
    mul $t0, $s2, sizeD
    add $t0, $t0, $s0
    l.d $f4, 0($t0)

    abs.d $f4, $f4  # $f6 = fabs($f4)

    # double elto = fabs(v[i])
    mov.d $f22, $f4

    # if (elto > max), entramos en el bucle
    c.lt.d $f20, $f22
    bc1t if_maxvect

    j incremento_maxvect


if_maxvect:
    # max = elto;
    mov.d $f20, $f22

    # std::cout << "\nNuevo max: ";
    li $v0, 4
    la $a0, cad2
    syscall

    # std::cout << max;
    mov.d $f12, $f20
    li $v0, 3
    syscall


incremento_maxvect:
    # Incremnto y salto
    addi $s2, $s2, 1
    j for_maxvect


fin_for_maxvect:
    # return(max);
    mov.d $f0, $f20

    # Realizamos un pop en la pila
    lw $ra, 28($sp)
    l.d $f20, 20($sp)
    l.d $f22, 12($sp)
    lw $s0, 8($sp)
    lw $s1, 4($sp)
    lw $s2, 0($sp)
    addi $sp, $sp, 32

    # Salimos de la funcion
    jr $ra

#####################


normaliza:
    # Tabla de entrada de argumentos
    # double *v -> $a0
    # int n -> $a1
    # Salida:
    # No porque la funcion es tipo void()

    # Uso de la pila: Si(Se producen syscall y hay llamada a otras funciones)

    # Tabla de varibales a registros:
    # double *v -> $a0 -> $s0
    # int n -> $a1 -> $s1
    # int i -> $s2
    # double cociente -> $f20
    # double v[i] -> $f4

    # Haces un push en la pila:
    addi $sp, $sp, -24
    sw $ra, 20($sp)
    s.d $f20, 12($sp)
    sw $s0, 8($sp)
    sw $s1, 4($sp)
    sw $s2, 0($sp)

    # Aseguramos los argumentos
    move $s0, $a0
    move $s1, $a1

    # Pasamos los argumento para maxvect
    move $a0, $s0
    move $a1, $s1

    # Saltamos a la funcion
    jal maxvect
    # double cociente = maxvect(v,n);
    mov.d $f20, $f0

    li.d $f4, 0.0  # $f4 = 0.0
    # if (cociente == 0) return;
    c.eq.d $f20, $f4
    bc1t fin_for_normaliza

    # int i = 0
    li $s2, 0


for_normaliza:
    # Si i>= n, salimos del bucle
    bge $s2, $s1, fin_for_normaliza

    # Cargamos v[i]
    mul $t0, $s2, sizeD
    add $t0, $t0, $s0
    l.d $f4, 0($t0)

    # v[i] = v[i] / cociente;
    div.d $f4, $f4, $f20

    # Guardamos v[i]
    s.d $f4, 0($t0)

    # Incremnto y salto
    addi $s2, $s2, 1
    j for_normaliza


fin_for_normaliza:
    # Haces un pop en la pila:
    lw $ra, 20($sp)
    l.d $f20, 12($sp)
    lw $s0, 8($sp)
    lw $s1, 4($sp)
    lw $s2, 0($sp)
    addi $sp, $sp, 24

    # return;
    jr $ra
    
#######################



