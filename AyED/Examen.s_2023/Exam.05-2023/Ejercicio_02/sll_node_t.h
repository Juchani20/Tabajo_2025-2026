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

    // Ejercicios:
    bool only_one_item(void) const;
    void concat(const sll_t<T> &L1, const sll_t<T> &L2);
    void ordered_merge(const sll_t<T> &L1, const sll_t<T> &L2);
    void reverse();

    // Entrada y Salida:
    void write(ostream& os = cout) const;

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
void sll_t<T>::write(ostream& os) const {
  sll_nodo_t<T>* aux = head_;
  while (aux != NULL) {
      os << aux->get_data() << " -> ";
      aux = aux->get_next(); 
  }
  os << "NULL" << endl;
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


template<class T>
bool sll_t<T>::only_one_item(void) const {
  if (is_empty()) {
    return false;
  }
  return head_->get_next() == NULL;
}

template<class T>
void sll_t<T>::concat(const sll_t<T> &L1, const sll_t<T> &L2) {
 
  this->delete_all();

  sll_nodo_t<T>* aux = L1.get_head();
  while(aux != NULL) {
    sll_nodo_t<T>* nodo = new sll_nodo_t<T>(aux->get_data())
    this->push_back(nodo);
    aux = aux -> get_next();
  }

  sll_nodo_t<T>* aux1 = L2.get_head();
  while(aux1 != NULL) {
    sll_nodo_t<T>* nodo = new sll_nodo_t<T>(aux1->get_data())
    this->push_back(nodo);
    aux1 = aux1 -> get_next();
  }
}

template<class T>
void sll_t<T>::ordered_merge(const sll_t<T> &L1, const sll_t<T> &L2) {
  // Comprobamos que el Grafo esta vacio, si lo esta lo vaciamos
    this->delete_all();
  

  // Inicicalizamos los primeros nodos de cada lista
  sll_nodo_t<T>* aux1 = L1.get_head();
  sll_nodo_t<T>* aux2 = L2.get_head();

  // Bucle para recorrer todos los nodos
  while(aux1 != NULL && aux2 != NULL) {

    // Condicion si el valor1 < valor2, entra valor1
    if (aux1->get_data() < aux2->get_data()) {
      // Creamos un nuevo nodo igual al que cumpla la primera condicion
      sll_nodo_t<T>* nodo = new sll_nodo_t<T>(aux1->get_data());
      this->push_back(nodo);
      // Saltamos al siguiente nodo
      aux1 = aux1->get_next();
    } else {
      sll_nodo_t<T>* nodo = new sll_nodo_t<T>(aux2->get_data());
      this->push_back(nodo);
      // Saltamos al siguiente nodo
      aux2 = aux2->get_next();
    }

  }

  // Caso en el que los nodos son diferentes en tamaño
  while(aux1 != NULL) {
    sll_nodo_t<T>* nodo = new sll_nodo_t<T>(aux1->get_data());
    this->push_back(nodo);
    aux1 = aux1->get_next();
  }

  while(aux2 != NULL) {
    sll_nodo_t<T>* nodo = new sll_nodo_t<T>(aux2->get_data());
    this->push_back(nodo);
    aux1 = aux2->get_next();
  }

}

template<class T>
void sll_t<T>::reverse() {
  // Si la lista está vacía o solo tiene 1 elemento, ya está invertida.
  if (is_empty() || head_->get_next() == NULL) {
    return;
  }

  // 1. Inicializamos nuestras "notas mentales" (los 3 punteros)
  sll_nodo_t<T>* prev = NULL;      // La persona anterior (empieza en la nada)
  sll_nodo_t<T>* curr = head_;     // La persona con la que hablo ahora
  sll_nodo_t<T>* next_aux = NULL;  // Mi salvavidas para no perder la fila

  // 2. Recorremos toda la fila hasta caernos por el precipicio (NULL)
  while (curr != NULL) {
    
    // PASO A: Guardamos el resto del tren a salvo
    next_aux = curr->get_next();

    // PASO B: ¡Damos la vuelta al enganche! (Miras hacia atrás)
    curr->set_next(prev);

    // PASO C: Avanzamos nuestras notas un paso hacia adelante
    prev = curr;       // El que era 'actual' pasa a ser el 'anterior'
    curr = next_aux;   // El 'siguiente' rescatado pasa a ser el nuevo 'actual'
  }

  // 3. Al terminar, 'curr' es NULL, y 'prev' se ha quedado en el antiguo último nodo.
  // ¡Ese nodo es la nueva cabeza de nuestra lista invertida!
  head_ = prev;
}