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

    // Getter
    dll_nodo_t<T>* get_head() const {return head; }

    // Métodos básicos de información
    bool empty() const {return head_ == NULL;}
    int get_size() const {return sz_;}

    void insert_head(dll_nodo_t<T>* n);
    void insert_tail(dll_nodo_t<T>* n);

    dll_nodo_t<T>* extract_head();
    dll_nodo_t<T>* extract_tail();

    void extract(dll_nodo_t<T>* nodo);
    void remove(dll_nodo_t<T>* n);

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
  if (empty()) {
    n->set_next(NULL);
    n->set_prev(NULL);
    tail_ = n;
  } else {
    n->set_next(head_);
    n->set_prev(NULL);
    head_->set_prev(n);
  }
  head_ = n;
  sz++;
}

template <class T>
void dll_t<T>::insert_tail(dll_nodo_t<T>* n) {
  assert(n != NULL);

  if (empty()) {
    n->set_next(NULL);
    n->set_next(NULL);
    head_ = n;
  } else {
    n->set_prev(tail_);
    n->set_next(NULL);
    tail_->set_next(n);
  }
  tail_ = n;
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
dll_nodo_t<T>* dll_t<T>::extract_tail() {
  assert(!empty());
  dll_nodo_t<T>* aux = tail_;
  if(head_ == tail_) {
    head_ = NULL;
    tail_ = NULL;
  } else {
    tail_ = tail_ -> get_prev();
    tail_ -> set_next(NULL);
    aux -> set_prev(NULL);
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

//Ejercico 5:
void merge(dll_t<int>& L1, dll_t<int>& L2, dll_t<int>& R) {
  assert(R.empty());
  dll_nodo_t<int>* aux1 = L1.get_head();
  dll_nodo_t<int>* aux2 = L2.get_head();

  while(aux1 != NULL && aux2 != NULL) {

    if (aux1->get_data() < aux2->get_data()) {
      dll_nodo_t<int>* aux3 = new dll_nodo_t<int>(aux1->get_data());
      R.insert_tail(aux3);
      aux1 = aux1->get_next();
    } else {
      dll_nodo_t<int>* aux3 = new dll_nodo_t<int>(aux2->get_data());
      R.insert_tail(aux3);
      aux2 = aux2->get_next();
    }

  }

  while(aux1 != NULL) {
    dll_nodo_t<int>* aux3 = new dll_nodo_t<int>(aux1->get_data());
    R.insert_tail(aux3);
    aux1 = aux1->get_next();
  }

  while(aux2 != NULL) {
    dll_nodo_t<int>* aux3 = new dll_nodo_t<int>(aux2->get_data());
    R.insert_tail(aux3);
    aux2 = aux2->get_next();
  }
}
