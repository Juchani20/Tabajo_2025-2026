#include <iostream>
#include <cmath>

#include "xx0.h"

Racional Racional::suma_racional(const Racional& otro) const {
  int numerador = obtener_numerador() * otro.obtener_denominador() + otro.obtener_numerador() * obtener_denominador();
  int denominador = obtener_denominador() * otro.obtener_denominador();
  return Racional(numerador, denominador);
}

Racional Racional::resta_racional(const Racional& otro) const {
  int numerador = obtener_numerador() * otro.obtener_denominador() - otro.obtener_numerador() * obtener_denominador();
  int denominador = obtener_denominador() * otro.obtener_denominador();
  return Racional(numerador, denominador);
}

Racional Racional::multiplicacion_racional(const Racional& otro) const {
  int numerador = obtener_numerador() * otro.obtener_numerador();
  int denominador = obtener_denominador() * otro.obtener_denominador();
  return Racional(numerador, denominador);
}
Racional Racional::divisicion_racional(const Racional& otro) const {
  int numerador = obtener_numerador() * otro.obtener_denominador();
  int denominador = obtener_denominador() * otro.obtener_numerador();
  return Racional(numerador, denominador);
}
bool Racional::comparar_racionales(const Racional& otro) const {
  return obtener_numerador() * otro.obtener_denominador() == obtener_denominador() * otro.obtener_numerador();
}

std::istream& operator >>(std::istream& entrada, Racional& r) {
  int numerador;
  int denominador;
  char caracter;
  if (entrada >> numerador >> caracter && caracter == '/' && entrada >> denominador) {
    r.ajustar_numerador(numerador);
    r.ajustar_denominador(denominador);
  }
  return entrada;
}
std::ostream& operator <<(std::ostream& salida, const Racional& r) {
  return salida << r.obtener_numerador() << "/" << r.obtener_denominador();
}