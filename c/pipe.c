#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <unistd.h>

int main(){
	int fds[2];
	pipe(fds);
	printf("Parent prints in red, child prints in blue\n");
	//pipe() returns data in the order {read_end, write_end} where read_end is the fd from which the program reads, ie flows out of pipe
	pid_t pid = fork();

	if(pid == 0){	//child prints in blue
		printf("\033[34mI am child\033[0m\n");
		close(fds[1]);	//unused in child
		char buff[100];
		ssize_t n = read(fds[0], buff, sizeof(buff)-1);
		if(n<0)exit(-1);
		buff[n] = '\0';
		printf("\033[34m%s\033[0m\n", buff);
		exit(0);
	}
	else{	//parent prints in red
		printf("\033[31mI am parent and i am sending hello to child\033[0m\n");
		close(fds[0]);	//close read_end, beacuse we are writing from parent
		
		char *buff = "hello";
		write(fds[1], buff, 5);
		//printf("%s", buff);	//stdout is fully buffered when piped, so use fflush. isn't required with write() as it writes directly to fd
		//fflush(stdout);
		close(fds[1]);
	}
	int status;
	pid_t wpid = waitpid(pid, &status, 0);
	if(WIFEXITED(status))
		printf("Child exited with status %d\n", WEXITSTATUS(status));

	return 0;
}
