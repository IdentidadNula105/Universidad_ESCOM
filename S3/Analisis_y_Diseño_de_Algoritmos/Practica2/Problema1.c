//Permutaciones que se pueden generar con una secuencia de caracteres (ABC). Lo reomendable es usar el archivo para guardar los resultados.
//Determinar la complejidad, pero basandote solamente en el numero de entradas y el numero de salidas.

#include <stdio.h>
#include <stdlib.h>

char **CrearMatriz(int i, int j);
void ImprimirMatriz(char **matriz, int i, int j);
char **PermutacionPalabra(int n, char *palabra);
int factorial(int n);

int main()
{
    char *palabra;
    int n;

    scanf("%d", &n);
    while((getchar()) !='\n');
    scanf("%s", palabra);
    
    ImprimirMatriz(PermutacionPalabra(n, palabra), factorial(n), n);
    return 0;
}

char **CrearMatriz(int f, int c){
    char **matriz = malloc(f*sizeof(char*));
    for(int k=0; k<f; k++) matriz[k] = malloc(c*sizeof(char));
    return matriz;
}

void ImprimirMatriz(char **matriz, int f, int c){
    for(int h=0; h<f; h++){
        for(int g=0; g<c; g++) printf("%c", matriz[h][g]);
        printf("\n");
    } 
}

int factorial(int n){
    if(!n) return 1;
    return n*factorial(n-1);
}

char **PermutacionPalabra(int n, char *palabra){
    if(n==1){//Si solo es una letra, se devuelve una matriz de 1x1 con dichi elemento guardado
        char **aux = CrearMatriz(1,1);
        aux[0][0]=palabra[0];
        return aux;
    }
    
    int aux=0, indice_subm=0, n_subper=factorial(n-1);//n_subper es el numero de permutaciones de la copia de la palabra
    
    char *copia_menor_palabra = malloc((n)*sizeof(char));
    char **subpermutaciones;//matriz que almacena las permutaciones de la copia de la palabra
    char **permutaciones = CrearMatriz(factorial(n), n);//matriz que guarda todas las permutaciones de la palabra

    

    for(int i=0; i<n; i++){//Se recorre la cadena de tal forma que la i-esima letra se intercambie con la primera, de tal forma que por cada letra haya una palabra copia diferente 

        aux=palabra[0];//Se intercambia la primera letra con la i-esima letra
        palabra[0]=palabra[i];
        palabra[i]=aux;
        
        for(int j=1; j<n; j++) copia_menor_palabra[j-1]=palabra[j];//Se copia la palabra omitiendo la primera letra
        copia_menor_palabra[n-1]='\0';

        subpermutaciones = PermutacionPalabra(n-1, copia_menor_palabra);//Se obtiene las permutaciones de la copia de la palabra

        while(indice_subm<(i+1)*n_subper){//Se agrega la letra omitida al al principio de cada elemento del conjunto de permutaciones de la copia
            for(int k=0; k<n; k++){
                if(k==0) permutaciones[indice_subm][k]=palabra[0];//La primera columna solo contiene a la letra omitida
                else permutaciones[indice_subm][k]=subpermutaciones[indice_subm-i*n_subper][k-1];//Se guarda las letras de las demas permutaciones en las columnas siguientes a la primera
            }
            indice_subm++;//el indice_subm recorre de 0 a n permutaciones de la copia
        }

        for(int l=0; l<n_subper; l++) free(subpermutaciones[l]);
        free(subpermutaciones);
    }

    free(copia_menor_palabra);//Liberacion de memoria

    return permutaciones;
}