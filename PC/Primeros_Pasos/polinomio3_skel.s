#// Programa para evaluar polinomio tercer grado

# #include <iostream>
# #include <iomanip>

# int main(void) {
#   std::cout << std::fixed << std::setprecision(8);  // Ignorar
#   float a,b,c,d;
#   std::cout << "\nEvaluacion polinomio f(x) = a x^3 + b x^2 + c x + d"
#             << " en un intervalo [r,s]\n";
#   std::cout << "\nIntroduzca coeficiente a: ";
#   std::cin >> a;
#   std::cout << "Introduzca coeficiente b: ";
#   std::cin >> b;
#   std::cout << "Introduzca coeficiente c: ";
#   std::cin >> c;
#   std::cout << "Introduzca coeficiente d: ";
#   std::cin >> d;
#   int r,s;
#   do {
#     std::cout << "\nLímite inferior r: ";
#     std::cin >> r;
#     std::cout << "Límite superior s: ";
#     std::cin >> s;
#   } while (r > s);

#   for (int x = r ; x <= s ; x++) {
#     // float f = x*x*x*a + x*x*b + x*c + d;
#     float f = d;
#     f += x*c;
#     f += x*x*b;
#     f += x*x*x*a;
#     if (f >= 2.5) {
#       std::cout << "\nf(" << x << ") = " << f;
#     }
#   }
#   std::cout << "\n\nTermina el programa\n";
# }

	.data
strTitulo:	.ascii	"\nEvaluacion polinomio f(x) = a x^3 + b x^2 + c x + d"
		.asciiz	" en un intervalo [r,s]\n"
strIntroA:	.asciiz	"\nIntroduzca coeficiente a: "
strIntroB:	.asciiz	"Introduzca coeficiente b: "
strIntroC:	.asciiz	"Introduzca coeficiente c: "
strIntroD:	.asciiz	"Introduzca coeficiente d: "

strIntroR:	.asciiz	"\nLímite inferior r: "
strIntroS:	.asciiz	"Límite superior s: "

stdNoImprimir:  .asciiz "no imprimir\n"
strF:		.asciiz	"\nf("
strIgual:	.asciiz	") = "
strTermina:	.asciiz	"\n\nTermina el programa\n"

limite:  .float 2.5

	.text

main:
	# std::cout << "\nEvaluacion polinomio f(x) = a x^3 + b x^2 + c x + d en un intervalo [r,s]\n";
	li $v0, 4
	la $a0, strTitulo
	syscall

	# std::cout << "\nIntroduzca coeficiente a: ";
	li $v0, 4
	la $a0, strIntroA
	syscall

	# std::cin >> a;
	li $v0, 6
	syscall
	mov.s $f21, $f0

	# std::cout << "\nIntroduzca coeficiente b: ";
	li $v0, 4
	la $a0, strIntroB
	syscall

	# std::cin >> b;
	li $v0, 6
	syscall
	mov.s $f22, $f0

	# std::cout << "\nIntroduzca coeficiente c: ";
	li $v0, 4
	la $a0, strIntroC
	syscall

	# std::cin >> b;
	li $v0, 6
	syscall
	mov.s $f23, $f0

	# std::cout << "\nIntroduzca coeficiente d: ";
	li $v0, 4
	la $a0, strIntroD
	syscall

	# std::cin >> b;
	li $v0, 6
	syscall
	mov.s $f24, $f0

while:
	# std::cout << "\nLímite inferior r: ";
	li $v0, 4
	la $a0, strIntroR
	syscall

	# std::cin >> r;
	li $v0, 5
	syscall
	move $s1, $v0

	# std::cout << "Límite superior s: ";
	li $v0, 4
	la $a0, strIntroS
	syscall

	# std::cin >> s;
	li $v0, 5
	syscall
	move $s2, $v0

	# while (r > s);
	bgt $s1, $s2, while


for:
	# Pasamos $s1 a $f4
	mtc1 $s1, $f4
	cvt.s.w $f4, $f4

	bgt $s1, $s2, fin_programa
	# float f = d;
	mov.s $f20, $f24

	# f += x*c;
	mul.s $f5, $f4, $f23
	add.s $f20, $f20, $f5

	# f += x*x*b;
	mul.s $f5, $f4, $f4
	mul.s $f5, $f5, $f22
	add.s $f20, $f20, $f5

	# f += x*x*x*a;
	mul.s $f5, $f4, $f4
	mul.s $f5, $f5, $f4
	mul.s $f5, $f5, $f21
	add.s $f20, $f20, $f5	

	# if (f >= 2.5)
	l.s $f4, limite
	c.le.s $f4, $f20
	bc1f salto

	# std::cout << "\nf(" << x << ") = " << f;
	li $v0, 4
	la $a0, strF
	syscall

	move $a0, $s1
	li $v0, 1
	syscall

	li $v0, 4
	la $a0, strIgual
	syscall

	mov.s $f12, $f20
	li $v0, 2
	syscall

	j salto

salto:
	addi $s1, 1
	j for

fin_programa:
	# std::cout << "\n\nTermina el programa\n";
	li $v0, 4
	la $a0, strTermina
	syscall

	# Finaliza el programa
	li $v0, 10
	syscall









