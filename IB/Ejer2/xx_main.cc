#include <iostream>
#include <string>
#include <vector>
#include <fstream>

#include "xx0.h"

int main(int argc, char* argv[]) {
  if (argv[1] == "--help") {
    std::cout << "Modo de uso: ./racionales fichero_entrada fichero_salida\n";
    std::cout << "fichero_entrada: Fichero de texto conteniendo líneas con un par de números racionales: a/b c/d separados por un espacio\n";
    std::cout << "fichero_salida:  Fichero de texto que contendrá líneas con las operaciones realizadas: a/b + c/d = n/m\n";
    return 0;
  }
  if (argc != 3 ) {
    std::cerr << "Modo de uso: " << argv[0] << " <fichero_entrada> <fichero_salida>\n" 
    << "Pruebe ./racionales --help para más información\n"; 
    return 1;
  }
  std::string nombre_fichero_1 = argv[1];
  std::string nombre_fichero_2 = argv[2];
  std::ifstream fichero_entrada(nombre_fichero_1);
  std::ofstream fichero_salida(nombre_fichero_2);
  std::vector<Racional> racionales;
  Racional valor;
  while (fichero_entrada >> valor) {
    racionales.push_back(valor);
  }
  if (racionales.size() % 2 == 1) {
    std::cerr << "Error. La entrada de racionales no es la correcta.\n";
    return 1;
  }
  for (size_t i = 0; i + 1 < racionales.size(); i += 2) {
    fichero_salida << racionales[i] << " + " << racionales[i + 1] << " = " << racionales[i].suma_racional(racionales[i + 1]) << "\n";
    fichero_salida << racionales[i] << " - " << racionales[i + 1] << " = " << racionales[i].resta_racional(racionales[i + 1]) << "\n";
    fichero_salida << racionales[i] << " * " << racionales[i + 1] << " = " << racionales[i].multiplicacion_racional(racionales[i + 1]) << "\n";
    fichero_salida << racionales[i] << " / " << racionales[i + 1] << " = " << racionales[i].divisicion_racional(racionales[i + 1]) << "\n";
    if (racionales[i].comparar_racionales(racionales[i + 1])) {
      fichero_salida << racionales[i] << " y " << racionales[i + 1] << " son iguales.";
    } else {
      fichero_salida << racionales[i] << " y " << racionales[i + 1] << " es diferente.";
    }
    fichero_salida << "\n" << std::endl;
  }
  fichero_salida.close();
  fichero_entrada.close();
  return 0;
}

 