#pragma once

#include<iostream>
#include<cassert>
#include "vector_t.h"

class pair_double_t {
private:
    int inx_;     // El índice lógico (la posición original, ej. el km 999.000)
    double val_;  // El valor real distinto de cero (ej. 500.5)

public:
    // Constructor por defecto
    pair_double_t(int inx = -1, double val = 0.0) : inx_(inx), val_(val) {}

    // Getters y Setters
    int get_inx() const { return inx_; }
    double get_val() const { return val_; }
    void set_inx(int inx) { inx_ = inx; }
    void set_val(double val) { val_ = val; }
};

// ⚠️ DETALLE CLAVE: Fíjate que tu clase privada tiene un "pair_vector_t pv_;".
// Para que el compilador entienda qué es eso, tiene que haber un 'typedef'
// definido en algún lugar de tu código (seguramente en el .h), parecido a este:
typedef vector_t<pair_double_t> pair_vector_t;

const double EPS = 1e-6; // Épsilon: un valor minúsculo para comparar decimales con cero

class sparse_vector_t {
public:
    // Constructores
    sparse_vector_t(const int = 0);
    
    // Este es el constructor estrella: Convierte un vector normal gigante en uno disperso
    sparse_vector_t(const vector_t<double>&, const double = EPS); 
    
    sparse_vector_t(const sparse_vector_t&); // Constructor de copia
    sparse_vector_t& operator=(const sparse_vector_t&); // Operador de asignación
    ~sparse_vector_t(); // Destructor

    // Getters básicos
    int get_nz(void) const; // nz = Non-Zero (Devuelve cuántos datos reales hay)
    int get_n(void) const;  // n = Tamaño total lógico (El tamaño del vector original gigante)

    // Acceso a los elementos
    pair_double_t& at(const int);
    pair_double_t& operator[](const int);
    const pair_double_t& at(const int) const;
    const pair_double_t& operator[](const int) const;

    // Imprimir por pantalla
    void write(std::ostream& = std::cout) const;

    // Ejercicio 1:

private:
    pair_vector_t pv_; // El vector interno pequeñito que solo guarda los pares con datos
    int nz_;           // La cantidad de elementos no nulos (debería coincidir con pv_.get_size())
    int n_;            // El tamaño lógico total del vector que el usuario cree tener
};

// Ejercicio 1:
double operator*(const sparse_vector_t& a, const sparse_vector_t& b) {
    // 1. Matemáticamente, los vectores deben tener la misma longitud total
    assert(a.get_n() == b.get_n());
    
    double result = 0.0;
    int i = 0; // Puntero para moverse por el vector 'a'
    int j = 0; // Puntero para moverse por el vector 'b'

    // 2. Recorremos mientras a ninguno se le acaben los datos
    while(i < a.get_nz() && j < b.get_nz()) {
        
        // CASO A: ¡Coincidencia exacta en el mismo kilómetro! Multiplicamos y avanzamos ambos.
        if(a.at(i).get_inx() == b.at(j).get_inx()) {
            result += a.at(i).get_val() * b.at(j).get_val();
            i++;
            j++;
        } 
        // CASO B: El vector 'a' va por un kilómetro menor. Avanzamos 'a' para que alcance a 'b'.
        else if(a.at(i).get_inx() < b.at(j).get_inx()) {
            i++;
        } 
        // CASO C: El vector 'b' va por un kilómetro menor. Avanzamos 'b' para que alcance a 'a'.
        else {
            j++;
        }
    }
    
    return result;
}

