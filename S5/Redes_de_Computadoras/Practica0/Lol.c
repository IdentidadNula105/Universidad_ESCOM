#include <stdio.h>
#include <stdlib.h>

void Par_Impar(unsigned char n);
void biton(char c);

void bit3_onoff(unsigned char n);
void limpiarBuffer();

int main(){
    unsigned char n = 0;
    char c = 0;

    for(unsigned char i=0; i<50; i++) printf("\n\nHola Nidia :O No.%d", i+1);

    printf("\nIngrese un numero: ");
    scanf("%d", &n);
    limpiarBuffer();
    printf("\nIngrese una cadena: ");
    scanf("%c", &c);
    

    Par_Impar(n);
    biton(c);

return 0;
}

void biton(char c){
    unsigned char cont = 0;
    while(c){
        if(c & 1) cont++;
        c = c>>1;
    }

    printf("\nLa cadena %c tiene %d bit encendido(s)", c, cont);
}

void Par_Impar(unsigned char n){
    if(n & 1) printf("\nNumero impar");
    else printf("\nNumero par");
    return;
}

void bit3_onoff(unsigned char n){
    if(n & 8) printf("\nY esta encendido");
    else printf("\nY esta apagado");
}

void limpiarBuffer() {
    char c;
    do {
        c = getchar();
    } while (c != '\n');
}