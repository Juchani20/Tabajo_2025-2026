#include"guion_text.h"
#include<iostream>
#include<fstream>
#include<sstream>

int main(int argc, char* argv[]) {

    if(argc != 2) {
        std::cerr << "Error1..." << std::endl;
        return 1;
    }
 
    std::string fichero;
    std::string line;
    std::string word;

    fichero = argv[1];

    std::ifstream entrada(fichero);

    if(!entrada) {
        std::cerr << "Error2..." << std::endl;
        return 1;
    }

    while(getline(entrada,line)) {
        std::istringstream iss(line);
        while(iss >> word) {
            nex_ch(word);
        }
        std::cout << std::endl;
    }
    entrada.close();

    return 0;
}