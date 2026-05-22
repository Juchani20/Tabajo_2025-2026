#include "sll_node_t.h"

int main() {
  // 1. Creamos la estación (una lista vacía)
  sll_t<int> mi_tren;

  // 2. Metemos vagones por el principio (push_front)
  // Ojo: como metemos siempre al principio, el orden se invierte
  mi_tren.push_front(new sll_nodo_t<int>(30));
  mi_tren.push_front(new sll_nodo_t<int>(20));
  mi_tren.push_front(new sll_nodo_t<int>(10));

  cout << "Tren inicial:" << endl;
  mi_tren.write();

  // 3. Vamos a buscar el vagón 20 y meter el 99 justo detrás
  cout << "\nBuscando el 20 para insertar el 99 detras..." << endl;
  sll_nodo_t<int>* vagon_20 = mi_tren.search(20);

  if (vagon_20 != NULL) {
    sll_nodo_t<int>* vagon_99 = new sll_nodo_t<int>(99);
    mi_tren.insert_after(vagon_20, vagon_99);
  }
   mi_tren.write();

  // 4. Vamos a desenganchar el primer vagón (pop_front)
  cout << "\nDesenganchando la locomotora actual (10)..." << endl;
  sll_nodo_t<int>* locomotora_vieja = mi_tren.pop_front();

  mi_tren.write();

  // Importante: Como lo desenganchamos, nos toca destruirlo a mano
  delete locomotora_vieja;

  mi_tren.delete_all();
  std::cout << "\n";

  // 5. Vamos a poner el nuevo nodo hacia atras
  mi_tren.push_back(new sll_nodo_t<int>(30));
  mi_tren.push_back(new sll_nodo_t<int>(20));
  mi_tren.push_back(new sll_nodo_t<int>(10));

  cout << "Tren inicial:" << endl;
  mi_tren.write();
  
  cout << "\nFin del programa. El destructor limpiara el resto." << endl;
  return 0;
}