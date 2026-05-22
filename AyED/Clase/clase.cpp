#include<iostream>

// Ejercicio 2(05-2025):
int sum_row(const matrix_t<int> &A, int i, int j, int n) {
  if (n == 0) {
    return 0;
  }
  return A.at(i, j) + sum_row(A, i, j + 1, n - 1);
}
int sum_submatrix(const matrix_t<int> &A, int i, int j, int n) {
  if (n == 0) { 
    return 0;
  }
  return  sum_row(A, i, j, n) + sum_submatrix(A, i + 1, j, n - 1);
}


// Ejercicio 4(06-2025)
void generate(int x[], int i, const int sumA, const int n, const int totalSum, const int values[]) { 
  if(i == n) {
    if(sumA * 2 == totalSum) {
      // write(x, values, n);
    }
    return;
  }
  x[i] = 1;
  generate(x,i+1,sumA + values[i],n,totalSum,values);
  x[i] = 0;
  generate(x,i+1,sumA,n,totalSum,values);

}


// Ejercicio 2(07-2025)

// A)
template<class T>
int matrix_t<T>::producto_escalar(int i, int j) const  {
  assert(get_m() == get_n());

  int producto = 0;
  for(size_t z = 1; z <= get_m(); i++) {
    producto += at(i,z) * at(j,z);
  }
  return producto;
}

// B)
template<class T>
int matrix_t<T>::contar_perpendiculares_iterativo() const { 
  int contador = 0;
  for(int i = 1; i <= get_m(); i++) {
    for(int j = 1 + i; j <= get_m(); j++) {
      if(producto_escalar(i,j) == 0) {
        contador++;
      }
    }
  }
  return contador;
}

// C)
template<class T>
int matrix_t<T>::contar_perpendiculares_recursivo() const {
  int count = 0;
  contar_perpendicular_aux(1,2,count);
  return count;

}

template<class T>
void matrix_t<T>::contar_perpendicular_aux(int i, int j, int &contador) const {
  if(i == get_m()) {
    return;
  }
  if(producto_escalar(i,j) == 0) {
    contador++;
  }
  if(j < get_n()) {
    contar_perpendicular_aux(i,j+1,contador);
  } else {
    contar_perpendicular_aux(i+1,i+2,contador);
  }

}


// Ejercicio 3(07-2025)
bool esta_equilibrada(const string& cadena) {
  stack_l_t<int> pila; // Usamos tu clase pila
  const int NTOKENS = 4;
  const string tokens = "({[<)}]>";

  for(size_t i = 0; i < cadena.size(); i++) {
    char c = cadena[i];
    const int pos = tokens.find(c);
    if(pos == -1) continue;

    if (pos < NTOKENS) {
      pila.push(pos + NTOKENS);
    } else {
      // 3. CIERRE: Evaluamos
      if(pila.empty()) return false; // Seguro anti-cuelgues
      
      if(pila.top() != pos) return false; // ¿Coincide con lo esperado?
      
      pila.pop(); // Si coinciden, lo quitamos de la pila
    }
  }
  return pila.empty();
}


// Ejercicio 6(05-2024)
int vector_t<int>::BBI(const int x) const {
  int i = 0;
  int d = get_size() - 1; 

  while(i <= d) {
    int c = (i+d)/2;
    if(at(c) == x) return c;
    else if(at(c) > x) d =  c - 1;
    else if (at(c) < x) i = c + 1;
  }
  
  return -1;
} 


// Ejercicio 2(06-2024)
template<class T>
void sll_t<T>::reverse(sll_nodo_t<T>* p) {
  if(p->get_next() == NULL) {
    head_ = p;
    return;
  }
  reverse(p->get_next());
  p->get_next()->set_next(p);
  p->set_next(NULL);
}

void sll_t<T>::reverse(sll_nodo_t<T>* p) {
  sll_nodo_t<T>* prev = NULL;
  sll_nodo_t<T>* next = NULL;

  while(p != NULL) {
    next = p->get_next();
    p->set_next(prev);

    prev = p;
    p = next;
  }
  head_ = prev;
}


// Ejercicio 5(07-2024)
template <class T>
void dll_t<T>::reverse() {
  dll_nodo_t<T>* temp = NULL;
  dll_nodo_t<T>* curr = this->head_;


  while(curr != NULL) {
    temp = curr->get_prev();
    curr->set_prev(curr->get_next());
    curr->set_next(temp);
    
    curr = curr->get_prev();
  }
  temp = this->head_;
  this->head_ = this->tail_;
  this->tail_ = temp;
}


// Ejercicio 1(06-2023)
vector_t<int> rotate(const vector_t<int>& v, const int r) {
  vector_t<int> V = v;
  if(v.get_size()==0) {return v; }

  for(size_t i = 0; i < v.get_size(); i++) {
    int n_pos = (i + r) % v.get_size();
    V.at(n_pos) = v.at(i);
  }
  return V;
}



// Ejercicio 5(06-2023):
template <class T> 
void sll_t<T>::erase_evens(void) {
  assert(!this->is_empty());

  sll_nodo_t<T>* aux = head_;
  while(aux != NULL && aux->get_next() != NULL) {
    delete erase_after(aux);
    aux = aux->get_next();
  }
}