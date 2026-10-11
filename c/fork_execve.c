//when running, this executable and print_hello should be in the same directory
//the prompt is available before the child is terminated because the condition for prompt is parent termination and parent is terminated earlier

#include <unistd.h>
#include <stdio.h>

int main(){
	pid_t pid = fork();

	if(pid == 0){
		printf("Child\n");
		char *argv[] = {"print_hello", NULL};
		char *envp[] = {NULL};
		execve("./print_hello", argv, envp);
	}
	else{
		printf("Parent\n");
	}
	return 0;
}
