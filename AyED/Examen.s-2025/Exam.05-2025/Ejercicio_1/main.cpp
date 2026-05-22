#include "sll_node_t.h"

int main() {
  // 1. Creamos la estación (una lista vacía)
  sll_t<int> mi_tren;
  sll_t<int> mi_tren_2;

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

  // Ejercicio_4:

  // 5. Vamos a poner el nuevo nodo hacia atras
  mi_tren_2.push_back(new sll_nodo_t<int>(30));
  mi_tren_2.push_back(new sll_nodo_t<int>(20));
  mi_tren_2.push_back(new sll_nodo_t<int>(10));

  cout << "Tren inicial:" << endl;
  mi_tren_2.write();

  // Toma los nodos del otro grafo los invierte y los une al nuevo grafo cons nodos establecidos.
  mi_tren_2.rev_concat(mi_tren);
  mi_tren_2.write();

  // Elimina todos los nodos del grafo: mi_tren
  mi_tren.delete_all();
  std::cout << "\n";
  
  cout << "\nFin del programa. El destructor limpiara el resto." << endl;
  return 0;
}