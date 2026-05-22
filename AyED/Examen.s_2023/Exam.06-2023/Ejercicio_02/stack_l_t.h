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
  void mover_fondo_a_cima(stack_l_t<T>& pila);
  bool estan_balanceados(const std::string& texto);
  void ordenar_pila(stack_l_t<int>& pila);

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

// Ejercicios:
template<class T>
void mover_fondo_a_cima(stack_l_t<T>& pila) {
  if(pila.empty()) return;

  stack_l_t<T> aux_pila;
  while(!pila.empty()) {
    aux_pila.push(pila.top());
    pila.pop();
  }

  T fondo = aux_pila.top();
  aux_pila.pop();

  while(!aux_pila.empty()) {
    pila.push(aux_pila.top());
    aux_pila.pop();
  }  
  pila.push(fondo);
}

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

void ordenar_pila(stack_l_t<int>& pila) {
  if (pila.empty()) return;
  stack_l_t<int> aux;

  while(!pila.empty()) {
    aux.push(pila.top());
    pila.pop();
  }

  int val = aux.top();
  aux.pop();
  while(!aux.empty()) {
    if (val > aux.top()) {

    }
    pila.push(val);
    aux.pop();
  }


}