
#include <iostream>
#include <vector>
using namespace std;

int main() {
  vector<int> num{1,2,3,4,5,6,7,8,9,10};
  int pos = -1;
  int val;
  while(pos < 0 || pos > 9) {
  cout << "Introduce la pocision del vector(0-9) que quieres cambiar:\n";
  cin >> pos;
  }

  cout << "Introduce el valor:\n ";
  cin >> val;
  
  for (size_t i = 0; i < num.size() && pos >= i; i++) {
    if (i == pos) {
      num[i] = val;
    }
  }
  
  for (size_t i = 0; i < num.size(); i++) {
    cout << num[i] << " ";
  }

  cout << "\nFin del progama";
  return 0;
}