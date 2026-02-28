#include <stdio.h>
#include <stdlib.h>
#include <math.h>

void menu();
void teoria();
double *CalcRaiz(double a, double b, double c);
void CalcEcuDifSegOrdHom(double *sol);

int main(){
    CalcEcuDifSegOrdHom(CalcRaiz(1, 6, 9));
    return 0;
}

//m1,2 = (-b +/-(b^2-4ac)^(1/2))/2a
double *CalcRaiz(double a, double b, double c){
    double det;
    double *sol;
    
    det = pow(b, 2) - 4*a*c;
    sol = malloc(3*sizeof(double));

    if(det<0){
        sol[0] = -b/(2*a);
        sol[1] = sqrt(-det)/(2*a);
        sol[2] = 1;
    } else {
        sol[0] = (-b + sqrt(det))/(2*a);
        sol[1] = (-b - sqrt(det))/(2*a);
        sol[2] = 2;
    }
    
    return sol;
}

void CalcEcuDifSegOrdHom(double *sol){
    char m1[10], m2[10];

    snprintf(m1, sizeof(m1), "%.2f", sol[0]);
    snprintf(m2, sizeof(m2), "%.2f", sol[1]);

    if(sol[2] == 1){
        printf("yc = C1e^(%sx)cos(%sx) + C2e^(%sx)sen(%sx)", m1, m2, m1, m2);
    } else if(sol[2] == 2){
        if(sol[0] == sol[1]){
            printf("yc = C1e^(%sx) + C2xe^(%sx)", m1, m2);
        } else {
            printf("yc = C1e^(%sx) + C2e^(%sx)", m1, m2);
        }
    } else {
        printf("WHAT??");
    }
}