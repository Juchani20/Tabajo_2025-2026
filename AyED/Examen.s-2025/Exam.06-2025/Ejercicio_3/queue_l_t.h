#pragma once
#include "dll_t.h" // ¡Importamos tu lista!
#include "vector_t.h"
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


int precedencia(char op) {
    if (op == '^') return 3;
    if (op == '*' || op == '/') return 2;
    if (op == '+' || op == '-') return 1;
    return 0;
}

// Ejercicio_3:
queue_l_t<char> infixToPostfix(const vector_t<char>& expr) {
  stack_l_t<char> pila;
  queue_l_t<char> lista;

  for(int i = 0; i < expr.get_size(); i++) {
    char c = expr.at(i);
    if(isdigit(c)) {
      lista.push(c);
    } else {
      while(!pila.empty() && precedencia(pila.top()) >= precedencia(c)) {
        lista.push(pila.top());
        pila.pop();
      }
      pila.push(c);
    }
  }
  while(!pila.empty()) {
    lista.push(pila.top());
    pila.pop();
  }
  return lista;
}


