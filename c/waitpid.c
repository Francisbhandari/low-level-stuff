//when running, this executable and print_hello should be in the same directory

#include <unistd.h>
#include <stdio.h>
#include <sys/wait.h>

int main(){
	pid_t pid = fork(); //for child, pid=0; for parent, pid = child's pid

	if(pid == 0){
		printf("Child\n");
		char *argv[] = {"print_hello", NULL};
		char *envp[] = {NULL};
		execve("./print_hello", argv, envp);
	}
	else{
		printf("Parent\n");
		waitpid(pid, NULL, 0); //pid refers to child here
	}
	return 0;
}
