#include <stdio.h>

int productoria(int n, int m) {

   if (n == m)
        return n; 
    else 
        return n * productoria(n+1, m); 
}

int main() {
 //dos parametros desde donde inicia hasta donde termina 
 productoria(4, 12); 
}