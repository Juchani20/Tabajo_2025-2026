#include "matrix_t.h"

int main() {
  matrix_t<int> Max;
  Max.read();
  Max.write();

  Max.get_diagonal();
  Max.get_triangulo_inferior();
  Max.get_triangulo_superior();

  return 0;
}