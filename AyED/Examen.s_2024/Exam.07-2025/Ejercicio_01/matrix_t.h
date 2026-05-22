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

  // Ejercicio 1:
  void trasponer_iterativa();
  void trasponer_recursiva_aux(int i, int j);
  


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

// Ejercicio 1:
template<class T>
void matrix_t<T>::trasponer_iterativa() {
  assert(get_m()==get_n());
  for(size_t i = 2; i <= get_m(); i++) {
    for(size_t j = 1; j < i; j++) {
      T temp = at(i,j);
      at(i,j) = at(j,i);
      at(j,i) = temp; 
    }
  }
}

template<class T>
void matrix_t<T>::trasponer_recursiva_aux(int i, int j) {
  if(i == get_m()) {
    return;
  }
  T temp = at(i,j);
  at(i,j) = at(j,i);
  at(j,i) = temp;
  if(j < get_m()) {
    trasponer_recursiva_aux(i,j+1);
  }
  trasponer_recursiva_aux(i+ 1,i+2);
}

