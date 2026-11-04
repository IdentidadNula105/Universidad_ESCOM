#include <stdio.h>
#include <stdlib.h>

void clase_IP(unsigned char IP[]);

int main(){
	unsigned char IP[] = {10, 0, 0, 1};
	clase_IP(IP);
}

void clase_IP(unsigned char IP[]){
	unsigned char MR [] = {255, 0, 0, 0};
	unsigned char RED[4];
	unsigned char BROAD[4];
	unsigned char c = 'A', red = 1, broad = 1;

	if(128 & IP[0]){
		if(64 & IP[0]){
	    	if(32 & IP[0]){
				MR[3] = 1;
				if(16 & IP[0]) c = 'E';
	    		else c = 'D';
	    	} else {
				MR[1] = 255;
				MR[2] = 255;
				c = 'C';
			}
		} else {
			MR[1] = 255;
			c = 'B';
		}
	}

	printf("\nClase: %c", c);
	if(!MR[3]){
		for(unsigned char i=0; i<4; i++){
			RED[i] = IP[i]&MR[i];
			BROAD[i] = IP[i]|(unsigned char)~(MR[i]);
			if (IP[i] != RED[i]) red = 0;
            if (IP[i] != BROAD[i]) broad = 0;
		}
		if(red)
			printf("\nTipo RED");
		else if(broad)
			printf("\nTipo BROADCAST");
		else
			printf("\nTipo HOST");
		printf("\nDireccion de Red: %hhu.%hhu.%hhu.%hhu", RED[0], RED[1], RED[2], RED[3]);
		printf("\nDireccion de Broadcast: %hhu.%hhu.%hhu.%hhu", BROAD[0], BROAD[1], BROAD[2], BROAD[3]);
		printf("\nRango: %hhu.%hhu.%hhu.%hhu - %hhu.%hhu.%hhu.%hhu", RED[0], RED[1], RED[2], RED[3]+1, BROAD[0], BROAD[1], BROAD[2], BROAD[3]-1);
	}
}