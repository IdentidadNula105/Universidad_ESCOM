/*
23/11/26
Practica 5
Una calculadora de subneting para cualquier clase de IP.
NOTA: este programa fue hecho en un sistema windows de 64 bits y por ello, el tamaño del int es de 4 bytes.
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef struct subnconfig{
    unsigned char* IP, nbiSRreq, nbiHostreq, opcion;
    int nSR, nHost;
} SubnConfig;
SubnConfig* requestSubnetigConfig();
void Subneting(SubnConfig* SbnCf);
void printSubnetingConfig(SubnConfig *SbnCf);

unsigned char getClassIP(unsigned char *IP);
unsigned char* getverifyIP(char* IP);
void printIP(unsigned char* IP);
void printIntIP(unsigned int ip);

void limpiarBuffer();

int main(){
    Subneting(requestSubnetigConfig());
    return 0;
}

SubnConfig* requestSubnetigConfig(){
    // SubnConfig = {{IP1, IP2, IP3, IP4}, nSR, nH, nbiSRreq, nbiHostreq, opcion}
    unsigned char  *IP, opt;
    SubnConfig *SbnCf = malloc(sizeof(SubnConfig));
    char cadip[16];

    printf("Ingrese la IP que desee subnetear: ");
    fgets(cadip, sizeof(cadip), stdin);
    cadip[strcspn(cadip, "\n")] = '\0';

    IP = getverifyIP(cadip);

    if(!IP){
        printf("\nIP INVALIDA.");
        free(SbnCf);
        return NULL;
    }

    SbnCf->IP = IP;
    
    do{
        printf("\nEscoja una opcion: \n1. Numero de subredes solamente.\n2. Numero de host solamente.\n3. Ambas.\n");
        scanf("%hhu", &opt);
        SbnCf->opcion = opt;
    } while (opt!=1 && opt!=2 && opt!=3);

    limpiarBuffer();
    switch(SbnCf->opcion){
        case 1://SR
            printf("\nIngrese el numero de subredes: ");
            scanf("%d", &SbnCf->nSR);
            SbnCf->nHost = 1;
        break;
        case 2://H
            printf("\nIngrese el numero de host: ");
            scanf("%d", &SbnCf->nHost);
            SbnCf->nbiSRreq = 1;
        break;
        default://SR y H
            printf("\nIngrese el numero de subredes: ");
            scanf("%d", &SbnCf->nSR);

            printf("\nIngrese el numero de host: ");
            scanf("%d", &SbnCf->nHost);
        break;
    }
    
    return SbnCf;
}

void Subneting(SubnConfig* SbnCf){
    // SubnConfig = {{IP1, IP2, IP3, IP4}, nSR, nH, nbiSRreq, nbiHostreq, opcion}
    if(!SbnCf) return;
    unsigned char nbidisp;

    nbidisp = (4 - getClassIP(SbnCf->IP) - 64)*8;//Se obtiene el numero de bits disponibles a manipular

    switch (SbnCf->opcion){
    case 1://SR
        SbnCf->nbiSRreq = ceil(log(SbnCf->nSR)/log(2));
        if(SbnCf->nbiSRreq > (nbidisp-2)){//Siempre deben de quedar los primeros 2 bits, puesto que el numero de host minimo para una SR es de 4 (SR, BRD, Host, DG)
            printf("\nNumero de subredes demasiado grande para esta IP.");
            return;
        } else {
            SbnCf->nbiHostreq = nbidisp-SbnCf->nbiSRreq;
            printSubnetingConfig(SbnCf);
        }
    break;
    case 2://H
        SbnCf->nbiHostreq = ceil(log(SbnCf->nHost+2)/log(2));//Se agregan dos direcciones debido a la dir de SR y de BRD
        if(SbnCf->nbiHostreq > nbidisp){
            printf("\nNumero de host demasiado grande para esta IP.");
            return;
        } else {
            SbnCf->nbiSRreq = nbidisp - SbnCf->nbiHostreq;
            printSubnetingConfig(SbnCf);
        }
    break;
    default://SR y H
        SbnCf->nbiSRreq = ceil(log(SbnCf->nSR)/log(2));
        SbnCf->nbiHostreq = ceil(log(SbnCf->nHost+2)/log(2));
        if((SbnCf->nbiSRreq + SbnCf->nbiHostreq) <= nbidisp){
            SbnCf->nbiSRreq = nbidisp - SbnCf->nbiHostreq;
            printSubnetingConfig(SbnCf);
        } else {
            printf("\nNumero de subredes o host demasiado grande para esta IP.");
        }
    break;
    }

}

void printSubnetingConfig(SubnConfig *SbnCf){
    // SubnConfig = {{IP1, IP2, IP3, IP4}, nSR, nH, nbiSRreq, nbiHostreq, opcion}
    unsigned int ip, ipbase, dirSR, dirRangoA, dirRangoBDG, dirBRD;
    unsigned char biPorcRed, biPorcHost;
    if(!SbnCf) return;

    biPorcRed = (getClassIP(SbnCf->IP)-64)*8;
    biPorcHost = 32 - biPorcRed;

    ip = (SbnCf->IP[0]<<24)+(SbnCf->IP[1]<<16)+(SbnCf->IP[2]<<8)+(SbnCf->IP[3]);
    
    printf("\n\nIP recibida: ");
    printIP(SbnCf->IP);

    printf("\nMascara por defecto: ");
    printIntIP((~((unsigned int)0))<<biPorcHost);
    printf(" | /%hhu", biPorcRed);

    printf("\nMascara personalizada: ");
    printIntIP((~((unsigned int)0))<<((4-getClassIP(SbnCf->IP)-64)*8-SbnCf->nbiSRreq));
    printf(" | /%hhu", biPorcRed+SbnCf->nbiSRreq);

    printf("\nBits prestados: %hhu", SbnCf->nbiSRreq);
    printf("\nSubredes totales: %.1f", pow(2, SbnCf->nbiSRreq));
    printf("\nHost totales (por SR): %.1f", pow(2, SbnCf->nbiHostreq));
    printf("\nHost utilizables (por SR): %.1f", pow(2, SbnCf->nbiHostreq) - 2);

    if(getClassIP(SbnCf->IP) == 'C'){
        printf("\n\n%-3s\t%-15s\t%-30s\t%-15s\t%-15s", "No. SR", "Dir. Subred", "Rango", "Dir. Broadcast", "Default Gateway");
        ipbase = ip & ((~((unsigned int)0))<<biPorcHost);//Apagamos la parte de host de la mascara original para agregar la SUBRED y y la SUBHOST
        for(unsigned long long i=0; i<(1ULL << SbnCf->nbiSRreq); i++){
            
            dirSR = ipbase | ((i)<<(SbnCf->nbiHostreq));
            dirBRD = dirSR | (~((unsigned int)0))>>((SbnCf->nbiSRreq + biPorcRed));
            dirRangoA = dirSR + 1;
            dirRangoBDG = dirBRD - 1;
            printf("\n");
            printf("%llu", i);
            printf("\t");
            printIntIP(dirSR);
            printf("\t");
            printIntIP(dirRangoA);
            printf(" - ");
            printIntIP(dirRangoBDG);
            printf("\t");
            printIntIP(dirBRD);
            printf("\t");
            printIntIP(dirRangoBDG);
        }
    }
}

unsigned char getClassIP(unsigned char *IP){
	unsigned char c = 'A';
	if(128 & IP[0]){
		if(64 & IP[0]){
	    	if(32 & IP[0]){
				if(16 & IP[0]) c = 'E';
	    		else c = 'D';
	    	} else {
				c = 'C';
			}
		} else {
			c = 'B';
		}
	}

    return c;
}

unsigned char* getverifyIP(char* ipcad){
    //AFD para validar la sintaxis de la IP dada en cadena
    //Son 17 estados, donde el ultimo (16) es el estado basura
    //No escribire su funcion de transcicion, pideselo a gemini o algo asi
    unsigned char est_actual = 0, iip = 0, *IP = malloc(4*sizeof(unsigned char));

    while(ipcad[iip] != '\0'){
        switch (est_actual){
        case 0:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 1;
                IP[0] = ipcad[iip] - '0';
            } else
                est_actual = 16;
        break;
        case 1:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 2;
                IP[0] = IP[0]*10 + (ipcad[iip] - '0');
            } else if (ipcad[iip] == '.')
                est_actual = 4;
            else
                est_actual = 16;
            
        break;
        case 2:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 3;
                IP[0] = IP[0]*10 + (ipcad[iip] - '0');
            } else if (ipcad[iip] == '.')
                est_actual = 4;
            else
                est_actual = 16;
        break;
        case 3:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9)
                est_actual = 16;
            else if (ipcad[iip] == '.')
                est_actual = 4;
            else
                est_actual = 16;
        break;
        case 4:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 5;
                IP[1] = ipcad[iip] - '0';
            } else
                est_actual = 16;
        break;
        case 5:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 6;
                IP[1] = IP[1]*10 + (ipcad[iip] - '0');
            } else if (ipcad[iip] == '.')
                est_actual = 8;
            else
                est_actual = 16;
        break;
        case 6:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 7;
                IP[1] = IP[1]*10 + (ipcad[iip] - '0');
            } else if (ipcad[iip] == '.')
                est_actual = 8;
            else
                est_actual = 16;
        break;
        case 7:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9)
                est_actual = 16;
            else if (ipcad[iip] == '.')
                est_actual = 8;
            else
                est_actual = 16;
        break;
        case 8:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 9;
                IP[2] = ipcad[iip] - '0';
            } else
                est_actual = 16;
        break;
        case 9:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 10;
                IP[2] = IP[2]*10 + (ipcad[iip] - '0');
            } else if (ipcad[iip] == '.')
                est_actual = 12;
            else
                est_actual = 16;
        break;
        case 10:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 11;
                IP[2] = IP[2]*10 + (ipcad[iip] - '0');
            } else if(ipcad[iip] == '.')
                est_actual = 12;
            else
                est_actual = 16;
        break;
        case 11:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9)
                est_actual = 16;
            else if(ipcad[iip] == '.')
                est_actual = 12;
            else
                est_actual = 16;
        break;
        case 12:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 13;
                IP[3] = ipcad[iip] - '0';
            } else
                est_actual = 16;
        break;
        case 13:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 14;
                IP[3] = IP[3]*10 + (ipcad[iip] - '0');
            } else
                est_actual = 16;
        break;
        case 14:
            if(0 <= (ipcad[iip] - '0') && (ipcad[iip] - '0') <= 9){
                est_actual = 15;
                IP[3] = IP[3]*10 + (ipcad[iip] - '0');
            } else
                est_actual = 16;
        break;
        default:
            est_actual = 16;
        break;
        }
        iip++;
    }
    if((est_actual == 13 || est_actual == 14 || est_actual == 15) && getClassIP(IP) != 'D' && getClassIP(IP) != 'E' && IP[0]<256 && IP[1]<256 && IP[2]<256 && IP[3]<256)
        return IP;
    else {
        free(IP);
        return NULL;
    }
}

void printIP(unsigned char* IP){
    printf("%hhu.%hhu.%hhu.%hhu", IP[0], IP[1], IP[2], IP[3]);
}

void printIntIP(unsigned int ip){
    printf("%hhu.%hhu.%hhu.%hhu", (unsigned char)(ip>>24), (unsigned char)(ip>>16), (unsigned char)(ip>>8), (unsigned char)(ip));
}

void limpiarBuffer(){
    int c;
    do {
        c = getchar();
    } while (c != '\n' && c != EOF);
}