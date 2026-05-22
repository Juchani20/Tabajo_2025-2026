#include <iostream>
#include <vector>

using namespace std;

// ---------------------------------------------------------
// 1. DATOS GLOBALES (Requeridos por el enunciado)
// ---------------------------------------------------------
const int weights[] = {4, 6, 2, 8, 1, 3, 4, 3};
const int prize[]   = {4, 1, 4, 7, 3, 2, 5, 6};
const int MaxWeight = 15;

// Variables globales para almacenar la mejor solución encontrada
int best_value = -1;       // Inicializamos a un valor bajo
vector<int> best_x(8, 0);  // Vector que guardará la combinación ganadora

// ---------------------------------------------------------
// 2. LA FUNCIÓN RECURSIVA (Fuerza bruta)
// ---------------------------------------------------------
void generate(vector<int> &x, int i, int n, int weight, int value) {
  
 // CASO BASE: Ya hemos tomado la decisión para todos los objetos (0 al 7)
    if (i == n) {
        // ¿Es una solución válida (no se rompe la mochila) y es la mejor hasta ahora?
        if (weight <= MaxWeight && value > best_value) {
            best_value = value;
            best_x = x;  // En C++, puedes copiar un vector directamente así
        }
        return; // Terminamos esta rama y volvemos hacia atrás
    }

    // CASO RECURSIVO: Tomamos decisiones para el objeto actual 'i'

    // Opción A: NO incluir el objeto 'i' en la mochila
    x[i] = 0;
    generate(x, i + 1, n, weight, value); // Llamada recursiva: peso y valor no cambian

    // Opción B: SÍ incluir el objeto 'i' en la mochila
    x[i] = 1;
    // Llamada recursiva: avanzamos al siguiente objeto, sumando su peso y su valor
    generate(x, i + 1, n, weight + weights[i], value + prize[i]); 

   
}


// ---------------------------------------------------------
// 3. PROGRAMA PRINCIPAL (Proporcionado en la imagen)
// ---------------------------------------------------------
void generate_all(void) { 
    vector<int> x(8); // Vector que irá probando temporalmente las combinaciones
    
    // Llamada inicial: Empezamos en el índice 0, con 8 objetos, peso 0 y valor 0
    generate(x, 0, 8, 0, 0);
    
    // Imprimir resultados
    cout << "Mejor valor: " << best_value << endl;
    cout << "Mejor mochila: ";
    for(int i{0}; i < 8; i++) {
        cout << best_x[i] << " ";
    }
    cout << endl;
}

// Función main de C++ para ejecutar todo
int main() {
    generate_all();
    return 0;
}

