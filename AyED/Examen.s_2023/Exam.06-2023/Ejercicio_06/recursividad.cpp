#include <iostream>

int Ackerman(int x, int y) {
  if (x == 0) 
    return y + 1;
  else if 
    (y == 0) return Ackerman(x - 1, 1);
   else        
    return Ackerman(x - 1, Ackerman(x, y - 1));
  
}
