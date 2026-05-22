#include<iostream>
#include "vector_t.h"

void write(vector_t<int> &x, int n);

void count_ones(vector_t<int> &x, int n) {
  int count = 0;
  for(size_t i = 0; i < n-1; i++) {
    if(x.at(i) == 1) {
      count++;
    }
  }

  if (count % 2 == 0) {
    x[n-1] = 0;
  } else {
    x[n-1] = 1;
  }

}

void generate(vector_t<int> &x, int i, int n) {
  if(i == n-1) {
    count_ones(x,n);
    write(x,n);
    return;
  }
  x[i] = 0;
  generate(x,i+1,n);
  x[i] = 1;
  generate(x,i+1,n);
}


