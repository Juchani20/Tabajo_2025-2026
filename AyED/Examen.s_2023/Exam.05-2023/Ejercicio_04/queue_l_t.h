#pragma once
#include "dll_t.h" // ¡Importamos tu lista!
#include <cassert>
#include "stack_l_t.h"
 
template <class T>
class queue_l_t {

  public:
    queue_l_t() : l_() {}
    ~queue_l_t() {}

    // Métodos de información
    bool empty() const { return l_.empty(); }
    int size() const { return l_.get_size(); }

    // Operaciones de la Cola
    void push(const T& dato);
    void pop();
    const T& front() const;
    const T& back() const; 

    // Ejercicios:
    void to_base(const unsigned n, const unsigned short b, queue_l_t<unsigned>& q);


  private:
    dll_t<T> l_;

};

template <class T>
void queue_l_t<T>::push(const T& dato) {
  dll_nodo_t<T>* n = new dll_nodo_t<T>(dato);
  assert(n != NULL);
  l_.insert_tail(n);
}

template <class T>
void queue_l_t<T>::pop() {
  assert(!empty());
  delete l_.extract_head();
}

template <class T>
const T& queue_l_t<T>::front() const {
  assert(!empty());

  return l_.get_head()->get_data();
}

template <class T>
const T& queue_l_t<T>::back() const {
  assert(!empty());
  return l_.get_tail()->get_data();
}


// Ejercicio 4:
void to_base(const unsigned n, const unsigned short b, queue_l_t<unsigned>& q) {
  if(n<b) {
    // Añadimos el ultimo valor(resto)
    q.push(n);
    return;
  }
  to_base(n/b,b,q);
  q.push(n % b);
}





