#include <stdio.h>

int main(int argc, char **argv){
	printf("Argument count: %d\n\n", argc);
	printf("The arguments are:\n");
	while(*argv != NULL){
		printf("%s\n", *(argv++));
	}
	return 0;
}
