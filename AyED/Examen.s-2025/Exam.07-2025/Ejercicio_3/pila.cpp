#include "stack_l_t.h"
#include<iostream>


bool esta_equilibrada(const string& cadena) {
  stack_l_t<int> pila; // Usamos tu clase pila
  const int NTOKENS = 4;
  const string tokens = "({[<)}]>";

  for(size_t i = 0; i < cadena.size(); i++) {
    char c = cadena[i];
    const int pos = tokens.find(c);
    if(pos == -1) continue;

    if (pos < NTOKENS) {
      pila.push(pos + NTOKENS);
    } else {
      // 3. CIERRE: Evaluamos
      if(pila.empty()) return false; // Seguro anti-cuelgues
      
      if(pila.top() != pos) return false; // ¿Coincide con lo esperado?
      
      pila.pop(); // Si coinciden, lo quitamos de la pila
    }
  }
  return pila.empty();
}


bool esta_equilibrada(const string& cadena) {
  stack_l_t<char> pila; 
  const int NTOKENS = 4;
  const string tokens = "({[<)}]>";

  for(size_t i = 0; i < cadena.size(); i++) {
    char c = cadena[i];
    const int pos = tokens.find(c);
    if(pos != -1) {
      if(pos < NTOKENS) {
        pila.push(c);
      } else {
        if(pila.empty()) return false;
        if(c == ')' && pila.top() != '(') return false;
        if(c == ']' && pila.top() != '[') return false;
        if(c == '}' && pila.top() != '{') return false;
        if(c == '>' && pila.top() != '<') return false;
        pila.pop();
      }
    }
  }
  return pila.empty();
}