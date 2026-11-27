#include <stdio.h>

int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 30;
    int segundo = -25;

    int resultado = Sumar(primero, segundo);

    printf("Resultado : %d\n", resultado);

    return 0;
}