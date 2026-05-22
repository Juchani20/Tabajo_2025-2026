// AUTOR: 
// FECHA: 
// EMAIL: 
// VERSION: 2.0
// ASIGNATURA: Algoritmos y Estructuras de Datos
// PRÁCTICA Nº: 4
// ESTILO: Google C++ Style Guide
// COMENTARIOS:
// 

#ifndef SLLPOLYNOMIAL_H_
#define SLLPOLYNOMIAL_H_

#include <iostream>
#include <math.h>  // fabs, pow
 
#include "pair_t.h"
#include "sll_t.h"
#include "vector_t.h"

#define EPS 1.0e-6

typedef pair_t<double> pair_double_t;  // Campo data_ de SllPolynomial
typedef sll_node_t<pair_double_t> SllPolyNode;  // Nodos de SllPolynomial

// Clase para polinomios basados en listas simples de pares
class SllPolynomial : public sll_t<pair_double_t> {
 public:
  // constructores
  SllPolynomial(void) : sll_t() {};
  SllPolynomial(const vector_t<double>&, const double = EPS);

  // destructor
  ~SllPolynomial() {};

  // E/S
  void Write(std::ostream& = std::cout) const;
  
  // operaciones
  double Eval(const double) const;
  bool IsEqual(const SllPolynomial&, const double = EPS) const;
  void Sum(const SllPolynomial&, SllPolynomial&, const double = EPS);
};


bool IsNotZero(const double val, const double eps = EPS) {
  return fabs(val) > eps;
}

// FASE II
// constructor
SllPolynomial::SllPolynomial(const vector_t<double>& v, const double eps) {
  // Construimos un nodo

   SllPolyNode* new_nodo;

  for(size_t i = 0; i < v.get_size(); i++) {
    if (fabs(v.at(i)) > eps) {
     new_nodo = new SllPolyNode(pair_double_t(v.at(i), i));
     push_front(new_nodo);
    }
  }
}
 

// E/S
void SllPolynomial::Write(std::ostream& os) const {
  os << "[ ";
  bool first{true};
  SllPolyNode* aux{get_head()};
  while (aux != NULL) {
    int inx{aux->get_data().get_inx()};
    double val{aux->get_data().get_val()};
    if (val > 0)
      os << (!first ? " + " : "") << val;
    else
      os << (!first ? " - " : "-") << fabs(val);
    os << (inx > 1 ? " x^" : (inx == 1) ? " x" : "");
    if (inx > 1)
      os << inx;
    first = false;
    aux = aux->get_next();
  }
  os << " ]" << std::endl;
}

std::ostream& operator<<(std::ostream& os, const SllPolynomial& p) {
  p.Write(os);
  return os;
}


// Operaciones con polinomios

// FASE III
// Evaluación de un polinomio representado por lista simple
double SllPolynomial::Eval(const double x) const {
  double result{0.0};
  pair_double_t n;

  SllPolyNode* aux = get_head();
  while (aux != NULL) {
    n = aux -> get_data();
    result += n.get_val() * pow(x, n.get_inx());
    aux = aux -> get_next();
  }
  return result;
}

// Comparación si son iguales dos polinomios representados por listas simples
bool SllPolynomial::IsEqual(const SllPolynomial& sllpol,
			    const double eps) const {
  bool differents = false;

  SllPolyNode* aux1 = get_head();
  SllPolyNode* aux2 = sllpol.get_head();
  pair_double_t n1;
  pair_double_t n2;

  while (aux1 != NULL && aux2 != NULL) {
    n1= aux1->get_data();
    n2= aux2->get_data();
    if(n1.get_val() != n2.get_val() || n1.get_inx() != n2.get_inx()) {
      return differents;
    }
    aux1 = aux1 -> get_next();
    aux2 = aux2 -> get_next();
  }

  if (aux1 == NULL && aux2 != NULL || aux1 != NULL && aux2 == NULL) {
    return differents;
  }

  return !differents;
}

// FASE IV
// Generar nuevo polinomio suma del polinomio invocante mas otro polinomio
void SllPolynomial::Sum(const SllPolynomial& sllpol,
			SllPolynomial& sllpolsum,
			const double eps) {

 // 1. Punteros auxiliares para recorrer los dos polinomios
  SllPolyNode* aux1 = this->get_head(); // El polinomio actual
  SllPolyNode* aux2 = sllpol.get_head(); // El polinomio que nos pasan

  // 2. Bucle principal de la cremallera
  while (aux1 != NULL && aux2 != NULL) {
    
    pair_double_t p1 = aux1->get_data();
    pair_double_t p2 = aux2->get_data();

    if (p1.get_inx() == p2.get_inx()) {
      // CASO A: Empate de exponentes. ¡Sumamos coeficientes!
      double suma = p1.get_val() + p2.get_val();
      
      // Solo lo metemos si no se anulan (ej: 5x^2 - 5x^2 = 0)
      if (fabs(suma) > eps) {
        // TU TURNO: Crea un pair_double_t con (suma, p1.get_inx())
        // Crea un SllPolyNode nuevo y mételo en 'res'
        sllpolsum.push_front(new SllPolyNode (pair_double_t(suma,p1.get_inx())));
      }
      // Avanzamos los dos
      aux1 = aux1->get_next();
      aux2 = aux2->get_next();

    } else if (p1.get_inx() > p2.get_inx()) {
      // CASO B: Gana aux1 (si están ordenados de mayor a menor)
      if (fabs(p1.get_val()) > eps) {
        // TU TURNO: Crea el nodo copiando p1 y mételo en 'res'
        sllpolsum.push_front(new SllPolyNode (pair_double_t(p1.get_val(),p1.get_inx())));
        
      }
      // Avanzamos solo aux1
      aux1 = aux1->get_next();

    } else {
      // CASO C: Gana aux2
      if (fabs(p2.get_val()) > eps) {
        // TU TURNO: Crea el nodo copiando p2 y mételo en 'res'
        sllpolsum.push_front(new SllPolyNode (pair_double_t(p2.get_val(),p2.get_inx())));
        
      }
      // Avanzamos solo aux2
      aux2 = aux2->get_next();
    }
  }

  // 3. Volcado de los RESTOS
  // Si aux2 se acabó primero, volcamos lo que quede de aux1
  while (aux1 != NULL) {
    pair_double_t p1 = aux1->get_data();
    if (fabs(p1.get_val()) > eps) {
      // TU TURNO: Mete p1 en 'res'
      sllpolsum.push_front(new SllPolyNode (pair_double_t(p1.get_val(),p1.get_inx())));
      
    }
    aux1 = aux1->get_next();
  }

  // Si aux1 se acabó primero, volcamos lo que quede de aux2
  while (aux2 != NULL) {
    pair_double_t p2 = aux2->get_data();
    if (fabs(p2.get_val()) > eps) {
      // TU TURNO: Mete p2 en 'res'
      sllpolsum.push_front(new SllPolyNode (pair_double_t(p2.get_val(),p2.get_inx())));
    }
    aux2 = aux2->get_next();
  }

}


#endif  // SLLPOLYNOMIAL_H_
