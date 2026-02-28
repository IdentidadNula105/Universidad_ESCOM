#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_DIGITS 2000


int temp1[MAX_DIGITS], temp2[MAX_DIGITS], temp3[MAX_DIGITS];
int temp4[MAX_DIGITS], temp5[MAX_DIGITS], temp6[MAX_DIGITS];


int crear_numero(const char* str, int digitos[]) {
    int len = strlen(str);
    
    for (int i = 0; i < len; i++) {
        digitos[i] = str[len - 1 - i] - '0';
    }
    
    return len;
}


void imprimir_numero(int digitos[], int longitud) {
    int inicio = longitud - 1;
    
    while (inicio > 0 && digitos[inicio] == 0) inicio--;
    
    for (int i = inicio; i >= 0; i--) {
        printf("%d", digitos[i]);
    }
}

// Normalizar (remover ceros a la izquierda)
int normalizar(int digitos[], int longitud) {
    while (longitud > 1 && digitos[longitud - 1] == 0) {
        longitud--;
    }
    return longitud;
}

int sumar(int a[], int len_a, int b[], int len_b, int resultado[]) {
    int max_len = (len_a > len_b) ? len_a : len_b;
    int carry = 0;
    int len_res = 0;
    
    for (int i = 0; i < max_len || carry; i++) {
        int suma = carry;
        if (i < len_a) suma += a[i];
        if (i < len_b) suma += b[i];
        
        resultado[i] = suma % 10;
        carry = suma / 10;
        len_res = i + 1;
    }
    
    return normalizar(resultado, len_res);
}


int restar(int a[], int len_a, int b[], int len_b, int resultado[]) {
    int borrow = 0;
    int len_res = 0;
    
    for (int i = 0; i < len_a; i++) {
        int resta = a[i] - borrow;
        if (i < len_b) resta -= b[i];
        
        if (resta < 0) {
            resta += 10;
            borrow = 1;
        } else {
            borrow = 0;
        }
        
        resultado[i] = resta;
        len_res = i + 1;
    }
    
    return normalizar(resultado, len_res);
}

// Multiplicar por 10^n (desplazar)
void desplazar(int origen[], int len, int n, int destino[]) {
    for (int i = 0; i < n; i++) destino[i] = 0;
 
    for (int i = 0; i < len; i++) destino[i + n] = origen[i];
}


int multiplicar_simple(int a[], int len_a, int b[], int len_b, int resultado[]) {
    for (int i = 0; i < len_a + len_b; i++) {
        resultado[i] = 0;
    }
    
    for (int i = 0; i < len_a; i++) {
        int carry = 0;
        for (int j = 0; j < len_b || carry; j++) {
            int prod = resultado[i + j] + carry;
            if (j < len_b) {
                prod += a[i] * b[j];
            }
            resultado[i + j] = prod % 10;
            carry = prod / 10;
        }
    }
    
    int len_res = len_a + len_b;
    return normalizar(resultado, len_res);
}


int karatsuba(int x[], int len_x, int y[], int len_y, int resultado[]) {
    // Caso base: números pequeños
    if (len_x < 10 || len_y < 10) return multiplicar_simple(x, len_x, y, len_y, resultado);
    
    // Calcular punto medio
    int n = (len_x > len_y) ? len_x : len_y;
    int mitad = n / 2;
    
    // Dividir x en alto y bajo
    int x_bajo[MAX_DIGITS], x_alto[MAX_DIGITS];
    int len_x_bajo = (mitad < len_x) ? mitad : len_x;
    int len_x_alto = (len_x > mitad) ? len_x - mitad : 0;
    
    for (int i = 0; i < len_x_bajo; i++) x_bajo[i] = x[i];
    
    for (int i = 0; i < len_x_alto; i++) x_alto[i] = x[mitad + i];
    
    if (len_x_alto == 0) {
        x_alto[0] = 0;
        len_x_alto = 1;
    }
    
    // Dividir y en alto y bajo
    int y_bajo[MAX_DIGITS], y_alto[MAX_DIGITS];
    int len_y_bajo = (mitad < len_y) ? mitad : len_y;
    int len_y_alto = (len_y > mitad) ? len_y - mitad : 0;
    
    for (int i = 0; i < len_y_bajo; i++) y_bajo[i] = y[i];
    
    for (int i = 0; i < len_y_alto; i++) y_alto[i] = y[mitad + i];

    if (len_y_alto == 0) {
        y_alto[0] = 0;
        len_y_alto = 1;
    }
    
    // z0 = x_bajo * y_bajo
    int z0[MAX_DIGITS];
    int len_z0 = karatsuba(x_bajo, len_x_bajo, y_bajo, len_y_bajo, z0);
    
    // z2 = x_alto * y_alto
    int z2[MAX_DIGITS];
    int len_z2 = karatsuba(x_alto, len_x_alto, y_alto, len_y_alto, z2);
    
    // suma_x = x_bajo + x_alto
    int suma_x[MAX_DIGITS];
    int len_suma_x = sumar(x_bajo, len_x_bajo, x_alto, len_x_alto, suma_x);
    
    // suma_y = y_bajo + y_alto
    int suma_y[MAX_DIGITS];
    int len_suma_y = sumar(y_bajo, len_y_bajo, y_alto, len_y_alto, suma_y);
    
    // z1 = suma_x * suma_y
    int z1[MAX_DIGITS];
    int len_z1 = karatsuba(suma_x, len_suma_x, suma_y, len_suma_y, z1);
    
    // z1 = z1 - z2 - z0
    int len_t1 = restar(z1, len_z1, z2, len_z2, temp1);
    int len_t2 = restar(temp1, len_t1, z0, len_z0, temp2);
    
    // Desplazar z2 por 2*mitad
    desplazar(z2, len_z2, 2 * mitad, temp3);
    int len_z2_desp = len_z2 + 2 * mitad;
    
    // Desplazar (z1-z2-z0) por mitad
    desplazar(temp2, len_t2, mitad, temp4);
    int len_medio = len_t2 + mitad;
    
    // Sumar todo: z2_desp + medio + z0
    int len_t5 = sumar(temp3, len_z2_desp, temp4, len_medio, temp5);
    int len_final = sumar(temp5, len_t5, z0, len_z0, resultado);
    
    return len_final;
}

int main() {
    char num1_str[MAX_DIGITS], num2_str[MAX_DIGITS];
    
    printf("Primer numero: ");
    scanf("%s", num1_str);
    
    printf("Segundo nmero: ");
    scanf("%s", num2_str);
    
    int num1[MAX_DIGITS], num2[MAX_DIGITS];
    int len1 = crear_numero(num1_str, num1);
    int len2 = crear_numero(num2_str, num2);
    
    int resultado[MAX_DIGITS];
    int len_res = karatsuba(num1, len1, num2, len2, resultado);
    
    
    imprimir_numero(resultado, len_res);
    printf("\n");
    
    return 0;
}