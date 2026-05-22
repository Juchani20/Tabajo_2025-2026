#include <iostream>
#include "vector_t.h"

void print_par(vector_t<int>& cad) {
  for(size_t i = 0; i < cad.get_size(); i++) {
    std::cout << cad.at(i) << " ";
  }
}


void cad_bin(vector_t<int>& cad, int i = 0) {
  if(i == cad.get_size() - 1) {
    cad[i] = 0;
    print_par(cad);
    return;
  }
  cad[i] = 0;
  cad_bin(cad, i+1);

  cad[i] = 1;
  cad_bin(cad, i+1);
}

