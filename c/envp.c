#include <stdio.h>

int main(int argc, char **argv, char **envp){
	printf("The environment details are:\n");
	while(*envp != NULL){
		printf("%s\n", *(envp++));
	}
	return 0;
}
