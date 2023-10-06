
 
#include <iostream>

extern "C" int funcion( char*, int);	// Assembly routine




/**
 *
 */
int main ( int argumentos, char **valores ) {
    int resultado;
    int n = 0;
    char * test;
    if ( argumentos > 2 ) {		
       test = valores[ 1 ] ;	
       n = atoi(valores[2]);
    }
    
     n = funcion( test, n);			
    
    std::cout << n << std::endl;

    return 0;
}
