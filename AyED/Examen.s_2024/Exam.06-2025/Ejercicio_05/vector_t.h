#pragma once

#include<iostream>
#include<cassert>
#include <vector>


using namespace std;

template<class T>
class vector_t {

  public:
    // Constructor
    vector_t(const int n = 0);
    // Destructor
    ~vector_t();

    // Getters
    T get_value(const int i) const;
    int get_size() const;

    // Setters
    void resize(const int tam);

    // Operator
    T& at(const int i);
    T& operator[](const int i);

    // Operator-const
    const T& at(const int i) const;
    const T& operator[](const int i) const;

    //Operadores entrada y salida
    void write(ostream& os = cout) const;
    void read(istream& is = cin);

    // Ejercicio 5:
    int rsearch(int i, int d, const T& x);


  private:
    T *v_;
    int sz_;

    void build();
    void destroy();
};

template <class T>
void vector_t<T>::build() {
  v_ = NULL;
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

// Esta no es lo que piden
template<class T>
int vector_t<T>::rsearch(int i, int d, const T& x) {
  if(i <= d) {
    int c = (i+d) / 2;
    if(at(c) == x) return c;
    if(at(c) < x) return rsearch(c + 1,d,x);
    if(at(c) > x) return rsearch(i,c - 1,x);
  }else {
    return -1;
  }
}

// Ejercicio 5:
template<class T>
int vector_t<T>::rsearch(int i, int d, const T& x) {
  if (i >= d) {
    return -1;
  }

  if(at(i) == x) {
    return i;
  }
  return rsearch(i+1,d,x);
}





















