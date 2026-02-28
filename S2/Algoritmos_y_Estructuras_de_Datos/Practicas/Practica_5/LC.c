#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

typedef struct Nodo {
    char data[10];
    struct Nodo *next;
    struct Nodo *prev;
}Nodo;

Nodo *creatNodo(char *data){
    Nodo *new = (Nodo*) malloc(sizeof (Nodo));
    strncpy(new->data,data,sizeof (new->data)-1);
    new->next=NULL;
    new->prev=NULL;
    return new;
}

void inserBegin(Nodo **head, char *data) {
    Nodo *new = creatNodo(data);

    if (*head == NULL) {
        *head = new;
        new->next = new;
        new->prev = new;
        return;
    }

    Nodo *last = (*head)->prev;

    new->next = *head;
    new->prev = last;
    (*head)->prev = new;
    last->next = new;
    *head = new;
}

void inserLast(Nodo **head, char *data) {
    if (*head == NULL) {
        inserBegin(head, data);
        return;
    }

    Nodo *new = creatNodo(data);
    Nodo *last = (*head)->prev;

    new->next = *head;
    new->prev = last;
    last->next = new;
    (*head)->prev = new;
}


void deletNodo(struct Nodo** head, char *dato) {
    if (*head == NULL) return;

    struct Nodo *actual = *head, *previo = NULL;


    while (actual->data != dato) {
        if (actual->next == *head) {
            printf("Dato no encontrado\n");
            return;
        }
        previo = actual;
        actual = actual->next;
    }


    if (actual == *head && actual->next == *head) {
        *head= NULL;
        free(actual);
        return;
    }

    // Si hay múltiples nodos
    if (actual == *head) { // Si es el primer nodo
        struct Nodo* ultimo = *head;
        while (ultimo->next != *head) {
            ultimo = ultimo->next;
        }
        *head = (*head)->next;
        ultimo->next = *head;
        free(actual);
    } else if (actual->next == *head) { // Si es el último nodo
        previo->next = *head;
        free(actual);
    } else { // Nodo intermedio
        previo->next = actual->next;
        free(actual);
    }
}

void printList(struct Nodo **head){
    struct Nodo *actual=*head;
    if(actual==NULL) return;
    do{
        printf("%s\n",actual->data);
        actual=actual->next;
    }while(actual!=*head);
}

void clear_input_buffer() {
    int c;
    while ((c = getchar()) != '\n' && c != EOF) {}
}

void comand(char *cm){
    char com [512*2];
    char aux[512];
    if (strcmp(cm,"dir")==0){
        snprintf(com, sizeof(com), "%s -l", cm);
        system(com);
    }else if(strcmp(cm,"pwd")==0){
        snprintf(com,sizeof(com), "%s ",cm);
        system(com);
    }else if(strcmp(cm, "mkdir")==0 || strcmp(cm,"rmdir")==0 || strcmp(cm,"rm")==0 || 
        strcmp(cm,"cp")==0 || strcmp(cm, "touch")==0 || strcmp(cm,"find")==0){
        clear_input_buffer(); // Clear leftover newlines before reading
        printf("Ingrese nombre del archivo/directorio: ");
        if (fgets(aux, sizeof(aux), stdin) == NULL) {
            perror("Error reading input");
            return;
        }

        // Remove trailing newline
        aux[strcspn(aux, "\n")] = '\0';

        snprintf(com, sizeof(com), "%s %s", cm, aux);
        system(com);

    }else{
        printf("ERROR");
    }
    
}

void loopWind(Nodo **head) {
    if (*head == NULL) {
        printf("La lista de comandos esta vacia\n");
        return;
    }

    Nodo *actual = *head;

    printf("Controles: (a) - Anterior |  (s) - Siguiente | 'e' - Salir | 'j' ejecutar comando \n");
    printf("Dato actual: %s\n", actual->data);
    char go;
    while (1) {
        go = getchar();  // Lee el carácter sin esperar Enter

        if (go == 'a' || go == 'A') {  // 'u' para ir al anterior
            actual = actual->prev;
            printf("Dato actual: %s\n", actual->data);
        }
        else if (go == 's' || go == 'S') {  // 'd' para ir al siguiente

            actual = actual->next;
            printf("Dato actual: %s\n", actual->data);
        }else if (go =='j'|| go == 'J' ){
            comand(actual->data);
        }else if (go == 'e' || go == 'E') {  // 'e' para salir
            printf("Saliendo...\n");
            break;
        }
    }
}

int main() {

    Nodo* cabeza = NULL;

    inserBegin(&cabeza, "pwd");
    inserBegin(&cabeza,"ls");
    inserLast(&cabeza,"mkdir");
    inserLast(&cabeza,"rmdir");
    inserLast(&cabeza,"rm");
    inserLast(&cabeza,"cp");
    inserLast(&cabeza,"touch");
    inserLast(&cabeza,"find");
    //inserLast(&cabeza,"cd");

    printf("Lista completa:\n");
    printList(&cabeza); 

    printf("\nNavegacion:\n");
    loopWind(&cabeza);


    return 0;
}