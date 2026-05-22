#include<iostream>
#include<vector>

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