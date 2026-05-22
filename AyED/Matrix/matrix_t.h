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
  T suma_total(void) const;
  T sum_diagonal(void) const;
  void get_diagonal() const;

  T suma_tria_inf_diag() const;
  T suma_tria_inf() const;

  T suma_tria_sup_diag() const;
  T suma_tria_sup() const;

  void get_triangulo_superior() const;
  void get_triangulo_inferior() const;

  void traspuesta_cuadrada();
  void producto(const matrix_h &A, const matrix_h &B);

  void swap_rows(const size_t i, const size_t j);
  void swap_cols(const size_t i, const size_t j);

  void mult_row(const size_t i, const double k);
  void mult_col(const size_t j, const double k);

  void suma(const matrix_t<T> &A, const matrix_t<T> &B);
  void producto(const matrix_t<T> &A, const matrix_t<T> &B);


  T calcular_traza(const matrix_t<T>& A);
  bool es_identidad() const;
  bool es_diagonal() const;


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


template<class T>
T matrix_t<T>::suma_total(void) const {
  T sum = 0;

  for (size_t i = 1; <= get_m(); i++) {
    for (size_t j = 1; <= get_n(); j++) {
      sum += this->at(i,j);
    }
  }
  return sum;
}

template<class T>
T matrix_t<T>::sum_diagonal(void) const {
  assert(get_m() == get_n());
  T sum = 0;

  for (size_t i = 1; i <= get_m(); i++) {
    sum += this->at(i, i);
  }
  return sum;
}


template<class T>
void matrix_t<T>::get_diagonal() const {
  assert(get_m() == get_n());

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


template<class T>
T matrix_t<T>::suma_tria_inf_diag() const {
  T sum = 0;

  for (size_t i = 1; i <= get_m(); i++) {
    for (size_t j = 1; j <= i; j++) {
      sum += this->at(i, j);
    }
  }
  return sum;
}

template<class T>
T matrix_t<T>::suma_tria_inf() const {
  T sum = 0;

  for (size_t i = 2; i <= get_m(); i++) {
    for (size_t j = 1; j < i ; j++) {
      sum += this->at(i, j);
    }
  }
  return sum;
}

template<class T>
T matrix_t<T>::suma_tria_sup_diag() const {
  T sum = 0;

  for (size_t i = 1; i <= get_m(); i++) {
    for (size_t j = i; j <= get_n() ; j++) {
      sum += this->at(i, j);
    }
  }
  return sum;
}

template<class T>
T matrix_t<T>::suma_tria_sup() const {
  T sum = 0;

  for (size_t i = 1; i <= get_m(); i++) {
    for (size_t j = i + 1; j <= get_n(); j++) {
      sum += this->at(i, j);
    }
  }
  return sum;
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
void matrix_t<T>::traspuesta_cuadrada() {
  for (size_t i = 1; i <= get_m(); i++) {
    for (size_t j = 1 + 1; j <= get_n(); j++) {
      T tem = this->at(i,j);
      this->at(i,j) = this->at(j,i);
      this->at(j,i) = tem;
    }
  }
}


template<class T>
void matrix_t<T>::swap_rows(const size_t i, const size_t j) {
  assert(i >= 1 && i <= get_m());
  assert(j >= 1 && j <= get_m());
 
  for (size_t col = 1; col <= get_n(); col++) {
    T aux = this->at(i, col);
    this->at(i, col) = this->at(j, col);
    this->at(j, col) = aux; 
  }
}

template<class T>
void matrix_t<T>::swap_cols(const size_t i, const size_t j) {
  assert(i >= 1 && i <= get_n());
  assert(j >= 1 && j <= get_n());

  for (size_t fil = 1; fil <= get_m(); fil++) {
    T aux = this->at(fil, i);
    this->at(fil, i) = this->at(fil, j);
    this->at(fil, j) = aux; 
  }
}


template<class T>
void matrix_t<T>::mult_row(const size_t i, const double k) {
  assert(i >= 1 && i <= get_m());

  for (size_t x = 1; x <= get_n(); x++) {
    this->at(i,x) *= k;
  }
}

template<class T>
void matrix_t<T>::mult_col(const size_t j, const double k) {
  assert(i >= 1 && i <= get_m());

  for (size_t x = 1; x <= get_n(); x++) {
    this->at(x,j) *= k;
  }
}

template<class T>
void matrix_t<T>::suma(const matrix_t<T> &A, const matrix_t<T> &B) {
  assert(A.get_m() == B.get_m());
  assert(A.get_n() == B.get_n());
  assert(A.get_m() == this->get_m() && A.get_n() == this->get_n());

  for (size_t i = 1; i <= A.get_m(); i++) {
    for (size_t j = 1; j <= A.get_n(); j++) {
      this->at(i,j) = A.at(i,j) + B.at(i,j);
    }
  }
}

template<class T>
void matrix_t<T>::producto(const matrix_t<T> &A, const matrix_t<T> &B) {
  // Comprobamos
  assert(A.get_n() == B.get_m());
  // Redefino el tamaño de la matriz resultante
  this->resize(A.get_m(), B.get_n());

  for (size_t i = 1; i <= this->get_m(); i++) {
    for (size_t j = 1; j <= this->get_n(); j++) {
      this->at(i,j) = 0;

      for(size_t k = 1; k <= A.get_n(); k++) {
        at(i,j) += A.at(i,k) * B.at(k,j);
      }
      
    }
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




