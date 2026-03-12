#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
int id_proc;
id_proc = fork();
if(!id_proc){
printf("Soy el proceso hijo.\n");
exit(0);
} else {
printf("Soy el proceso padre.\n");
exit(0);
}
}
