#include <stdio.h>
#include <stdlib.h>

int main() {
    char* archivos[5];

    archivos[0] = "resultado_suma.txt";
    archivos[1] = "resultado_resta.txt";
    archivos[2] = "resultado_multiplicacion.txt";
    archivos[3] = "resultado_transpuesta.txt";
    archivos[4] = "resultado_inversa.txt";

    char* titulos[5];

    titulos[0] = "SUMA DE MATRICES";
    titulos[1] = "RESTA DE MATRICES";
    titulos[2] = "MULTIPLICACION DE MATRICES";
    titulos[3] = "TRANSPUESTAS DE MATRICES";
    titulos[4] = "INVERSAS DE MATRICES";

    int k;

    for(k = 0; k < 5; k++) {

        printf("\n\n%s\n", titulos[k]);

        FILE* f = fopen(archivos[k], "r");

        if(f == NULL) {
            printf("  [Error: no se pudo abrir %s]\n", archivos[k]);
        } else {
            char linea[256];

            while(fgets(linea, 256, f) != NULL)
                printf("%s", linea);

            fclose(f);
        }
    }

    printf("\n\nProceso MOSTRAR (pid = %d) terminado.\n", getpid());

    return 0;
}
