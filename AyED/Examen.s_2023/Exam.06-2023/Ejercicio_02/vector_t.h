#pragma once

#include<iostream>
#include<cassert>
#include <vector>
#include<stack_l_t.h>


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



// Ejercicio 2:

bool es_palindroma(const vector_t<char>& cadena) {
  assert(cadena.get_size() != 0);
  stack_l_t<char> pila;
  int sz = cadena.get_size();

  for(size_t i = 0; i < sz/2; i++) {
    pila.push(cadena.at(i));
  }
  if (sz % 2 == 0) {
    for(size_t i = sz/2; i < sz; i++) {
      char c = pila.top();
      pila.pop();
      if(c != cadena.at(i)) {
        return false;
      }
    }
  } else {
    for(size_t i = sz/2 + 1; i < sz; i++) {
      char c = pila.top();
      pila.pop();
      if(c != cadena.at(i)) {
        return false;
      }
    }
  }
  return true;
}

// Otra forma:
bool es_palindroma(const vector_t<char>& cadena) {
  stack_l_t<char> pila;
  int i = 0;
  while(i < cadena.get_size() / 2) {
    pila.push(cadena.at(i));
    i++;
  }
  if(cadena.get_size() % 2 != 0) {
    i++;
  }
  while(i < cadena.get_size()) {
    if(pila.top() != cadena.at(i)) return false;
    pila.pop();
    i++;
  }
  return true;
}





















