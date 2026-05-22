#include <iostream>
#include <iomanip>

int main() {
    int A[4] = {2,3,4,5};
    int* ptr = NULL;
    for (size_t i  = 0; i < sizeof(A) / sizeof(A[0]); i++) {
        ptr = A + i;
        std::cout << std::oct << std::showbase << *ptr << " ";
    }
    std::cout << std::endl;

    return 0;
}