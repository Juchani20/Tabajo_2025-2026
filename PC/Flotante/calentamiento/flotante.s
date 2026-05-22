 # Autor: Joel Juchani Vargas
 # Fecha: 2025-02-10

 # Registros que se usarán:
  # $s1: r (límite inferior)
  # $s2: s (límite superior)
  # $f20: constante 2.5
  # $f21: a
  # $f22: b
  # $f23: c
  # $f24: d
  # $f25: resultado de f(x)

  
  .data

strIntroduccion:  .asciiz "\nEvaluacion polinomio f(x) = a x^3 + b x^2 + c x + d en un intervalo [r,s]\n"
strValorA:  .asciiz "\nIntroduzca coeficiente a: "
strValorB:  .asciiz "\nIntroduzca coeficiente b: "
strValorC:  .asciiz "\nIntroduzca coeficiente c: "
strValorD:  .asciiz "\nIntroduzca coeficiente d: "
strLimiteInferior:  .asciiz "\nLímite inferior r: "
strLimiteSuperior:  .asciiz "\nLímite superior s: "
strSalida1:  .asciiz "\nf("
strSalida2:  .asciiz ") = "
strFin: .asciiz "\n\nTermina el programa\n"

const_1:  .float 2.5

  .text
main:

introducion:
# std::cout << "\nEvaluacion polinomio f(x) = a x^3 + b x^2 + c x + d en un intervalo [r,s]\n";
  li $v0, 4
  la $a0, strIntroduccion
  syscall

entradaValores:
  # std::cout << "\nIntroduzca coeficiente a: ";
  li $v0, 4
  la $a0, strValorA
  syscall
  # std::cin >> a;
  li $v0, 6
  syscall
  mov.s $f21, $f0 
  # std::cout << "Introduzca coeficiente b: ";
  li $v0, 4
  la $a0, strValorB
  syscall
  # std::cin >> b;
  li $v0, 6
  syscall
  mov.s $f22, $f0 
  # Mensaje: "\nIntroduzca coeficiente c: "
  li $v0, 4
  la $a0, strValorC
  syscall
  # std::cin >> c;
  li $v0, 6
  syscall
  mov.s $f23, $f0 
  # std::cout << "Introduzca coeficiente d: ";
  li $v0, 4
  la $a0, strValorD
  syscall
  # std::cin >> d;
  li $v0, 6
  syscall
  mov.s $f24, $f0



entradaLimites:
  # std::cout << "\nLímite inferior r: ";
  li $v0, 4
  la $a0, strLimiteInferior
  syscall
  # std::cin >> r;
  li $v0, 5
  syscall
  move $s1, $v0
  # std::cout << "Límite superior s: ";
  li $v0, 4
  la $a0, strLimiteSuperior
  syscall
  # std::cin >> s;
  li $v0, 5
  syscall
  move $s2, $v0
  # while (r <= s) {...}
  bge $s1, $s2, entradaLimites
  l.s $f20, const_1
bucle_for:
  bgt $s1, $s2, fin_programa
  # Convertir $s1 a float
  mtc1 $s1, $f4
  cvt.s.w $f4, $f4
  # Declarar variable resultante
  mov.s $f25, $f24
  # f += x*c;
  mul.s $f5, $f4, $f23
  # f += x*x*b;
  mul.s $f6, $f4, $f4
  mul.s $f6, $f6, $f22
  # f += x*x*x*a;
  mul.s $f7, $f4, $f4
  mul.s $f7, $f7, $f4
  mul.s $f7, $f7, $f21
  # f = a x^3 + b x^2 + c x + d
  add.s $f25, $f25, $f5
  add.s $f25, $f25, $f6
  add.s $f25, $f25, $f7
  # if (f < 2.5)
  c.lt.s $f25, $f20
  bc1t Salto
  # std::cout << "\nf(" << x << ") = " << f;
  li $v0, 4
  la $a0, strSalida1
  syscall
  # Imprime el valor de x
  move $a0, $s1
  li $v0, 1
  syscall
  # Imprime el mensaje ") = "
  li $v0, 4
  la $a0, strSalida2
  syscall
  # Imprime el valor de f
  mov.s $f12, $f25
  li $v0, 2
  syscall
Salto:
  # Incrementa x
  addi $s1, 1
  j bucle_for

fin_programa:
  # std::cout << "\n\nTermina el programa\n";
  li $v0, 4
  la $a0, strFin
  syscall
  # Finaliza el programa
  li $v0, 10
  syscall




