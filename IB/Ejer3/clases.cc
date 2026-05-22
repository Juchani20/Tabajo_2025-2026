#include"clases.h"


Corona::Corona() : material("nada"){}
std::ostream& operator<<(std::ostream& os, const Corona& c) {
     os << "Corona de <" << c.material << ">";
     return os;
}


Reina::Reina(std::string nombre, std::string material) : reina(nombre), corona(material) {}
std::string Reina::get_nombre() const {
     return reina;
}
 std::string Reina::get_corona() const {
     return corona;
}

std::ostream& operator<<(std::ostream& os, const Reina& r) {
     os << "<" << r.reina << ">" << "tiene una <" << r.corona << ">";
     return os;
}


