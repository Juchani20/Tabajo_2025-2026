#pragma once
#include <iostream>
#include <cassert>

using namespace std;

// ==========================================
// CLASE NODO
// ==========================================
template <class T>
class dll_nodo_t {
  public:
    dll_nodo_t(const T& data) : data_(data), next_(NULL), prev_(NULL) {}
    ~dll_nodo_t() {} // Corregido: faltaba la _t

    // Getters:
    T get_data() const { return data_; }
    dll_nodo_t<T>* get_next() const { return next_; }
    dll_nodo_t<T>* get_prev() const {return prev_; }

    // Setters:
    void set_data(const T& data) { data_ = data; }
    void set_next(dll_nodo_t<T>* next) { next_ = next; }
    void set_prev(dll_nodo_t<T>* prev) {prev_ = prev; }

  private:
    dll_nodo_t<T>* prev_;
    dll_nodo_t<T>* next_;
    T data_;
};

// ==========================================
// CLASE LISTA
// ==========================================
template <class T>
class dll_t {

  public:
    dll_t() : head_(NULL), tail_(NULL), sz_(0) {}
    ~dll_t();

    // Métodos básicos de información
    bool empty() const {return head_ == NULL;}
    int get_size() const {return sz_;}

    void insert_head(dll_nodo_t<T>* n);
    void insert_tail(dll_nodo_t<T>* n);

    dll_nodo_t<T>* extract_head();
  
    void extract(dll_nodo_t<T>* nodo);
    void remove(dll_nodo_t<T>* n);

    // Ejercicio_5:
    bool palindrome(const dll_t<char>& string);
    

  private:
    dll_nodo_t<T>* head_;
    dll_nodo_t<T>* tail_;
    int sz_;
};

template <class T>
dll_t<T>::~dll_t(){
  while(!empty()) {
    delete extract_head();
  }
}

template <class T>
void dll_t<T>::insert_head(dll_nodo_t<T>* n) {
  assert(n != NULL);

  if (empty()) {
    head_ = n;
    tail_ = n;
  } else {
    n -> set_next(head_);
    head_ -> set_prev(n);
    head_ = n;
  }
  sz_++;
}

template <class T>
void dll_t<T>::insert_tail(dll_nodo_t<T>* n) {
  assert(n != NULL);

  if(empty()) {
    head_ = n;
    tail_ = n;
  } else {
    tail_ -> set_next(n);
    n -> set_prev(tail_);
    tail_ = n;
  }
  sz_++;
}

template <class T>
dll_nodo_t<T>* dll_t<T>::extract_head() {
  assert(!empty());
  dll_nodo_t<T>* aux = head_;
  if(head_ == tail_) {
    head_ = NULL;
    tail_ = NULL;
  } else {
    head_ = head_ -> get_next();
    head_ -> set_prev(NULL);
    aux -> set_next(NULL);
  }
  sz_--;
  return aux;
}


template <class T>
void dll_t<T>::extract(dll_nodo_t<T>* nodo) {
  assert(nodo != NULL);
  dll_nodo_t<T>* aux  = nodo;

  if (nodo == head_) {
    extract_head();
  } else if(nodo == tail_) {
    extract_tail();
  } else {
    aux -> get_next() -> set_prev(aux -> get_prev());
    aux -> get_prev() -> set_next(aux -> get_next());
    aux -> set_next(NULL);
    aux -> set_prev(NULL);
    sz_--;
  }
}

template <class T>
void dll_t<T>::remove(dll_nodo_t<T>* n) {
  extract(n);
  delete n;
}

// Ejercicio 5:
template <class T>
bool palindrome(const dll_t<char>& string) {
  assert(!string.empty());
  dll_nodo_t<char>* aux1 = string.head_;
  dll_nodo_t<char>* aux2 = string.tail_;

  while(aux1 != aux2 && aux1->get_prev() != aux2) {
    if(aux1->get_data() != aux2->get_data()) {
      return false;
    }
    aux1 = aux1->get_next();
    aux2 = aux2->get_prev();
  }
  return true;
}




