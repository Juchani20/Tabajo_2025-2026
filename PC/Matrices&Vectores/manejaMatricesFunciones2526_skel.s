# Autor: Joel Juchani Vargas
# Fecha: 17-04-2026

# // Manejo de matrices con funciones

# #include <iostream>
# #include <iomanip>
# #include <tuple>

# typedef struct {
#   int nFil;
#   int nCol;
#   double elementos[];
# } structMat;


# structMat mat0 {
#   6,
#   6,
#   {
#     11.125, 12.125, 13.125, 14.125, 15.125, 16.125,
#     21.125, 22.125, 23.125, 24.125, 25.375, 26.375,
#     31.375, 32.375, 33.375, 34.375, 35.375, 36.375,
#     41.375, 42.375, 43.375, 44.375, 45.375, 46.375,
#     51.625, 52.625, 53.625, 54.625, 55.625, 56.625,
#     61.625, 62.625, 63.625, 64.625, 65.625, 66.625,

#   }
# };

# structMat mat1 {
#   10,
#   7,
#   {
#     -36.9375, -58.1875, 78.65625, 19.09375, -50.8125, 33.96875, -59.5625,
#     12.34375, 57.28125, -1.96875, -86.8125, -81.8125, 54.59375, -22.5625,
#     88.21875, 64.34375, 52.90625, 47.90625, -83.5625, 19.03125, 4.265625,
#     -31.9375, 82.53125, 27.40625, 56.53125, 39.46875, 18.40625, 97.03125,
#     76.90625, 14.59375, 67.78125, -9.84375, -97.9375, 32.34375, -18.4375,
#     -43.4375, 39.84375, 87.65625, -31.9375, -17.8125, 30.09375, 87.65625,
#     -6.90625, 64.59375, -85.0625, 70.53125, -48.8125, -62.6875, -60.1875,
#     -5.53125, 84.34375, -51.6875, 93.15625, -10.8125, 32.09375, 98.34375,
#     69.46875, 73.84375, 3.734375, 57.21875, -41.5625, -17.4375, -64.1875,
#     -71.3125, -97.9375, 7.109375, -79.0625, 33.84375, 63.53125, -96.1875,

#   }
# };

# structMat mat2 {
#   1,
#   8,
#   {
#     -36.75, 35.375, 79.125, -58.75, -55.25, -19.25, -88.75, -93.75,
#   }
# };

# structMat mat3 {
#   16,
#   1,
#   {
#     -90.75, -65.25, -58.25, -73.25, -89.25, -79.25, 16.875, 66.375,
#     -96.25, -97.25, -24.75, 5.3125, -33.75, -13.25, 27.125, -74.75,

#   }
# };

# structMat mat4 {
#   1,
#   1,
#   { 78.875 }
# };

# structMat mat5 {
#   0,
#   0,
#   { 0 }
# };

# #define NUM_MATRICES  6
# structMat* matrices[NUM_MATRICES]={&mat0, &mat1, &mat2, &mat3, &mat4, &mat5};

# void print_mat(structMat* mat) {
#   int nFil = mat->nFil;
#   int nCol = mat->nCol;
#   double* datos = mat->elementos;
#   std::cout << "\n\nLa matriz tiene dimension " << nFil
#       << 'x' << nCol << '\n';
#   for(int f = 0; f < nFil; f++) {
#     for(int c = 0; c < nCol; c++) {
#       std::cout << datos[f*nCol + c] << ' ';  // datos[f][c]
#     }
#     std::cout << '\n';
#   }
#   std::cout << '\n';
# }

# void change_elto(structMat* mat, int indF, int indC, double valor) {
#   int numCol = mat->nCol;
#   double* datos = mat->elementos;
#   datos[indF * numCol + indC] = valor;  // datos[indF][indC]
# }

# void swap(double* e1, double* e2) {
#   double temp1 = *e1;
#   double temp2 = *e2;
#   *e1 = temp2;
#   *e2 = temp1;
# }

# void intercambia(structMat* mat, int indF, int indC) {
#   int numCol = mat->nCol;
#   int numFil = mat->nFil;
#   double* datos = mat->elementos;
#   // e1 = &(datos[indF][indC]);
#   double* e1 = datos + (indF * numCol + indC);
#   int indFilaOpuesta = (numFil - indF - 1);
#   int indColOpuesta = (numCol - indC - 1);
#   // e1 = &(datos[indFilaOpuesta][indColOpuesta])
#   double* e2 = datos + (indFilaOpuesta * numCol + indColOpuesta);
#   swap(e1, e2);
# }

# void procesa_cols(structMat* mat, int indC1, int indC2) {
#   int numCol = mat->nCol;
#   int numFil = mat->nFil;
#   double* datos = mat->elementos;
#   for(int fa = 0; fa < numFil; fa++) {
#     // e1 = &(datos[fa][indC1]);
#     double* e1 = datos + (fa * numCol + indC1);
#     // e2 = &(datos[fa][indC2]);
#     double* e2 = datos + (fa * numCol + indC2);
#     double val1 = *e1;
#     double val2 = *e2;
#     if(val1 > val2) {
#       *e1 = val1 / 2.0;
#     } else {
#       swap(e1, e2);
#     }
#     *e2 = *e2 + 0.5625;
#   }
# }

# double find_max(structMat* mat) {
#   int numCol = mat->nCol;
#   int numFil = mat->nFil;
#   double* datos = mat->elementos;
#   double max = datos[0];
#   for(int f = 0; f < numFil; f++) {
#     for(int c = 0; c < numCol; c++) {
#       double valor = datos[f * numCol + c];  // datos[f][c]
#       if (valor > max) {
#         max = valor;
#         std::cout << "\nNuevo maximo " << max;
#       }
#     }
#   }
#   return max;
# }

# int leeFila(int numFilas) {
#   int indFil;
#   std::cin >> indFil;
#   if ((indFil < 0) || (indFil >= numFilas)) {
#     std::cout << "Error: Numero de fila incorrecto\n";
#     return -1;
#   }
#   return indFil;
# }

# int leeColumna(int numColumnas) {
#   int indCol;
#   std::cin >> indCol;
#   if ((indCol < 0) || (indCol >= numColumnas)){
#     std::cout << "Error: Numero de columna incorrecto\n";
#     return -1;
#   }
#   return indCol;
# }

# std::tuple<int, int> pideFilaYColumna(structMat* mat) {
#   std::cout << "\nIndice de fila: ";
#   int indFil = leeFila(mat->nFil);
#   if (indFil < 0) {
#     return {-1, -1};
#   }
#   std::cout << "Indice de columna: ";
#   int indCol = leeColumna(mat->nCol);
#   if (indCol < 0) {
#     return {-1, -1};
#   }
#   return {indFil, indCol};
# }

# int main() {
#   std::cout << std::setprecision(18); // Ignorar
#   std::cout << "\nComienza programa manejo matrices con funciones";

#   structMat* matTrabajo = matrices[0];
#   int opcion;
#   do {
#     print_mat(matTrabajo);
#     std::cout <<
#     "(0) Terminar el programa\n"
#     "(1) Cambiar la matriz de trabajo\n"
#     "(3) Cambiar el valor de un elemento\n"
#     "(4) Intercambiar un elemento con su opuesto\n"
#     "(5) Procesa columnas\n"
#     "(7) Encuentra maximo\n"
#     "\nIntroduce opción elegida: ";

#     std::cin >> opcion;

#     int indFil;
#     int indCol;
#     switch (opcion) {
#       // Opción 0 //////////////////////////////////////////////////////////
#       case 0:
#         std::cout << "\nEligida opción de salir";
#         break; // salimos del switch
#       // Opción 1 //////////////////////////////////////////////////////////
#       case 1:
#         std::cout << "\nElije la matriz de trabajo: ";
#         int matT;
#         std::cin >> matT;
#         if ((matT < 0) || (matT >= NUM_MATRICES)) {
#           std::cout << "Numero de matriz de trabajo incorrecto\n";
#           break; // salimos del switch
#         }
#         matTrabajo = matrices[matT];
#         break; // salimos del switch

#       // Opción 3 //////////////////////////////////////////////////////////
#       case 3:
#         std::tie(indFil, indCol) = pideFilaYColumna(matTrabajo);
#         if (indFil < 0)
#           break; // salimos del switch
#         std::cout << "Nuevo valor para el elemento: ";
#         double valor;
#         std::cin >> valor;

#         change_elto(matTrabajo, indFil, indCol, valor);

#         break; // salimos del switch

#       // Opción 4 //////////////////////////////////////////////////////////
#       case 4:
#         std::tie(indFil, indCol) = pideFilaYColumna(matTrabajo);
#         if (indFil < 0)
#           break; // salimos del switch

#         intercambia(matTrabajo, indFil, indCol);

#         break; // salimos del switch

#       // Opción 5 //////////////////////////////////////////////////////////
#       case 5:
#         std::cout << "\nPrimera columna a procesar: ";
#         int indC1;
#         indC1 = leeColumna(matTrabajo->nCol);
#         if (indC1 < 0) {
#           break; // salimos del switch
#         }
#         std::cout << "Segunda columna a procesar: ";
#         int indC2;
#         indC2 = leeColumna(matTrabajo->nCol);
#         if (indC2 < 0) {
#           break;  // salimos del switch
#         }

#         procesa_cols(matTrabajo, indC1, indC2);
#         break;  // salimos del switch

#       // Opción 7 //////////////////////////////////////////////////////////
#       case 7:
#         double maximo;
#         maximo = find_max(matTrabajo);
#         std::cout << "\nEl valor maximo en la matriz es " << maximo;
#         break; // salimos del switch

#       default:
#         // Opción Incorrecta ////////////////////////////////////////////////
#         std::cout << "Error: opcion incorrecta\n";
#     }  // fin del switch
#     std::cout << "\nTerminada la opción " << opcion;
#   } while (opcion != 0);
#   std::cout << "\n\nTermina el programa\n";
# }
    .data
mat0:   .word 6, 6
    .double 11.125, 12.125, 13.125, 14.125, 15.125, 16.125
    .double 21.125, 22.125, 23.125, 24.125, 25.375, 26.375
    .double 31.375, 32.375, 33.375, 34.375, 35.375, 36.375
    .double 41.375, 42.375, 43.375, 44.375, 45.375, 46.375
    .double 51.625, 52.625, 53.625, 54.625, 55.625, 56.625
    .double 61.625, 62.625, 63.625, 64.625, 65.625, 66.625

mat1:   .word 10, 7
    .double -36.9375, -58.1875, 78.65625, 19.09375, -50.8125, 33.96875, -59.5625
    .double 12.34375, 57.28125, -1.96875, -86.8125, -81.8125, 54.59375, -22.5625
    .double 88.21875, 64.34375, 52.90625, 47.90625, -83.5625, 19.03125, 4.265625
    .double -31.9375, 82.53125, 27.40625, 56.53125, 39.46875, 18.40625, 97.03125
    .double 76.90625, 14.59375, 67.78125, -9.84375, -97.9375, 32.34375, -18.4375
    .double -43.4375, 39.84375, 87.65625, -31.9375, -17.8125, 30.09375, 87.65625
    .double -6.90625, 64.59375, -85.0625, 70.53125, -48.8125, -62.6875, -60.1875
    .double -5.53125, 84.34375, -51.6875, 93.15625, -10.8125, 32.09375, 98.34375
    .double 69.46875, 73.84375, 3.734375, 57.21875, -41.5625, -17.4375, -64.1875
    .double -71.3125, -97.9375, 7.109375, -79.0625, 33.84375, 63.53125, -96.1875

mat2:   .word 1, 8
    .double -36.75, 35.375, 79.125, -58.75, -55.25, -19.25, -88.75, -93.75

mat3:   .word 16, 1
    .double -90.75, -65.25, -58.25, -73.25, -89.25, -79.25, 16.875, 66.375
    .double -96.25, -97.25, -24.75, 5.3125, -33.75, -13.25, 27.125, -74.75

mat4:   .word 1, 1
    .double 78.875
mat5:   .word 0, 0
    .double 0.0

# #define NUM_MATRICES  6
NUM_MATRICES = 6
tamD=8  # tamaño de un double en bytes
tamP=4  # tamaño de una palabra (dirección) en bytes
nFil=0  # desplazamiento para acceder a nFil en la estructura
nCol=4  # desplazamiento para acceder a nCol en la estructura
elementos=8  # desplazamiento para acceder a elementos en la estructura
# structMat* matrices[NUM_MATRICES]={&mat0, &mat1, &mat2, &mat3, &mat4, &mat5};
matrices:       .word mat0, mat1, mat2, mat3, mat4, mat5
cadTitulo:      .asciiz "\nComienza programa manejo matrices con funciones"
cadMenu:        .ascii "(0) Terminar el programa\n"
                .ascii "(1) Cambiar la matriz de trabajo\n"
                .ascii "(3) Cambiar el valor de un elemento\n"
                .ascii "(4) Intercambiar un elemento con su opuesto\n"
                .ascii "(5) Procesa columnas\n"
                .ascii "(7) Encuentra maximo\n"
                .ascii "(8) Caso especial\n"
                .asciiz "\nIntroduce opción elegida: ";
cadDim:         .asciiz "\n\nLa matriz tiene dimension "
cadErrorFila:   .asciiz "Error: Numero de fila incorrecto\n"
cadErrorCol:    .asciiz "Error: Numero de columna incorrecto\n"
pideFila:       .asciiz "\nIndice de fila: "
pideCol:        .asciiz "Indice de columna: "
cadNuevoMax:    .asciiz "\nNuevo maximo "
cadSalir:       .asciiz "\nElegida opción de salir"
cadEligeMat:    .asciiz "\nElije la matriz de trabajo: "
cadErrorMat:    .asciiz "Numero de matriz de trabajo incorrecto\n"
cadNuevoValor:  .asciiz "Nuevo valor para el elemento: "
cadTerOpc:      .asciiz "\nTerminada la opción "
cadErrorOpcion: .asciiz "Error: opcion incorrecta\n"
cadPrimCol:     .asciiz "\nPrimera columna a procesar: "
cadSegCol:      .asciiz "Segunda columna a procesar: "
cadMax:         .asciiz "\nEl valor maximo en la matriz es "
cadFin:         .asciiz "\n\nTermina el programa\n"
 
    .text

    # Tabla de variables a registros:
    # structMat* matrices[NUM_MATRICES] -> $s0
    # structMat* matTrabajo = matrices[x] -> $s1
    # opcion -> $s2


main:
    # std::cout << "\nComienza programa manejo matrices con funciones";
    li $v0, 4
    la $a0, cadTitulo
    syscall

    # structMat* matrices[NUM_MATRICES] = {&mat0, &mat1, &mat2, &mat3, &mat4, &mat5};
    la $s0, matrices

    # Establecemos que structMat* matTrabajo = matrices[0]
    li $s1, 0


do_while:
    # Carga de tamaño de direccion de una matriz
    li $t4, tamP
    # Desplazamiento de un array
    mul $t0, $s1, $t4  # $t0 = $s1 * $t4
    add $t0, $s0, $t0 # $t0 = $s0 + $t0

    # Guardamos la direccion de la matriz elegida en $a0
    lw $a0, 0($t0)

    # print_mat(matTrabajo);
    jal print_mat

    # std::cout <<
    # "(0) Terminar el programa\n"
    # "(1) Cambiar la matriz de trabajo\n"
    # "(3) Cambiar el valor de un elemento\n"
    # "(4) Intercambiar un elemento con su opuesto\n"
    # "(5) Procesa columnas\n"
    # "(7) Encuentra maximo\n"
    # "(8) Caso especial\n"
    # \nIntroduce opción elegida: ";
    li $v0, 4
    la $a0, cadMenu
    syscall

    # std::cin >> opcion;
    li $v0, 5
    syscall
    move $s2, $v0

    # Si $s2 == 0, se termina el programa
    beqz $s2, case_0
    # Si $s2 == 1, saltamos al caso 1
    li $t1, 1
    beq $s2, $t1, case_1
    # Si $s2 == 3, saltamos al caso 3
    li $t1, 3
    beq $s2, $t1, case_3
    # Si $s2 == 4, saltamos al caso 4
    li $t1, 4
    beq $s2, $t1, case_4
    # Si $s2 == 5, saltamos al caso 5
    li $t1, 5
    beq $s2, $t1, case_5
    # Si $t0 == 7, saltamos al caso 7
    li $t1, 7
    beq $s2, $t1, case_7

    # Caso_s:
    li $t1, 8
    beq $s2, $t1, case_s 

    # Salto de caso por defecto
    j default
    
case_0:
    #  std::cout << "\nElegida opción de salir";
    li $v0, 4
    la $a0, cadSalir
    syscall

    # saltamos 
    j mensaje_1

#############################

case_1:
    # std::cout << "\nElije la matriz de trabajo: ";
    li $v0, 4
    la $a0, cadEligeMat
    syscall
    
    # std::cin >> matT;
    li $v0, 5
    syscall
    move $t1, $v0

    #  if ((matT < 0) || (matT >= NUM_MATRICES)) {
    bltz $t1, error_mat
    bge $t1, NUM_MATRICES, error_mat

    # matTrabajo = matrices[matT];
    move $s1, $t1

    # break;
    j mensaje_1


error_mat:
    # std::cout << "Numero de matriz de trabajo incorrecto\n";
    li $v0, 4
    la $a0, cadErrorMat
    syscall

    # break;
    j mensaje_1

###############################

case_3:
    # Vamos a la lista de todas las matrices ($s0) y calculamos el desplazamiento
    mul $t0, $s1, tamP  # $t0 = $s1 * 4
    add $t0, $s0, $t0  # $t0 = $t0 + $s0
    # Extraemos la matriz elegida y la guardamos en $s3
    lw $s3, 0($t0)  

    # Pasamos la matriz elegida como argumento
    move $a0, $s3

    # std::tie(indFil, indCol) = pideFilaYColumna(matTrabajo)
    jal pideFilaYColumna

    # Preparamos los argumentos (indFil, indCol)
    move $s4, $v0
    move $s5, $v1

    # Si (indFil < 0), saltamos error_indFil
    bltz $s4, error_indFil

    # std::cout << "Nuevo valor para el elemento: ";
    li $v0, 4
    la $a0, cadNuevoValor
    syscall

    # std::cin >> valor;
    li $v0, 7
    syscall
    mov.d $f12, $f0

    # Pasamos como argumento para la funcion
    move $a0, $s3  # matTrabajo
    move $a1, $s4  # indFil
    move $a2, $s5 # indCol

    # change_elto(matTrabajo, indFil, indCol, valor);
    jal change_elto
    
error_indFil:

    # break;
    j mensaje_1

##########################

case_4:
    # Extraemos la matriz de trabajo (Igual que en case_3)
    mul $t0, $s1, tamP  
    add $t0, $s0, $t0  
    lw $s3, 0($t0)

    # Pasamos el argumento de la funcion
    move $a0, $s3

    # pideFilaYColumna(matTrabajo);
    jal pideFilaYColumna

    # if (indFil < 0)
    move $t0, $v0
    bltz $t0, salimos_break

    # Pasamos la matriz de trabajo
    move $a0, $s3
    # Pasamos el indCol y indFil 
    move $a1, $v0
    move $a2, $v1

    # intercambia(matTrabajo, indFil, indCol);
    jal intercambia


salimos_break:

    # break;
    j mensaje_1

########################

case_5:
    # std::cout << "\nPrimera columna a procesar: ";
    li $v0, 4
    la $a0, cadPrimCol
    syscall

    # Extraemos el puntero real de la matriz
    mul $t0, $s1, tamP
    add $t0, $s0, $t0
    lw $s3, 0($t0)        # $s3 = structMat* matTrabajo

    # Cargamos matTrabajo->nCol
    lw $a0, 4($s3)
    # leeColumna(matTrabajo->nCol)
    jal leeColumna
    # indC1 = leeColumna(matTrabajo->nCol)
    move $s4, $v0

    # if (indC1 < 0)
    bltz $s4, mensaje_1

    # std::cout << "Segunda columna a procesar: ";
    li $v0, 4
    la $a0, cadSegCol
    syscall

    # Cargamos matTrabajo->nCol
    lw $a0, 4($s3)
    # leeColumna(matTrabajo->nCol)
    jal leeColumna
    # indC1 = leeColumna(matTrabajo->nCol)
    move $s5, $v0

    # if (indC1 < 0)
    bltz $s5, mensaje_1

    # Pasamos los siguientes registros 
    move $a0, $s3  # matTrabajo
    move $a1, $s4  # indC1
    move $a2, $s5  # indC2

    # procesa_cols(matTrabajo, indC1, indC2);
    jal procesa_cols

    # break;
    j mensaje_1

#########################

case_7:
    # Cargamos la matriz de trabajo
    mul $t1, $s1, tamP
    add $t1, $t1, $s0
    lw $a0, 0($t1)

    # Saltamos
    jal find_max

    # Sacamos el max(double)
    mov.d $f20, $f0

    # std::cout << "\nEl valor maximo en la matriz es ";
    li $v0, 4
    la $a0, cadMax
    syscall

    # std::cout << maximo;
    mov.d $f12, $f20
    li $v0, 3
    syscall

    # break;
    j mensaje_1

default:
    # std::cout << "Error: opcion incorrecta\n";
    li $v0, 4
    la $a0, cadErrorOpcion
    syscall


mensaje_1:
    # std::cout << "\nTerminada la opción ";
    li $v0, 4
    la $a0, cadTerOpc
    syscall

    # std::cout << opcion;
    move $a0, $s2
    li $v0, 1
    syscall

    # Mientras opcion($t0) != 0, se repite el proceso selectivo
    bnez $s2, do_while


fin_programa:
    # std::cout << "\n\nTermina el programa\n";
    li $v0, 4
    la $a0, cadFin
    syscall

    # Finaliza el programa
    li $v0, 10
    syscall

#####################

case_s:
    # Cargamos la matriz de trabajo
    mul $t0, $s1, tamP
    add $t0, $t0, $s0
    lw $s3, 0($t0)

    # Pedimos la variable f_target
    li $v0, 5
    syscall
    move $a1, $v0

    # Pasamos el argumento $a0
    move $a0, $s3

    # Llamamos a la funcion
    jal max_y_swap_fila

    # Salimos de case_s
    j mensaje_1

# Funciones usadas:

print_mat:
    # Parametros de entrada y salida:
    # $a0 -> structMat* mat
    # Salida -> Ninguna la funcion es void()

    # Uso de la pila: Si (Para proteger $ra y los registros salvados $s0-$s5, 
    # cumpliendo el convenio).

    # Tabla de variables a registro:
    # structMat* mat -> $s0
    # int nFil -> $s1
    # int nCol -> $s2
    # double* datos -> $s3
    # int f -> $s4
    # int c -> $s5

    # Almacenamos en la pila los registros salvados y la $ra
    addi $sp, $sp, -28
    sw $ra, 24($sp)
    sw $s0, 20($sp)
    sw $s1, 16($sp)
    sw $s2, 12($sp)
    sw $s3, 8($sp)
    sw $s4, 4($sp)
    sw $s5, 0($sp)

    # Pasama el argumento a un registro salvado
    move $s0, $a0

    # int nFil = mat->nFil;
    lw $s1, 0($s0)
    # int nCol = mat->nCol;
    lw $s2, 4($s0)

    # double* datos = mat->elementos;
    addi $s3, $s0, 8

    # std::cout << "\n\nLa matriz tiene dimension ";
    li $v0, 4
    la $a0, cadDim
    syscall
    # std::cout << nFil;
    move $a0, $s1
    li $v0, 1
    syscall 
    # std::cout << 'x'; 
    li $a0, 120
    li $v0, 11
    syscall
    # std::cout << nCol; 
    move $a0, $s2
    li $v0, 1
    syscall
    # std::cout << '\n';
    li $a0, 10
    li $v0, 11
    syscall

    # Inicializamos f = 0
    li $s4, 0


for_fil_print_mat:
    # Si $t1 >= $s1, salimos del bucle
    bge $s4, $s1, fin_for_fil_print_mat

    # Inicializamos c = 0
    li $s5, 0


for_col_print_mat:
    # Si $t2 >= $s2, salimos del bucle
    bge $s5, $s2, fin_for_col_print_mat

    # Calculamos el desplazamiento [f*nCol + c]*8
    mul $t1, $s4, $s2  # $t1 = $s4 * $s2
    add $t1, $t1, $s5  # $t1 = $t1 + $s5
    mul $t1, $t1, tamD  # $t1 = $t1 * 8
    # Direcionamos al primer valor
    add $t1, $t1, $s3
    # Sacamos el primer valor
    l.d $f4, 0($t1)

    # std::cout << datos[f*nCol + c];
    mov.d $f12, $f4
    li $v0, 3
    syscall

    # std::cout<< ' ';
    li $a0, 32
    li $v0, 11
    syscall

    # Salto e incremnto
    addi $s5, $s5, 1
    j for_col_print_mat


fin_for_col_print_mat:
    # std::cout << '\n'
    li $a0, 10
    li $v0, 11
    syscall

    # Salto e incremnto
    addi $s4, $s4, 1
    j for_fil_print_mat


fin_for_fil_print_mat:
    # std::cout << '\n'
    li $a0, 10
    li $v0, 11
    syscall

    # Restauramos los registros desde La Pila
    lw $ra, 24($sp)
    lw $s0, 20($sp)
    lw $s1, 16($sp)
    lw $s2, 12($sp)
    lw $s3, 8($sp)
    lw $s4, 4($sp)
    lw $s5, 0($sp)
    addi $sp, $sp, 28

    # Saltamos al inicio
    jr $ra

print_mat__MARCAFIN:
#####################

pideFilaYColumna:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # Salida:
    # $v0 -> indFil
    # $v1 -> indCol

    # Uso de la pila: Si (Para proteger $ra y los registros salvados $s0-$s5, 
    # cumpliendo el convenio). 

    # Tabla de variables a registro:
    # structMat* mat -> $s0
    # int indFil -> $s1
    # int indCol -> $s2

    # Hacemos uso de la pila
    addi $sp, $sp, -16
    sw $ra, 12($sp)
    sw $s0, 8($sp)
    sw $s1, 4($sp)
    sw $s2, 0($sp)

    move $s0, $a0  # Guardamos el puntero de la matriz en $s0

    # std::cout << "\nIndice de fila: ";
    li $v0, 4
    la $a0, pideFila
    syscall

    # int indFil = leeFila(mat->nFil);
    lw $a0, 0($s0)       
    # int indFil = leeFila(structMat* mat);
    jal leeFila
    # Recibimos indCol
    move $s1, $v0 

    # Si hay error (indFil < 0), salimos directamente
    bltz $s1, error_pideFilaYColumna

    # std::cout << "Indice de columna: ";
    li $v0, 4
    la $a0, pideCol
    syscall

    # int indCol = leeColumna(mat->nCol);
    lw $a0, 4($s0)      
    # int indFil = leeFila(structMat* mat);
    jal leeColumna
    # Recibimos indCol
    move $s2, $v0

    # Si hay error (indCol < 0), salimos directamente
    bltz $s2, error_pideFilaYColumna

    # Preparamos los valores de retorno (indFil en $v0, indCol en $v1)
    move $v1, $s2         # Movemos el resultado de leeColumna a $v1
    move $v0, $s1         # Recuperamos indFil a $v0
    j salir_pideFilaYColumna


error_pideFilaYColumna:
    # Cargamos {-1, -1}
    li $v0, -1
    li $v1, -1


salir_pideFilaYColumna:
    # Cargamos la mat y direccion almacenados en la pila
    lw $ra, 12($sp)
    lw $s0, 8($sp)
    lw $s1, 4($sp)
    lw $s2, 0($sp)
    addi $sp, $sp, 16

    # Saltamos
    jr $ra


pideFilaYColumna__MARCAFIN:
######################

leeFila:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # Salida:
    # $v0 -> indFil

    # Uso de la pila: Si (Para proteger $ra y los registros salvados $s0-$s5, 
    # cumpliendo el convenio).

    # Tabla de variables a registro:
    # int indFil -> $s0
    # int numFilas -> $s1
    

    # Almacenamos los registros en la pila
    addi $sp, $sp, -12
    sw $ra, 8($sp)
    sw $s0, 4($sp)
    sw $s1, 0($sp)

    # int numFilas = mat->nFil;
    move $s1, $a0

    # std::cin >> indFil;
    li $v0, 5
    syscall
    move $s0, $v0

    # if (indFil < 0) salta a error
    bltz $s0, error_leeFila
    # if (indFil >= numFilas) salta a error
    bge $s0, $s1, error_leeFila

    # Si todo es correcto, retorna indFil
    move $v0, $s0
    
    # Saltamos a la funcion
    j salto_leeFila


error_leeFila:
    # std::cout << "Error: Numero de fila incorrecto\n";
    li $v0, 4
    la $a0, cadErrorFila
    syscall

    # return indFil;
    li $v0, -1

salto_leeFila:
    # Restauramos los registro almacenados en la pila
    lw $ra, 8($sp)
    lw $s0, 4($sp)
    lw $s1, 0($sp)
    addi $sp, $sp, 12

    # saltamos a pideFilaYColumna
    jr $ra

leeFila__MARCAFIN:
######################

leeColumna:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # Salida:
    # $v0 -> indCol

    # Uso de la pila: Si (Para proteger $ra y los registros salvados $s0-$s5, 
    # cumpliendo el convenio).

    # Tabla de variables a registro:
    # int indCol -> $s0
    # int numColumnas -> $s1

    # Alamacenamos los registro en la pila
    addi $sp, $sp, -12 
    sw $ra, 8($sp)
    sw $s0, 4($sp)
    sw $s1, 0($sp)

    # int numCol = mat->nCol;
    move $s1, $a0

    # std::cin >> indCol;
    li $v0, 5
    syscall
    move $s0, $v0

    # if (indCol < 0) salta a error
    bltz $s0, error_leeColumna
    # if (indCol >= numCol) salta a error
    bge $s0, $s1, error_leeColumna

    # Devolvemos el IndCol
    move $v0, $s0
    j salto_leeColumna


error_leeColumna:
    # std::cout << "Error: Numero de columna incorrecto\n";
    li $v0, 4
    la $a0, cadErrorCol
    syscall

    # Devolvemos el -1
    li $v0, -1


salto_leeColumna:
    # Restauramos los registro en la pila 
    lw $ra, 8($sp)
    lw $s0, 4($sp)
    lw $s1, 0($sp)
    addi $sp, $sp, 12

    # Saltamos
    jr $ra

leeColumna__MARCAFIN:
######################

change_elto:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # $a1 -> int indF
    # $a2 -> int indC
    # $f12 -> double valor
    # Salida: Ninguna es void()

    # Uso de la pila: No(Función hoja, solo usa temporales)

    # Tabla de variables a registro:
    # double* datos -> $t0
    # int numCol -> $t1
    # int indF -> $a1
    # int indC -> $a2
    

    # int numCol = mat->nCol;
    lw $t1, 4($a0)

    # double* datos = mat->elementos;
    addi $t0, $a0, 8

    # Calculamos el índice puro: (indF * numCol + indC)
    mul $t2, $a1, $t1
    add $t2, $t2, $a2
    # Multiplicamos el índice por 8 (tamaño de un double)
    mul $t2, $t2, tamD 
    # Le SUMAMOS la dirección base de los datos al offset
    add $t2, $t0, $t2 

    # datos[indF * numCol + indC] = valor
    s.d $f12, 0($t2)
    # saltamos 
    jr $ra

change_elto__MARCAFIN:
######################

intercambia:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # $a1 -> int indF
    # $a2 -> int indC
    # Salida: Ninguna es void()

    # Uso de la pila: si (Para proteger el registro $ra al hacer la llamada jal a swap)

    # Tabla de variables a registro:
    # structMat* mat -> $a0
    # double* datos -> $t0
    # int numFil -> $t1
    # int numCol -> $t2
    # int indF -> $t3
    # int indC -> $t4
    # int indFilaOpuesta -> $t5
    # int indColOpuesta -> $t6
    # double* e1 -> $t7
    # double* e2 -> $t8

    # Guardamos el $ra en la pila
    addi $sp, $sp, -4
    sw $ra, 0($sp)

    # Cargamos los argumentos
    move $t3, $a1
    move $t4, $a2

    # int numFil = mat->nFil;
    lw $t1, 0($a0)
    # int numCol = mat->nCol;
    lw $t2, 4($a0)

    # double* datos = mat->elementos;
    addi $t0, $a0, 8

    # double* e1 = datos + (indF * numCol + indC);
    mul $t7, $t3, $t2
    add $t7, $t7, $t4
    mul $t7, $t7, tamD
    add $t7, $t0, $t7
    
    li $t9, 1  # $t = 1

    # int indFilaOpuesta = (numFil - indF - 1);
    sub $t5, $t1, $t3
    sub $t5, $t5, $t9

    # int indColOpuesta = (numCol - indC - 1);
    sub $t6, $t2, $t4
    sub $t6, $t6, $t9

    #double* e2 = datos + (indFilaOpuesta * numCol + indColOpuesta);
    mul $t8, $t5, $t2
    add $t8, $t8, $t6
    mul $t8, $t8, tamD
    add $t8, $t0, $t8

    # Pasamos los argumento a la funcion
    move $a0, $t7
    move $a1, $t8

    #swap(e1, e2);
    jal swap

    # Cargamos los registros de la pila
    lw $ra, 0($sp)
    addi $sp, $sp, 4

    # Saltamos
    jr $ra


intercambia__MARCAFIN:
########################

swap:
    # Parametros de entrada:
    # $a0 -> double* e1
    # $a1 -> double* e2
    # Salida: Ninguna es void()

    # Uso de la pila: NO

    # Tabla de variables a registro:
    # double temp1 -> $f4
    # double temp2 -> $f6
    # double* e1 -> $a0
    # double* e2 -> $a1

    # double temp1 = *e1;
    l.d $f4, 0($a0)
    # double temp2 = *e2;
    l.d $f6, 0($a1)

    # *e1 = temp2;
    s.d $f6, 0($a0)
    # *e2 = temp1;
    s.d $f4, 0($a1)

    # Saltamos
    jr $ra

swap__MARCAFIN:
######################

procesa_cols:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # a1 -> int indC1
    # a2 -> int indC2
    # Salida: Ninguna es void()

    # Uso de la pila: Si (Para proteger $ra y los salvados debido a la llamada a swap dentro del bucle).

    # Tabla de variables a registro:
    # structMat* mat -> $s0
    # int numCol -> $s1
    # int numFil -> $s2
    # int indC1 -> $s3
    # int indC2 -> $s4
    # double* datos -> $s5
    # int fa -> $s6
    # double* e2 -> $s7
    # double* e1 -> $t1
    # double val1 -> $t3
    # double val2 -> $t4

    # Hacemos uso de la pila
    addi $sp, $sp, -36
    sw $ra, 32($sp)
    sw $s0, 28($sp)
    sw $s1, 24($sp)
    sw $s2, 20($sp)
    sw $s3, 16($sp)
    sw $s4, 12($sp)
    sw $s5, 8($sp)
    sw $s6, 4($sp)
    sw $s7, 0($sp)

    # Guarsamos structMat* mat en $s0
    move $s0, $a0

    # int numCol = mat->nCol;
    lw $s1, 4($s0)
    # int numFil = mat->nFil;
    lw $s2, 0($s0)
    # double* datos = mat->elementos;
    addi $s5, $s0, 8

    # Inicializamos fa = 0
    li $s6, 0
    # Salvamos indC1
    move $s3, $a1
    # Salvamos indC2
    move $s4, $a2


for_fil_procesa_cols:
    # Si $t0 >= $s2, se termina el bucle
    bge $s6, $s2, fin_for_fil_procesa_cols

    # double* e1 = datos + (fa * numCol + indC1);
    mul $t1, $s6, $s1
    add $t1, $t1, $s3
    mul $t1, $t1, tamD
    add $t1, $t1, $s5

    # double* e2 = datos + (fa * numCol + indC2);
    mul $t2, $s6, $s1
    add $t2, $t2, $s4
    mul $t2, $t2, tamD
    add $s7, $t2, $s5

    # double val1 = *e1;
    l.d $f4, 0($t1)
    # double val2 = *e2;
    l.d $f6, 0($s7)

    # if(val1 > val2)
    c.lt.d $f6, $f4
    bc1f else_procesa_cols

    # Inicializamos $f8 = 2.0
    li.d $f8, 2.0
    # *e1 = val1 / 2.0;
    div.d $f8, $f4, $f8
    s.d $f8, 0($t1)

    j salto_procesa_cols


else_procesa_cols:
    move $a0, $t1
    move $a1, $s7
    # swap(e1, e2);
    jal swap


salto_procesa_cols:
    l.d $f10, 0($s7)  # f10 =*e2
    li.d $f12, 0.5625  # f12 = 0.5625
    # *e2 = *e2 + 0.5625;
    add.d $f10, $f10, $f12
    s.d $f10, 0($s7)

    # Incremento y salto
    addi $s6, $s6, 1
    j for_fil_procesa_cols


fin_for_fil_procesa_cols:
    # Cargamos los registros de la pila
    lw $ra, 32($sp)
    lw $s0, 28($sp)
    lw $s1, 24($sp)
    lw $s2, 20($sp)
    lw $s3, 16($sp)
    lw $s4, 12($sp)
    lw $s5, 8($sp)
    lw $s6, 4($sp)
    lw $s7, 0($sp)
    addi $sp, $sp, 36

    # saltamos
    jr $ra


procesa_cols__MARCAFIN:
###########################

find_max:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # Salida: 
    # $f0 -> double max

    # Uso de la pila: Si(Obligatorio para cumplir el convenio y guardar el registro $ra).

    # Tabla de variables a registro:
    # structMat* mat -> $s0
    # int numCol -> $s1
    # int numFil -> $s2
    # double* datos -> $s3
    # int f -> $s4
    # int c -> $s5
    # double max -> $f20
    # double valor -> $f5


    # Almacenamos los registros dentro de la pila
    addi $sp, $sp, -36
    sw $ra, 32($sp)
    s.d $f20, 24($sp)      
    sw $s0, 20($sp)
    sw $s1, 16($sp)
    sw $s2, 12($sp)
    sw $s3, 8($sp)
    sw $s4, 4($sp)
    sw $s5, 0($sp)
    
    # Salvamos structMat* mat 
    move $s0, $a0

    # int numCol = mat->nCol;
    lw $s1, 4($s0)
    # int numFil = mat->nFil;
    lw $s2, 0($s0)
    # double* datos = mat->elementos;
    addi $s3, $s0, 8

    # double max = datos[0];
    l.d $f20, 0($s3)

    # Inicializamos:
    li $s4, 0  # f = 0

for_fil_find_max:
    # El bucle termina cuando $s4 >= $s2
    bge $s4, $s2, fin_for_fil_find_max

    # Inicializamos:
    li $s5, 0  # c = 0


for_col_find_max:
    # El bucle termina cuando $s4 >= $s2
    bge $s5, $s1, fin_for_col_find_max

    # Sacamos el valor: datos[f * numCol + c]
    mul $t0, $s4, $s1
    add $t0, $t0, $s5
    mul $t0, $t0, tamD
    add $t0, $t0, $s3
    l.d $f6, 0($t0)

    # if (valor > max) {
    c.le.d $f6, $f20
    bc1t incremento_find_max

    # max = valor;
    mov.d $f20, $f6

    # std::cout << "\nNuevo maximo ";
    li $v0, 4
    la $a0, cadNuevoMax
    syscall

    # std::cout << max;
    mov.d $f12, $f20
    li $v0, 3
    syscall


incremento_find_max:
    # Incrementamos c++, y saltamos for_col_3
    addi $s5, $s5, 1
    j for_col_find_max


fin_for_col_find_max:
    # Incrementamos f++, y saltamos for_fil_3
    addi $s4, $s4, 1
    j for_fil_find_max

fin_for_fil_find_max:
    # return max;
    mov.d $f0, $f20

    # Cargamos los registros dentro de la pila
    lw $ra, 32($sp)
    l.d $f20, 24($sp)      
    lw $s0, 20($sp)
    lw $s1, 16($sp)
    lw $s2, 12($sp)
    lw $s3, 8($sp)
    lw $s4, 4($sp)
    lw $s5, 0($sp)
    addi $sp, $sp, 36

    # Saltamos 
    jr $ra

find_max__MARCAFIN:
##########################

max_y_swap_fila:
    # Parametros de entrada:
    # $a0 -> structMat* mat
    # $a1 -> int f_target
    # Salida: 
    # La funcion es de tipo void()

    # Uso de la pila: Si(Se llama a otra fucion).

    # Tabla de variables a registro:
    # structMat* mat -> $a0
    # int f_target -> $a1 -> $s0
    # int nCol -> $s1
    # double* datos -> $s2
    # int idx_max -> $s3
    # int c -> $s4
    # double* e1 -> $a0
    # double* e2 -> $a1
    # double max_val -> $f20
    # double actual -> $f22
    
    # Almacenamos los registros dentro de la pila
    addi $sp, $sp, -40
    sw $ra, 36($sp)
    s.d $f22, 28($sp)
    s.d $f20, 20($sp)      
    sw $s0, 16($sp)
    sw $s1, 12($sp)
    sw $s2, 8($sp)
    sw $s3, 4($sp)
    sw $s4, 0($sp)
    
    # int nCol = mat->nCol;
    lw $s1, 4($a0)
    # double* datos = mat->elementos;
    addi $s2, $a0, 8
    
    # int idx_max = 0;
    li $s3, 0
    # Pasamos la variable f_target
    move $s0, $a1
    
    # double max_val = datos[f_target * nCol + 0];
    mul $t0, $s0, $s1
    add $t0, $t0, $zero
    mul $t0, $t0, tamD
    add $t0, $t0, $s2
    l.d $f20, 0($t0)

    # int c = 0;
    li $s4, 0

for_max_y_swap_fila:
    # Si (c >= nCol), salimos del bucle
    bge $s4, $s1, fin_for_max_y_swap_fila

    # double actual = datos[f_target * nCol + c];
    mul $t1, $s0, $s1
    add $t1, $t1, $s4
    mul $t1, $t1, tamD
    add $t1, $t1, $s2
    l.d $f22, 0($t1)

    # Si (max_val < actual), entra en el if
    c.lt.d $f20, $f22
    bc1t if_max_y_swap_fila

    # Salto
    j incremnto_max_y_swap_fila


if_max_y_swap_fila:
    # max_val = actual;
    mov.d $f20, $f22
    # idx_max = c;
    move $s3, $s4


incremnto_max_y_swap_fila:
    # Incremnto y salto
    addi $s4, $s4, 1
    j for_max_y_swap_fila


fin_for_max_y_swap_fila:
    # double* e1 = &datos[f_target * nCol + 0];
    mul $t0, $s0, $s1
    add $t0, $t0, $zero
    mul $t0, $t0, tamD
    add $a0, $t0, $s2
    
    # double* e2 = &datos[f_target * nCol + idx_max];
    mul $t0, $s0, $s1
    add $t0, $t0, $s3
    mul $t0, $t0, tamD
    add $a1, $t0, $s2
    
    # swap(e1, e2); 
    jal swap

    # Cargamos los registros dentro de la pila
    lw $ra, 36($sp)
    l.d $f22, 28($sp)
    l.d $f20, 20($sp)      
    lw $s0, 16($sp)
    lw $s1, 12($sp)
    lw $s2, 8($sp)
    lw $s3, 4($sp)
    lw $s4, 0($sp)
    addi $sp, $sp, 40

    # Salimos de la funcion
    jr $ra
