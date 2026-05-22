#pragma once

#include"vector_t.h"

#include<iostream>
#include<cassert>

using namespace std;

template<class T>
class matrix_t{

  public:
  matrix_t(const int = 0, const int = 0);
  ~matrix_t();

  void resize(const int, const int);

  //Getters and Setters
  int get_m() const;
  int get_n() const;

  //Operadores
  T& at(const int, const int);
  T& operator()(const int, const int);

  const T& at(const int, const int) const;
  const T& operator()(const int, const int) const;

  //Operadores de entrada y salida
  void write(ostream& os = cout) const;
  void read(istream& is = cin);

  // Metodos extras
  void get_diagonal() const;
  void get_triangulo_superior() const;
  void get_triangulo_inferior() const;
  T calcular_traza(const matrix_t<T>& A);
  bool es_identidad() const;
  void hacer_triangular_superior();
  bool es_diagonal() const;

  // Ejecicio_2:
  int producto_escalar(int i, int j) const;
  int contar_perpendiculares_iterativo() const;
  int contar_perpendiculares_recursivo() const;
  void contar_perpendicular_aux(int i, int j, int &contador) const;


  private:
  int m_;
  int n_;
  vector_t<T> v_;

  int pos(const int, const int) const;

};

template<class T>
matrix_t<T>::matrix_t(const int m, const int n) {
  m_ = m;
  n_ = n;
  v_.resize(m_* n_);
}

template<class T>
matrix_t<T>::~matrix_t() {}

template<class T>
void matrix_t<T>::resize(const int m, const int n) {
  assert(m > 0 && n > 0);
  m_ = m;
  n_ = n;
  v_.resize(m_ * n_);
}

template<class T>
inline int matrix_t<T>::get_m() const {
  return m_;
}

template<class T>
inline int matrix_t<T>::get_n() const {
  return n_;
}

template<class T>
T& matrix_t<T>::at(const int i, const int j) {
  assert(0 < i && i <= get_m());
  assert(0 < j && j <= get_n());
  return v_[pos(i,j)];
}

template<class T>
T& matrix_t<T>::operator()(const int i, const int j) {
  return at(i,j);
}

template<class T>  
const T& matrix_t<T>::at(const int i, const int j) const {
  assert(0 < i && i <= get_m());
  assert(0 < j && j <= get_n());
  return v_[pos(i,j)];
}

template<class T>
const T& matrix_t<T>::operator()(const int i, const int j) const {
  return at(i,j);
}

template<class T>
int matrix_t<T>::pos(const int i, const int j) const {
  assert(i > 0 && i <= get_m());
  assert(j > 0 && j <= get_n());
  return (i - 1) * get_n() + (j - 1);
}

template<class T>
void matrix_t<T>::write(ostream& os) const {
  os << get_m() << "X" << get_n() << ":\n";
  for (int i = 1; i <= get_m(); i++) {
    for (int j = 1; j <= get_n(); j++) {
      os << at(i,j) << "\t";
    }
    os << "\n";
  }
  os << endl;
}
  
template<class T>
void matrix_t<T>::read(istream& is) {
  int m, n;
  is >> m >> n;
  resize(m, n);
  for (int i = 1; i <= get_m(); ++i) {
    for (int j = 1; j <= get_n(); ++j) {
      is >> at(i, j);
    }
  }
}


// Recorrido de la diagonal principal/secundaria
// Es mejor usar un unico bucle para sacar la diagonal
// for (int i = 1; i <= get_m(); i++) {
//   cout << at(i,i) << " ";
// }
// cout << endl;
template<class T>
void matrix_t<T>::get_diagonal() const {
  cout << "Recorrido de la diagonal principal/secundaria:\n";
  for (int i = 1; i <= get_m(); i++) {
    for (int j = 1; j <= get_n(); j++) {
      if (i == j) {
        cout << at(i,j) << "\t";
      } else {
        cout << "\t";
      }
    }
    cout << endl;
  }
}

// Recorrido de la submatriz triangular inferior/superior
template<class T>
void matrix_t<T>::get_triangulo_superior() const {
  cout << "Recorrido de la submatriz triangular inferior:\n";
  for (int i = 1; i <= get_m(); i++) {
    for (int j = 1; j <= i; j++) {
      cout << at(i,j) << "\t";
    }
    cout << "\n";
  }
}


template<class T>
void matrix_t<T>::get_triangulo_inferior() const {
  cout << "Recorrido de la submatriz triangular superior:\n";
  for (int i = 1; i <= get_m(); i++) {
    for (int j = i; j <= get_m(); j++) {
      cout << at(i,j) << "\t";
    }
    cout << "\n";
  }
}

template<class T>
T matrix_t<T>::calcular_traza(const matrix_t<T>& A) {
  T suma = 0.0;
  for (size_t i = 1; i <= A.get_m(); i++) {
    suma += A.at(i,i);
  }
  return suma;
}

template<class T>
bool matrix_t<T>::es_identidad() const {
    
    for (size_t i = 1; i <= get_m(); i++) {
      if (at(i,i) != 1) {
          return false;
        }
      for (size_t j = i + 1; j <= get_n(); j++) {
        if (at(i,j) != 0 || at(j,i) != 0) {
          return false;
        }
      }
    }
    return true;
}

template<class T>
void matrix_t<T>::hacer_triangular_superior() {
  for (int i = 2; i <= get_m(); i++) {
    for (int j = 1; j < i; j++) {
        at(i,j) = 0;
      
    }
  }  
}


template<class T>
bool matrix_t<T>::es_diagonal() const {
    for (size_t i = 1; i <= get_m(); i++) {
      for (size_t j = i + 1; j <= get_n(); j++) {
        if (at(i,j) != 0 || at(j,i) != 0) {
          return false;
        }
      }
    }
    return true;
}

// Ejecicio_2:

// A)
template<class T>
int matrix_t<T>::producto_escalar(int i, int j) const  {
  assert(get_m() == get_n());

  int producto = 0;
  for(size_t z = 1; z <= get_m(); i++) {
    producto += at(i,z) * at(j,z);
  }
  return producto;
}

// B)
template<class T>
int matrix_t<T>::contar_perpendiculares_iterativo() const { 
  int contador = 0;
  for(int i = 1; i <= get_m(); i++) {
    for(int j = 1 + i; j <= get_m(); j++) {
      if(producto_escalar(i,j) == 0) {
        contador++;
      }
    }
  }
  return contador;
}

// C)
template<class T>
int matrix_t<T>::contar_perpendiculares_recursivo() const {
  int count = 0;
  contar_perpendicular_aux(1,2,count);
  return count;

}

template<class T>
void matrix_t<T>::contar_perpendicular_aux(int i, int j, int &contador) const {
  if(i == get_m()) {
    return;
  }
  if(producto_escalar(i,j) == 0) {
    contador++;
  }
  if(j < get_n()) {
    contar_perpendicular_aux(i,j+1,contador);
  } else {
    contar_perpendicular_aux(i+1,i+2,contador);
  }

}
















