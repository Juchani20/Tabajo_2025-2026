#ifndef CLASES_
#define CLASES_

#include<iostream>
#include<cmath>
 
class Corona {
     public:
          Corona();
     private:
          std::string material;
          Corona(std::string tipo) : material(tipo){}
friend std::ostream& operator<<(std::ostream& os, const Corona& c) {
     friend Reina

}
};



class Reina {
     public:
     Reina(std::string nombre, std::string material);

     std::string get_nombre() const;
     std::string get_corona() const;

     private:
     std::string reina;
     Corona corona;
friend std::ostream& operator<<(std::ostream& os, const Reina& r);
};


#endif