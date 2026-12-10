#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>
#include <stdlib.h>

int main(){
	int fds[2];
	pipe(fds);
	printf("\033[34mUpper case converter\033[0m\n");

	pid_t p = fork();

	if(p == 0){	//child
		dup2(fds[0], STDIN_FILENO);
		close(fds[0]);
		close(fds[1]);	//unused
		char *argv[] = {"print_ucase.py", NULL};
		if(execve("./print_ucase.py", argv, NULL) < 0) exit(-1);
	}
	else{	//parent
		char buff[100];
		close(fds[0]);
		printf("Start entering, print exit to exit\n");	
		while(1){
			scanf("%99s", buff);
			write(fds[1], buff, strlen(buff));
			write(fds[1], "\n", 1);
			if(strcmp(buff, "exit") == 0)
				break;
		}
		close(fds[1]);
	}
	int status;
	pid_t wpid = waitpid(p, &status, 0);
	if(WIFEXITED(status))
		printf("Child exited with status %d\n", WEXITSTATUS(status));
	return 0;
}
