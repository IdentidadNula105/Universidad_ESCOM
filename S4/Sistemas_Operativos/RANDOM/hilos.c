#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <pthread.h>

void* f1(){
    for(int i=0; i<6; i++) printf("Hilo 1: %d", i);
}

void* f2(){
    for(int i=0; i<6; i++) printf("Hilo 2: %d", i);
}

int main(){
    
}