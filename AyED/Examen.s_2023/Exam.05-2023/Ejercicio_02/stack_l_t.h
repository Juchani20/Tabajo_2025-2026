#pragma once
#include "sll_node_t.h" 
#include <cassert>

template <class T>
class stack_l_t {
  public:
  stack_l_t() : l_() {}

  // Metodos:
  bool empty() {return l_.empty();}

  void push(const T data) { 
    sll_nodo_t<T>* n = new sll_nodo_t<T>(data);
    assert(n != NULL);
    l_.push_front(n);
  }
  void pop() {
    assert(!empty());
    delete l_.get_head();
  }
  const T& top() const {
    return l_.get_head()->get_data();
  }

  private:
  sll_t<T> l_;
};

int sumaElementos(stack_l_t<int>& p) {
  if(p.empty()) {
    return 0;
  }

  int val = p.top();
  p.pop();

  return val + sumaElementos(p);
}
