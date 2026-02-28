#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>

void Subsecuencia(char *cadena, int n);
char* CopiarCadena(char *cadena, int n);
void ImprimirCadena(char* cadena, int n);
void imprimirSubsecuencias(char *cadena);

int main(){
    printf("%d", 8<<1);
    return 0;
}

void imprimirSubsecuencias(char *cadena) {
    int n = strlen(cadena);
    // 1 << n es equivalente a pow(2, n)
    int total = 1 << n; 

    // Empezamos en 1 para omitir la cadena vacía
    for (int i = 1; i < total; i++) {
        for (int j = 0; j < n; j++) {
            // Verificamos si el j-ésimo bit está encendido en el número i
            if ((i >> j) & 1) {
                printf("%c", cadena[j]);
            }
        }
        printf("\n");
    }
}

void Subsecuencia(char *cadena, int n){
    if(n<=0) return;
    ImprimirCadena(cadena, n);
    char* cadcopy = CopiarCadena(cadena, n);
    for(int i=0, j=n-2; i<(pow(2, n)-1); i++){
        if(!(cadena[n-1] == 0)){
            cadena[n-1] = 0;
        } else {
            cadena[n-1] = cadcopy[n-1];
            for(j=n-2; cadena[j] != cadcopy[j]; j--) cadena[j] = cadcopy[j];
            cadena[j] = 0;
        }
        ImprimirCadena(cadena, n);
    }
}
char* CopiarCadena(char *cadena, int n){
    char *cadena2 = malloc(n*sizeof(char));
    for(int i=0; i<n; i++) cadena2[i]=cadena[i];
    return cadena2;
}

void ImprimirCadena(char* cadena, int n){
    for(int i=0; i<n; i++) printf("%c", cadena[i]);
    printf("\n");
}