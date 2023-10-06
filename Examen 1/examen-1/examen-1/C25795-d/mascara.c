
#include <stdio.h>

int LowerOneMask(int n) {
    int shift = (1 << n) - 1;    // se hace una mascara para que queden los bits menos significativs()
    // se resta 1 porque se etsa trabajndo concompletento asi quedan las en 1 los menos significativos 
    return shift;
}

int main() {
    int n;
    printf("Ingrese el valor de n: ");
    scanf("%d", &n);

    int mask = LowerOneMask(n);

    printf("La máscara con los %d bits menos significativos configurados en 1 es: %X\n", n, mask);  //para imprimir

    return 0;
}