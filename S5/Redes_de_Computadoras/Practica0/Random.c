#include <stdio.h>
#include <stdlib.h>

int biton(char c);
void Par_Impar(int n);

int main(){
    
    //printf("{%d}", biton('d'));
    //Par_Impar(44);
        
    return 0;
}

int biton(char c){
    char aux = c;
    int cont = 0;
    while(aux){
        if(aux & 1) cont++;
        aux = aux/2;
    }
    return cont;
}

void Par_Impar(int n){
    if(n & 1) printf("\nNumero impar");
    else printf("\nNumero par");
    return;
}