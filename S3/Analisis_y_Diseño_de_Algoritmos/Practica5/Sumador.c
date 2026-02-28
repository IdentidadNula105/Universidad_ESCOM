#include <stdio.h>
#include <stdlib.h>

int *SumaLong(int *A, int *B, int An, int Bn);
void printarr(int n, int * arr);

int main(){
    int a[]={1,2,3,4,5,6,7,8,9,1,2,3,4,5,5};
    int b[]={3,4,5,6,7,8,9,1,2,3,4,5,5};
    int *c = SumaLong(a, b, 15, 13);
    printarr(16, c);
    return 0;
}

void printarr(int n, int * arr){
    for(int i=0; i<n; i++) printf("%d ", arr[i]);
}

int *SumaLong(int *A, int *B, int An, int Bn){
    int sum=0, acarr=0, Cn=0, *C;

    if(An>Bn || An == Bn) Cn = An + 1;
    else Cn = Bn + 1;

    C = malloc(Cn * sizeof(int));

    for(int i=Cn-1, j=An-1, k=Bn-1; i>=0; i--, j--, k--){
        if(j<0 && k<0) sum = acarr;
        else if(j>=0 && k<0) sum = A[j] + acarr;
        else if(j<0 && k>=0) sum = B[k] + acarr;
        else sum = A[j] + B[k] + acarr;
        C[i] = sum%10;
        acarr = sum/10;
    }

    return C;
}