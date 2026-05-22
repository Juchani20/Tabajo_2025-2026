// AUTOR: 
// FECHA: 
// EMAIL: 
// VERSION: 1.0
// ASIGNATURA: Algoritmos y Estructuras de Datos
// PRÁCTICA Nº: 3
// ESTILO: Google C++ Style Guide
// COMENTARIOS:
// 

#ifndef POLYNOMIAL_H_
#define POLYNOMIAL_H_

#include <iostream>
#include <math.h>  // fabs, pow

#include "vector_t.h"
#include "sparse_vector_t.h"

// Clase para polinomios basados en vectores densos de doubles
class Polynomial : public vector_t<double> {
 public:
  // constructores
  Polynomial(const int n = 0) : vector_t<double>(n) {};
  Polynomial(const Polynomial& pol)
      : vector_t<double>(pol) {}; // constructor de copia

  // destructor
  ~Polynomial() {};

  // E/S
  void Write(std::ostream& = std::cout, const double eps = EPS) const;
  
  // operaciones
  double Eval(const double) const;
  bool IsEqual(const Polynomial&, const double = EPS) const;
 };


// Clase para polinomios basados en vectores dispersos
class SparsePolynomial : public sparse_vector_t {
 public:
  // constructores
  SparsePolynomial(const int n = 0) : sparse_vector_t(n) {};
  SparsePolynomial(const Polynomial& pol) : sparse_vector_t(pol) {};
  SparsePolynomial(const SparsePolynomial&);  // constructor de copia

  // destructor
  ~SparsePolynomial() {};

  // E/S
  void Write(std::ostream& = std::cout) const;
  
  // operaciones
  double Eval(const double) const;
  bool IsEqual(const SparsePolynomial&, const double = EPS) const;
  bool IsEqual(const Polynomial&, const double = EPS) const;
};

// E/S
void Polynomial::Write(std::ostream& os, const double eps) const {
  os << get_size() << ": [ ";
  bool first{true};
  for (int i{0}; i < get_size(); i++)
    if (IsNotZero(at(i), eps)) {
      os << (!first ? " + " : "") << at(i)
	 << (i > 1 ? " x^" : (i == 1) ? " x" : "");
      if (i > 1)
	os << i;
      first = false;
    }
  os << " ]" << std::endl;
}

std::ostream& operator<<(std::ostream& os, const Polynomial& p) {
  p.Write(os);
  return os;
}

// Operaciones con polinomios

// Evaluación de un polinomio representado por vector denso
double Polynomial::Eval(const double x) const {
  double result{0.0};
  
  // Recorremos todos los coeficientes del vector (incluyendo ceros)
  for (int i = 0; i < get_size(); i++) {
    // at(i) es el coeficiente del término de grado i
    result += at(i) * pow(x, i);
  }
  
  return result;
}

// Comparación si son iguales dos polinomios representados por vectores densos
bool Polynomial::IsEqual(const Polynomial& pol, const double eps) const {
  int max_size = std::max(get_size(), pol.get_size());

  for (int i = 0; i < max_size; i++) {
     double c1 = (i < get_size()) ? at(i) : 0.0;
     double c2 = (i < pol.get_size()) ? pol.at(i) : 0.0;

     if (fabs(c1 - c2) > eps) {
      return false;
     }
  }
  return true;
}

// constructor de copia
SparsePolynomial::SparsePolynomial(const SparsePolynomial& spol) {
  *this = spol;   // se invoca directamente al operator=
}

// E/S
void SparsePolynomial::Write(std::ostream& os) const {
  os << get_n() << "(" << get_nz() << "): [ ";
  bool first{true};
  for (int i{0}; i < get_nz(); i++) {
    int inx{at(i).get_inx()};
    os << (!first ? " + " : "") << at(i).get_val()
       << (inx > 1 ? " x^" : (inx == 1) ? " x" : "");
    if (inx > 1)
      os << inx;
    first = false;
  }
  os << " ]" << std::endl;
}

std::ostream& operator<<(std::ostream& os, const SparsePolynomial& p) {
  p.Write(os);
  return os;
}

// Operaciones con polinomios

// Evaluación de un polinomio representado por vector disperso
double SparsePolynomial::Eval(const double x) const {
  double result = 0.0;
  // Recorremos solo los nz_ elementos no nulos
  for (int i = 0; i < get_nz(); i++) {
    // pv_[i].get_val() es el coeficiente
    // pv_[i].get_inx() es el exponente (el índice original)
    result += at(i).get_val() * pow(x, at(i).get_inx());
  }
  return result;
}

// Comparación si son iguales dos polinomios representados por vectores dispersos
bool SparsePolynomial::IsEqual(const SparsePolynomial& spol, const double eps) const {
  if (get_nz() != spol.get_nz()) return false;
  for (int i = 0; i < get_nz(); i++) {
    // 1. Comparamos si los exponentes (índices) son iguales
    if (at(i).get_inx() != spol.at(i).get_inx()) {
      return false;
    }
    // 2. Comparamos si los coeficientes (valores) son iguales (usando eps)
    if (fabs(at(i).get_val() - spol.at(i).get_val()) > eps) {
      return false;
    }
  }
  return true;
}

// Comparación si son iguales dos polinomios representados por
// vector disperso y vector denso
bool SparsePolynomial::IsEqual(const Polynomial& pol, const double eps) const {
  // Determinamos el grado máximo a comparar
  int max_n = std::max(get_n(), pol.get_size());
  
  for (int i = 0; i < max_n; i++) {
    // Valor en el polinomio denso (si i está fuera de rango, es 0.0)
    double v_denso = (i < pol.get_size()) ? pol.at(i) : 0.0;
    
    // Valor en el polinomio disperso: debemos buscar si existe el índice i
    double v_disperso = 0.0;
    for (int j = 0; j < get_nz(); j++) {
      if (at(j).get_inx() == i) {
        v_disperso = at(j).get_val();
        break; // Encontrado, dejamos de buscar en el vector de pares
      }
    }
    
    // Comparamos ambos valores con el margen de error eps
    if (fabs(v_denso - v_disperso) > eps) {
      return false; // Encontramos una diferencia
    }
  }
  return true; // No se encontraron diferencias
}

#endif  // POLYNOMIAL_H_
