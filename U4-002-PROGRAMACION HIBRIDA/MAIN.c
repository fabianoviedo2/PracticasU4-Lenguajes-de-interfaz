#include <stdio.h>

int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 20;
    int segundo = 13;

    int resultado = Sumar(primero, segundo);

    printf("Resultado: %d\n", resultado);

    printf("Presiona Enter para salir...");
    getchar();

    return 0;
}