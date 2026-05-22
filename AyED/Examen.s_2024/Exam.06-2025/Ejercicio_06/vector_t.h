#pragma once

#include<iostream>
#include<cassert>

using namespace std;

template<class T>
class vector_t {

  public:
    // 1. Constructor: Mejor poner primero la izquierda (l) y luego la derecha (r)
    vector_t(int l, int r) : l_(l), r_(r) {
      v_ = new T[get_size()];
    }

    // Destructor: Imprescindible para evitar fugas de memoria al destruir el objeto
    ~vector_t() {
      if(v_ != NULL) delete[] v_;
    }

    // Getters
    T &at(int pos) {return v_[pos - l_];}
    
    // 2. Necesitamos esta versión const para poder leer de 'v' y 'w' en la suma
    const T &at(int pos) const {return v_[pos - l_];}
    
    int get_size() const {return r_ - l_ + 1;}

    // Metodo:
    void suma(const vector_t<T> &v, const vector_t<T> &w) {
      // Calculamos los nuevos límites
      int nuevo_l = (v.l_ < w.l_) ? v.l_ : w.l_; 
      int nuevo_r = (v.r_ > w.r_) ? v.r_ : w.r_; 

      // 3. Fuga de memoria evitada: Borramos el array viejo antes de redimensionar
      if(v_ != NULL) {
        delete[] v_;
      }

      // Actualizamos atributos y creamos la nueva memoria
      l_ = nuevo_l;
      r_ = nuevo_r;
      v_ = new T[get_size()];

      // 4. Cambiamos 'size_t' por 'int' y '<' por '<='
      for (int i = l_; i <= r_; i++) {
        at(i) = 0;
      }
      for(int i = v.l_; i <= v.r_; i++) {
        at(i) += v.at(i);
      }
      for(int i = w.l_; i <= w.r_; i++) { // Corregida la W mayúscula
        at(i) += w.at(i);
      }
    }

  private:
    // 5. Los índices siempre deben ser números enteros, nunca genéricos T
    int l_;
    int r_;
    T *v_;

};