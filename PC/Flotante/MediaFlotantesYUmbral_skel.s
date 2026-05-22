# Joel Juchani Vasrgas
# Fecha: 2026-03-11
# // Desarrollar un programa para calcular la media de una serie de números,
# // indicando si esta media supera el umbral de 1.5.
# // En un bucle solicitar flotantes hasta que se introduzca un 0.0
# // (que no se tendrá en cuenta).
# // Al final indicar cuantos números se introdujeron, el valor media y
# // si se supera o no el umbral de 1.5

# #include <iostream>
# #include <iomanip>

# int main() {
#   std::cout << std::fixed << std::setprecision(8);  // Ignorar
#   std::cout << "\nMedia de flotantes y umbral\n\n";
#   float acumulado = 0.0;
#   int numValores = 0;
#   float valor;
#   do {
#     std::cout << "Introduce valor (0.0 para terminar): ";
#     std::cin >> valor;
#     if(valor != 0.0) {
#       numValores++;
#     }
#     acumulado += valor;
#   } while(valor != 0.0);

#   if (numValores > 0) {
#     float media = acumulado / (float)numValores;
#     std::cout << "\nSe introdujeron " << numValores
#         << " valores. Su media es " << media;
#     if (media > 1.5) {
#       std::cout << "\nSI ";
#     } else {
#       std::cout << "\nNO ";
#     }
#     std::cout << "se supera el umbral";
#   } else {
#     std::cout << "\nNo se introdujo ningún valor";
#   }

#   std::cout << "\n\nTerminamos\n";
# }

	.data
strTitulo:	.asciiz	"\nMedia de flotantes y umbral\n\n"
strIntroVal:	.asciiz	"Introduce valor (0.0 para terminar): "
strSeIntro:	.asciiz	"\nSe introdujeron "
strValoresSuM:	.asciiz	" valores. Su media es "
strSI:		.asciiz	"\nSI "
strNO:		.asciiz	"\nNO "
strSeSupera:	.asciiz	"se supera el umbral"
strNoIntrodujo:	.asciiz	"\nNo se introdujo ningún valor"
strTermina:	.asciiz	"\n\nTerminamos\n"
	.text
	# Tabla de variables a registros
	# valor -> $f23
	# acumulado -> $f21
	# numValores -> $s1
	# media -> $f20
	
main:
	
	# std::cout << "\nMedia de flotantes y umbral\n\n";
	li $v0, 4
	la $a0, strTitulo
	syscall
	
	# float acumulado = 0.0;
	li.s $f21, 0.0
	# int numValores = 0;
	li $s1, 0
	
	
inicio_while:
	#  std::cout << "Introduce valor (0.0 para terminar): ";
	li $v0, 4
	la $a0, strIntroVal
	syscall

	# std::cin >> valor;
	li $v0, 6
	syscall
	mov.s $f23, $f0
	
	li.s $f5, 0.0  # $f5 = 0.0 
	# if $f4 != 0.0, entonces, se incrementa $s1 
	c.eq.s $f23, $f5
	bc1f inicio_if 
	# salto 
	j fin_if
	
	
inicio_if:
	# numValores++; 
	addi $s1, 1
	
	
fin_if: 
	# acumulado += valor;
	add.s $f21, $f21, $f23
	
	li.s $f5, 0.0  # $f5 = 0.0 
	# Si $f23 != 0.0, seguimos dentro del while
	c.eq.s $f23, $f5
	bc1f inicio_while
	
	
if_1:
	# Si $s1 <= 0, saltamos ha else_1 #if (numValores > 0) {
	blez $s1, else_1
	# Pasamos de entero a flotantes
	mtc1 $s1, $f5
	cvt.s.w $f5, $f5
	#     float media = acumulado / (float)numValores;
	div.s $f20, $f21, $f5  
	
	#     std::cout << "\nSe introdujeron ";
	li $v0, 4
	la $a0, strSeIntro
	syscall
	
	# std::cout << numValores;
	move $a0, $s1
	li $v0, 1
	syscall
	
	#  std::cout << " valores. Su media es ";
	li $v0, 4
	la $a0, strValoresSuM
	syscall
	
	#  std::cout << media;
	mov.s $f12, $f20
	li $v0, 2
	syscall
	
	
if_2:
	# Si la media <= 1.5 salta al else_2
	li.s $f6, 1.5  # $f6 = 1.5
	c.le.s $f20, $f6
	bc1t else_2
	
	# std::cout << "\nSI ";
	li $v0, 4
	la $a0, strSI
	syscall
	# salto
	j mensaje
	
	
else_2:
	
	# std::cout << "\nNO ";
	li $v0, 4
	la $a0, strNO
	syscall


mensaje:
	# std::cout << "se supera el umbral";
	li $v0, 4
	la $a0, strSeSupera
	syscall

	j fin_programa
	
	
else_1:
	#     std::cout << "\nNo se introdujo ningún valor";
	li $v0, 4
	la $a0, strNoIntrodujo
	syscall
	
	
fin_programa:
	#   std::cout << "\n\nTerminamos\n";
	li $v0, 4
	la $a0, strTermina
	syscall
	
	# Termina el programa
	li $v0, 10
	syscall
	
	


	
	
