#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX 50
//Creado por Josué Ramsés y Martínez Pedro, 26/02/2026
//PROGRAMA
void Menu();
void guardar(char* imprimir);
char* invCadena(char* cadena);
char *Concatenacion(char* cad1, char* cad2);
char *Potencia(char* cadena, int n);
int LongCadena(char* cadena);
void Prefijo(char* cadena);
void Sufijo(char* cadena);
void Subcadenas(char* cadena);
void Subsecuencias(char* cadena); //max12
char* truncarCadena(char* cadena, int n);
void limpiarBuffer();
char *RecuperarCadArch(int n);
int ValidarArch();

int main(){
    char *cadena, *cad2;
    int opcion, max, opcad, cadtxt1, cadtxt2;
    do {
        Menu();
        scanf("%d", &opcion);
        limpiarBuffer();

        if (opcion == 0){
            printf("\nHasta luego!\n");
            exit(0);
        } else if(opcion==7)
            max = 12;
        else
            max = MAX;

        

        if(!ValidarArch()) opcad = -1;
        else{
            printf("Desea escoger de las cadenas guardadas? n>0:Si | n<0:No\n");
            scanf("%d", &opcad);
            limpiarBuffer();
        }

        if(opcad<0){
            printf("Ingrese su cadena1 (maximo %d caracteres): \n", max);
            cadena = malloc((max+1)*sizeof(char));
            fgets(cadena, max, stdin);
            cadena[strcspn(cadena, "\n")] = '\0';        
            cadena = truncarCadena(cadena, max);

            guardar(cadena);
        } else {
            printf("Escoja para la cadena1: ");
            scanf("%d", &cadtxt1);
            cadena = RecuperarCadArch(cadtxt1);
        }

        switch(opcion) {
            case 1: //Concatenacion
                if(opcad<0){
                    printf("Ingrese su segunda cadena2 (maximo 50 caracteres): \n");
                    fgets(cad2, MAX+1, stdin);
                    cad2[strcspn(cad2, "\n")] = '\0';
                    cad2 = truncarCadena(cad2, MAX);

                    guardar(cad2);
                } else {                    
                    printf("Escoja para la cadena2: ");
                    scanf("%d", &cadtxt2);
                    cad2 = RecuperarCadArch(cadtxt2);
                }
                printf("Cadena1: %s\nCadena2: %s\n", cadena, cad2);
                char* res = Concatenacion(cadena, cad2);
                printf("ab: %s\n", res);
                guardar(res);
                break;
            case 2: //Potencia
                int n;
                printf("Ingrese su potencia: \n");
                scanf("%d", &n);
                limpiarBuffer();

                char *cadenaR = Potencia(cadena, n);
                printf("[%s]\n", cadenaR);
                guardar(cadenaR);
                break;
            case 3: //Longitud
                printf("|%s|: %d\n", cadena, LongCadena(cadena));
                break;
            case 4: //Prefijos
                printf("Prefijos: [");
                Prefijo(cadena);
                printf("]\n");
                break;
            case 5: //Sufijos
                printf("Sufijos: [");
                Sufijo(cadena);
                printf("]\n");
                break;
            case 6: //Subcadenas
                printf("Subcadenas: [");
                Subcadenas(cadena);
                printf("]\n");
                break;
            case 7: //Subsecuencias
                printf("Subsecuencias: [");
                Subsecuencias(cadena);
                printf("]\n");
                break;
            default:
                printf("\nOpcion invalida. Intente de nuevo.\n");
                break;
        }
    } while(opcion != 0);

    return 0;
}

void Menu(){
    printf("\n1. Concatenacion\n");
    printf("2. Potencia\n");
    printf("3. Longitud de cadena\n");
    printf("4. Prefijos\n");
    printf("5. Sufijos\n");
    printf("6. Subcadenas\n");
    printf("7. Subsecuencias\n");
    printf("0. Salir\n");
    printf("Seleccione una opcion: \n");
}

char* invCadena(char* cadena){
    int tam = strlen(cadena);
    char* cadinv = malloc((tam+1)*sizeof(char));
    for(int i=0, j=tam-1; cadena[i]!='\0'; i++, j--) cadinv[i] = cadena[j];
    cadinv[tam] = '\0';
    return cadinv;
}

char *Concatenacion(char* cad1, char* cad2){
    char* conc = malloc(strlen(cad1) + strlen(cad2) + 1);
    strcpy(conc, cad1);
    strcat(conc, cad2);
    return conc;
}

char *Potencia(char* cadena, int n){
    char* cad2;
    int tam = strlen(cadena);
    if(!n){
        cad2 = malloc(sizeof(char));
        cad2[0]='\0';
    } else {
        if(n>0){
            cad2 = (char*)malloc((tam*n+1)*sizeof(char));
            cad2[0]='\0';
            for(int i=0; i<n; strcat(cad2, cadena), i++);
        } else {
            cad2 = malloc((tam*(-n)+1)*sizeof(char));
            cad2[0]='\0';
            char *cadenainv = invCadena(cadena);
            for(int i=0; i<(-n); strcat(cad2, cadenainv), i++);
        }
    }
    return cad2;
}

int LongCadena(char* cadena){
    return strlen(cadena);
}

void Prefijo(char* cadena){
    int tam = strlen(cadena);
    for(int i=tam-1; i>=0; i--){
        for(int j=0; j<=i; j++) printf("%c", cadena[j]);
        printf(",");
    }
    printf(",");
}

void Sufijo(char* cadena){
    int tam = strlen(cadena);
    printf(" ,");
    for(int i = tam-1; i >= 0; i--){
        for(int j = i; j <= tam-1; j++)
            printf("%c", cadena[j]);

        if (i != 0){
            printf(",");
        }
    }
}

void Subcadenas(char* cadena){
    int n = strlen(cadena);

    printf(" ,");
    for (int i = 0; i < n; i ++){
        for (int j = n-1; j >= i; j--){
            for (int k = i; k <= j; k++){
                printf("%c", cadena[k]);
            }

            if (i != n-1){
                printf(",");
            }
        }
    }
}

void Subsecuencias(char *cadena) {
    int n = strlen(cadena);
    int total = 1 << n; 

    for (int i = 0; i < total; i++) {
        for (int j = 0; j < n; j++)
            // Verificamos si el j-ésimo bit está encendido en el número i
            if ((i >> j) & 1) printf("%c", cadena[j]);
        printf(",");
    }
}

void limpiarBuffer() {
    int c;
    do {
        c = getchar();
    } while (c != '\n' && c != EOF);
}

char* truncarCadena(char* cadena, int n){
    if(strlen(cadena)<=n) return cadena;
    int i;
    char* cadtrun = malloc((n+1)*sizeof(char));
    for(i=0; i<n; i++) cadtrun[i] = cadena[i];
    cadtrun[n] = '\0';
    return cadtrun;
}

void guardar(char* imprimir){
    FILE* archivo = fopen("resultado.txt", "a");
    fprintf(archivo, "%s\n", imprimir);
    fclose(archivo);
}

char *RecuperarCadArch(int n){
    FILE *archivo = fopen("resultado.txt", "r");
    int tam = MAX*200;
    char* buffer = malloc(tam);
    
    if(!archivo) return NULL;
    for(int i = 0; i<n; i++) fgets(buffer, tam, archivo);
    buffer[strcspn(buffer, "\n")] = '\0';

    fclose(archivo);
    return buffer;
}

int ValidarArch(){
    int band = 1, tam = MAX*200;
    FILE *archivo = fopen("resultado.txt", "r");
    char* buffer = malloc(tam);
    if(!archivo) band = 0;

    if(!fgets(buffer, tam, archivo)) band = 0; 
    fclose(archivo);
    return band;
}