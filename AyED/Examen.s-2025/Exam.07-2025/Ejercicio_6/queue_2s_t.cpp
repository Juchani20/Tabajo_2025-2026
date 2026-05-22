#include<iostream>
#include"stack_l_t.h"

template <class T> class queue_2s_t {
private:
    stack_l_t<T> input_;  // pila de entrada (push)
    stack_l_t<T> output_; // pila de salida (pop)
    int size_;
    void transfer_() // transfiere todos los elementos de input_ a output_
    { while (!input_.empty()) {
        output_.push(input_.top());
        input_.pop();
      }
    }
public:
    queue_2s_t(): size_(0) {}              // constructor
    int size() const { return size_; }     // getter del size_
    bool empty() const { return size_ == 0; } // comprueba cola vacía
    void push(T x);
    void pop();
    T front();
};

// Ejercicio 6:

template<class T>
void queue_2s_t<T>::push(T x) {
  input_.push(x);
  size_++;
}

template<class T>
void queue_2s_t<T>::pop() {
  if(empty()) return;
  if(output_.empty()) transfer_();

  output_.pop();
  size_--;
}

template<class T>
T queue_2s_t<T>::front() {
  if(output_.empty()) transfer_();
  return output_.top();
}

