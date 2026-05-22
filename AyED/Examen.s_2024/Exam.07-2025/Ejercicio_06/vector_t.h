#pragma once

#include <iostream>
#include <cassert>
#include <vector>

using namespace std;

// =================================================================
// CLASE VECTOR_T (VECTOR DENSO TEMPLATE)
// =================================================================
template<class T>
class vector_t {
  public:
    vector_t(const int n = 0);
    ~vector_t();

    T get_value(const int i) const;
    int get_size() const;
    void resize(const int tam);

    T& at(const int i);
    T& operator[](const int i);
    const T& at(const int i) const;
    const T& operator[](const int i) const;

    void write(ostream& os = cout) const;
    void read(istream& is = cin);

  private:
    T *v_;
    int sz_;

    void build();
    void destroy();
};

template <class T>
void vector_t<T>::build() {
  v = NULL;
  if (sz_ != 0) {
    v_ = new T[sz_];
    assert(v_ != NULL);
  }
}

template <class T>
void vector_t<T>::destroy() {
  if (v_ != NULL) {
    delete[] v_;
    v_ = NULL;
  }
  sz_ = 0;
}

template <class T>
vector_t<T>::vector_t(const int n) {
  sz_ = n;
  build();
}

template<class T>
vector_t<T>::~vector_t() {
  destroy();
}

template<class T>
inline T vector_t<T>::get_value(const int i) const {
  return v_[i];
}

template<class T>
inline int vector_t<T>::get_size() const {
  return sz_;
}

template<class T>
void vector_t<T>::resize(const int tam) {
  destroy();
  sz_ = tam;
  build(); 
}

template<class T>
T& vector_t<T>::at(const int i) {
  assert(0 <= i && i < get_size());
  return v_[i];
}

template<class T>
T& vector_t<T>::operator[](const int i) {
  return at(i);
}

template<class T>
const T& vector_t<T>::at(const int i) const{
  assert(0 <= i && i < get_size());
  return v_[i];
}

template<class T>
const T& vector_t<T>::operator[](const int i) const {
  return at(i);
}

template<class T>
void vector_t<T>::write(ostream& os) const {
  os << get_size() << ":\t";
  for (int i = 0; i < get_size(); i++) {
    os << at(i) << "\t";
  }
  os << "\n";
}
    
template<class T>
void vector_t<T>::read(istream& is) {
  int sz;
  is >> sz;
  resize(sz);
  for (int i = 0; i < get_size(); i++) {
    is >> at(i);
  }
}

// =================================================================
// 1. CLASE PARA LOS NODOS/PAREJAS DEL VECTOR DISPERSO
// =================================================================
class pair_t {
  public:
    pair_t() : inx_(-1), val_(0.0) {}
    pair_t(int inx, double val) : inx_(inx), val_(val) {}
    ~pair_t() {}

    int get_inx() const { return inx_; }
    double get_val() const { return val_; }

    void set(int inx, double val) {
      inx_ = inx;
      val_ = val;
    }

  private:
    int inx_;     
    double val_;  
};

// =================================================================
// 2. CLASE VECTOR DISPERSO (sparse_vector_t)
// =================================================================
class sparse_vector_t {
  public:
    sparse_vector_t(int n, int nz) : n_(n), nz_(nz), pv_(NULL) {
      if (nz_ > 0) {
        pv_ = new pair_t[nz_]; 
      }
    }

    ~sparse_vector_t() {
      if (pv_ != NULL) {
        delete[] pv_;
      }
    }

    pair_t& at(int i) {
      assert(i >= 0 && i < nz_);
      return pv_[i];
    }

    const pair_t& at(int i) const {
      assert(i >= 0 && i < nz_);
      return pv_[i];
    }

    // Cabecera con parámetro por defecto obligatoriamente aquí
    double scal_prod(const vector_t<double>& w, const int i = 0) const;

  private:
    int n_;       
    int nz_;      
    pair_t* pv_;  
};

// =================================================================
// IMPLEMENTACIÓN DEL MÉTODO DEL EXAMEN CORREGIDO
// =================================================================
double sparse_vector_t::scal_prod(const vector_t<double>& w, const int i) const {
  // CORRECCIÓN 1: Usamos 'get_size()' en lugar de 'size()' para coincidir con tu clase vector_t
  assert(n_ == w.get_size()); 
  
  // CORRECCIÓN 2: Usamos el atributo 'nz_' como límite, que es el tamaño real del array disperso
  if (i == nz_) return 0; 
  
  // RECURSIVIDAD: Multiplicación e incremento de i
  return at(i).get_val() * w[at(i).get_inx()] + scal_prod(w, i + 1);
}