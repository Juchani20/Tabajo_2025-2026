#include"clases.h"
#include<iostream>
#include<string>
#include<vector>
#include<iomanip>
 
int main(int argc, char* argv[]) {
    std::vector<Point_2D> Puntos;
    double point_a;
    double point_b;
    std::string val;
    double new_point_a;
    double new_point_b;
    int num_punto;

    if(argc == 1) {
        std::cerr << "Error...1" << std::endl;
        return 1;
    }

    for (int i = 1; i < argc; i+=2) {
            point_a = std::stof(argv[i]);
        if (i+1 < argc) {
            point_b = std::stof(argv[i+1]);
        } else {
            std::cerr << "Error...2" << std::endl;
            return 1;
        }
        Point_2D punto(point_a, point_b);
        Puntos.push_back(punto);
    }

    for(size_t i = 0; i < Puntos.size() -1; i++) {
        Puntos[i].Show();
        Puntos[i+1].Show();

        std::cout << "Cambias el punto?" << std::endl;
        std::cin >> val;
        if(val == "si") {
            std::cout << "Introduce el nuevo punto: ";
            std::cin >> new_point_a;
            std::cin >> new_point_b;
            std::cout << "Que punto quieres cambiarlo el 1 o 2?" << std::endl;
            std::cin >> num_punto;
            if (num_punto == 1) {
                Puntos[i].Move(new_point_a, new_point_b);
            } else {
                Puntos[i+1].Move(new_point_a, new_point_b);
            } 
            
        Puntos[i].Show();
        Puntos[i+1].Show();
        }


        std::cout << std::fixed << std::setprecision(2);
        double d = Puntos[i].distancia(Puntos[i+1]);
        std::cout << "Distancia entre punto " << i 
        << " y punto " << i+1 << ": " << d << std::endl;

        Point_2D m = Puntos[i].Middle(Puntos[i+1]);
        std::cout << "Punto medio entre " << i << " y " << i+1 << ": ";
        m.Show();
        std::cout << std::endl;
    }

    return 0;
}
