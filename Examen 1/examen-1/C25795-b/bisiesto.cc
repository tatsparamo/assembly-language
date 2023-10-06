
 
#include <iostream>

extern "C" int bisiesto( int );	// Assembly routine




/**
 *
 */
int main ( int argumentos, char **valores ) {
    int resultado;
    int n = 0;

    if ( argumentos > 1 ) {		
       n = atoi( valores[ 1 ] );	
    }
    
     n = bisiesto( n );			
    
    std::cout << n << std::endl;

    return 0;
}
