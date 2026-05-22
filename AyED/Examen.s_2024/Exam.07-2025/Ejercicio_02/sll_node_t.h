#pragma once
#include <iostream>
#include <cassert>

using namespace std;

// ==========================================
// CLASE NODO
// ==========================================
template <class T>
class sll_nodo_t {
  public:
    sll_nodo_t(const T& data) : data_(data), next_(NULL) {}
    ~sll_nodo_t() {} // Corregido: faltaba la _t

    // Getters:
    T get_data() const { return data_; }
    sll_nodo_t<T>* get_next() const { return next_; }

    // Setters:
    void set_data(const T& data) { data_ = data; }
    void set_next(sll_nodo_t<T>* next) { next_ = next; }

  private:
    sll_nodo_t<T>* next_;
    T data_;
};

// ==========================================
// CLASE LISTA
// ==========================================
template <class T>
class sll_t {
  public:
    sll_t() : head_(NULL) {}
    ~sll_t();

    // Getters:
    sll_nodo_t<T>* get_head() const { return head_; } // Corregido: nodo en vez de node
    bool is_empty() const { return head_ == NULL; }

    // Operaciones simples
    void push_front(sll_nodo_t<T>* n);
    void delete_all();
    sll_nodo_t<T>* pop_front();
    void insert_after(sll_nodo_t<T>* prev_node, sll_nodo_t<T>* new_node);
    sll_nodo_t<T>* search(const T& data) const;
    void push_back(sll_nodo_t<T>* n); 

    // Ejercicios 2:
    void copy_inverted_list(sll_t<T>& invertida) const;
    void copy_inverted_list(sll_nodo_t<T>* nodo, sll_t<T>& invertida);

    void copy_directed_list(sll_t<T>& directa) const;
    void copy_directed_list(sll_nodo_t<T>* nodo, sll_t<T>& directa) const;

    void write_contend_and_position(ostream& os) const;
    void write_contend_and_position(ostream& os, int i, sll_nodo_t<T>* nodo) const;

    void write_inverted_contend_and_position(ostream& os) const;
    void write_inverted_contend_and_position(ostream& os, int i, sll_nodo_t<T>* nodo) const;


    

    // Entrada y Salida:
    ostream& write(ostream& os = cout) const;

  private:
    sll_nodo_t<T>* head_;
};

// ==========================================
// IMPLEMENTACIÓN DE MÉTODOS
// ==========================================

template<class T>
sll_t<T>::~sll_t() {
  while(!is_empty()) {
    sll_nodo_t<T>* aux = pop_front();
    delete aux;
  }
}

template<class T>
void sll_t<T>::push_front(sll_nodo_t<T>* n) {
  assert(n != NULL);
  n->set_next(head_);
  head_ = n;
}

template <class T>
sll_nodo_t<T>* sll_t<T>::pop_front() {
  assert(!is_empty());
  sll_nodo_t<T>* aux = head_;    // Corregido: nodo en vez de node
  head_ = head_->get_next();     
  aux->set_next(NULL);           
  return aux;
}

template <class T>
ostream& sll_t<T>::write(ostream& os) const {
  sll_nodo_t<T>* aux = head_;
  while (aux != NULL) {
      os << aux->get_data() << " -> ";
      aux = aux->get_next(); 
  }
  os << "NULL" << endl;
  return os;       
}

template <class T>
void sll_t<T>::insert_after(sll_nodo_t<T>* prev_node, sll_nodo_t<T>* new_node) {
  if (prev_node == NULL || new_node == NULL) {
      return; 
  }
  new_node->set_next(prev_node->get_next());
  prev_node->set_next(new_node);
}

template <class T>
sll_nodo_t<T>* sll_t<T>::search(const T& data) const {
  sll_nodo_t<T>* aux = head_;   // Corregido: nodo en vez de node
  while (aux != NULL) {
      if (aux->get_data() == data) {
          return aux; 
      }
      aux = aux->get_next(); 
  }
  return NULL;
}

template<class T>
void sll_t<T>::push_back(sll_nodo_t<T>* n) {
  sll_nodo_t<T>* aux = get_head();

  if (aux == NULL) {
    head_ = n;
    n->set_next(NULL);
    return;
  }

  while(aux->get_next() != NULL) {
    aux = aux->get_next();
  }
  aux->set_next(n);
  n->set_next(NULL);
}

template<class T>
void sll_t<T>::delete_all() {
  while(!is_empty()) {
    sll_nodo_t<T>* aux = pop_front();
    delete aux;
  }
}

// (A

template<class T>
void sll_t<T>::copy_inverted_list(sll_t<T>& invertida) const {
  copy_inverted_list(head_,invertida);
}

template<class T>
void sll_t<T>::copy_inverted_list(sll_nodo_t<T>* nodo, sll_t<T>& invertida) {
  if(nodo == NULL) {
    return;
  }
  sll_nodo_t<T>* aux = new sll_nodo_t<T>(nodo->get_data());
  invertida.push_front(aux);
  copy_inverted_list(nodo->get_next(), invertida);
}


//(B
template<class T>
void sll_t<T>::copy_directed_list(sll_t<T>& directa) const {
  assert(!this->is_empty());
  copy_directed_list(this->head_,directa);
}

template<class T>
void sll_t<T>::copy_directed_list(sll_nodo_t<T>* nodo, sll_t<T>& directa) const {
  if(nodo == NULL) {
    return;
  }
  copy_directed_list(nodo->get_next(), directa);

  sll_nodo_t<T>* n = new sll_nodo_t<T>(nodo->get_data());
  directa.push_front(n);
}

//(C
template<class T>
void sll_t<T>::write_contend_and_position(ostream& os) const {
  cout << "Lista original:\n";
  this->write(os); 
  cout << "Posición y contenido:\n";
  write_inverted_contend_and_position(os, 0, head_);
}

template<class T>
void sll_t<T>::write_contend_and_position(ostream& os, int i, sll_nodo_t<T>* nodo) const {
  if(nodo == NULL) {
    return;
  }
  os << "Posición: " << i << " Contenido: " << nodo->get_data() << "\n";
  write_inverted_contend_and_position(os, i + 1, nodo->get_next());
}

//(D
template<class T>
void sll_t<T>::write_inverted_contend_and_position(ostream& os) const { 
  cout << "Lista original:\n";
  this->write(os); 
  cout << "Posición y contenido:\n";
  write_inverted_contend_and_position(os, 0, head_);


}

template<class T>
void sll_t<T>::write_inverted_contend_and_position(ostream& os, int i, sll_nodo_t<T>* nodo) const {
  if(nodo == NULL) {
    return;
  }
  write_inverted_contend_and_position(os, i + 1, nodo->get_next());
  os << "Posición: " << i << " Contenido: " << nodo->get_data() << "\n";
}


