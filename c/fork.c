//dispaying scheduling of parent and child

#include <unistd.h>
#include <stdio.h>

int main(){
	pid_t pid = fork();

	if(pid == 0){
		for(int i=0;i<100;i++)
			printf("Child\n");
	}
	else{
		for(int i=0;i<100;i++)
			printf("Parent\n");
	}
	return 0;
}
