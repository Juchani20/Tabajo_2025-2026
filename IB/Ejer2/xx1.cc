#include "xx1.h"

std::ostream& operator<<(std::ostream& os, const Corona& corona) {
     return os << " corona de " << corona.material_;
}