#pragma once
#include "dll_t.h" // ¡Importamos la lista que fabricaste!
#include <cassert>

template<class T>
class stack_l_t {

  public:
  stack_l_t() : l_() {}
  ~stack_l_t() {}

  bool empty() const {return l_.empty(); }

  // Operaciones de la pila
  void push(const T& dato);
  void pop();
  const T& top() const;

  // Ejercicios
  bool estan_balanceados(const std::string& texto);

  private:
    dll_t<T> l_;

};

template<class T>
void stack_l_t<T>::push(const T& dato) {
  dll_nodo_t<T>* n = new dll_nodo_t<T>(dato);

  assert(n != NULL);
  l_.insert_head(n);
}

template<class T>
void stack_l_t<T>::pop() {
  assert(!empty());

  delete l_.extract_head();
}

template<class T>
const T& stack_l_t<T>::top() const {
  assert(!empty());
  
  return l_.get_head()->get_data(); 

}

// Ejercicios 4:
bool estan_balanceados(const std::string& texto) {
  stack_l_t<char> pila;

  for (char c : texto) {
    if(c == '(' || c == '[' || c == '{') {
      pila.push(c);
    } else if(c == ')' || c == ']' || c == '}') {
      if(pila.empty()) return false;

      char ultimo = pila.top();
      pila.pop();

      if (c == ')' && ultimo != '(') return false;
      if (c == ']' && ultimo != '[') return false;
      if (c == '}' && ultimo != '{') return false;
    }

  }
  return pila.empty();

}




