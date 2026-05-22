#ifndef XX0_H
#define XX0_H

#include <iostream>

class Racional {
  public:
    Racional() : numerador_(0), denominador_(1) {}
    Racional(int numerador, int denominador) : numerador_(numerador), denominador_(denominador) {}
    //Getters:
    int obtener_numerador() const {return numerador_; }
    int obtener_denominador() const {return denominador_; }
    //Setters:
    void ajustar_numerador(int numerador) { numerador_ = numerador; }
    void ajustar_denominador(int denominador) { denominador_ = denominador; }
    //Metodos:
    Racional suma_racional(const Racional& otro) const;
    Racional resta_racional(const Racional& otro) const;
    Racional multiplicacion_racional(const Racional& otro) const;
    Racional divisicion_racional(const Racional& otro) const;
    bool comparar_racionales(const Racional& otro) const;
   
  private:
    int numerador_;
    int denominador_;
};
std::istream& operator >>(std::istream& entrada, Racional& r);
std::ostream& operator <<(std::ostream& salida, const Racional& r);

#endif 