.data
# --- Textos del programa ---
msg_input:  .asciiz "Ingrese el rango (a b), con a <= b: \n"
msg_calc1:  .asciiz "\n1 / "
msg_calc2:  .asciiz " = "
msg_fin:    .asciiz "\nFIN DEL PROGRAMA.\n"

# --- Constantes matemáticas ---
# En C++, usas "1.0 / n". En MIPS, guardamos ese 1.0 en memoria 
# como .double para cargarlo luego en el coprocesador 1.
const_one:  .double 1.0

  .text

main:

do_while:

  # std::cout << "Ingrese el rango (a b), con a <= b: \n";
  li $v0, 4
  la $a0, msg_input
  syscall

  # std::cin >> a;
  li $v0, 5
  syscall
  move $a0, $v0

  # std::cin >> b;
  li $v0, 5
  syscall
  move $a1, $v0

  # Repetir la entradas de a y b si $a0 > $a1
  bgt $a0, $a1, do_while

  # Salto de funcion
  jal inverso_de_rango

  # std::cout << "\nFIN DEL PROGRAMA.\n";
  li $v0, 4
  la $a0, msg_fin
  syscall

  # Terminamos el programa
  li $v0, 10
  syscall


inverso_de_rango:

  # Guardamos la direccion del main en la pila
  addi $sp, $sp, -4
  sw $ra, 0($sp)

  # Indice i = $t1
  move $t1, $a0
  # Limite
  move $t2, $a1


for_inicio:

  # Si $t1 > $t2, se termina el bucle
  bgt $t1, $t2, for_fin
  # Pasamos el indice i al argumento $a2
  move $a2, $t1

  # Saltamos a la funcion inverso
  jal inverso
  mov.d $f12, $f0

  # std::cout << "\n1 / ";
  li $v0, 4
  la $a0, msg_calc1
  syscall

  # std::cout << i;
  move $a0, $t1
  li $v0, 1
  syscall

  # std::cout << " = ";
  li $v0, 4
  la $a0, msg_calc2
  syscall

  # std::cout << inv;
  li $v0, 3
  syscall

  # Salto interactivo
  addi $t1, 1
  j for_inicio


for_fin:

  # Cargamos la dirrecion del $ra
  lw $ra, 0($sp)
  addi $sp, $sp, 4

  # Saltamos al main
  jr $ra


inverso:

  # Pasamos el argumento $a2 a $t0
  move $t0, $a2

  # Convertimos de entero a flotante
  mtc1 $t0, $f4
  cvt.d.w $f4, $f4

  # Cargamos 1.0
  l.d $f6, const_one

  # 1.0 / n;
  div.d $f0, $f6, $f4

  # Saltamos a la funcion inverso_de_rango
  jr $ra










