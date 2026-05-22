#include "matrix_t.h"

// Ejercicio 2:
int sum_row(const matrix_t<int> &A, int i, int j, int n) {
  if (n == 0) {
    return 0;
  }
  return A.at(i, j) + sum_row(A, i, j + 1, n - 1);
}

int sum_submatrix_aux(const matrix_t<int> &A, int i, int j, int n, int tam) {
  if (tam == 0) { 
    return 0;
  }
  return  sum_row(A, i, j, n) + sum_submatrix_aux(A, i + 1, j, n , tam - 1);
}

int sum_submatrix(const matrix_t<int> &A, int i, int j, int n) {
  return sum_submatrix_aux(A,i,j,n,n);
}


// Ejercicio 3:
int Sum_submatrix(const matrix_t<int> &A, int i, int j, int n) {
  int suma = 0;

  for (int fil = i; fil < n + i; fil++) {
    for (int col = j; col < n + j; col++) {
      suma += A(i,j);
    }
  }
  return suma;
}



int main() {
  matrix_t<int> A;
  // A{1,  2,  3,  4,  5, 
  // 6,  7,  8,  9,  10,
  // 11, 12, 13, 14, 15,
  // 16, 17, 18, 19, 20,
  // 21, 22, 23, 24, 25};

  A.read();
  A.write();

  cout << Sum_submatrix(A, 1, 1, 3) << endl;

// suma de la submatriz de 3x3 con esquina en (1,1)
// cout << sum_submatrix(A, 1, 1, 3);

// Resultado esperado
// Suma = 117

  return 0;
}