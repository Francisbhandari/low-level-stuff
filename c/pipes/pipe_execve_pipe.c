//parent takes input and sends to child
//child changes that to uppercase and sends to parent
//parent applies caesar cipher with key 1

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <string.h>

int main(){
	int fd1[2];		//from parent to child
	int fd2[2];		//from child to parent
	pipe(fd1);
	pipe(fd2);
	printf("Press exit to exit\n");

	pid_t p = fork();

	if (p == 0){	//child
		close(fd1[1]);
		close(fd2[0]);
		dup2(fd1[0], STDIN_FILENO);
		dup2(fd2[1], STDOUT_FILENO);
		close(fd1[0]);
		close(fd2[1]);

		char *argv[] = {"ucase.py", NULL};
		if(execve("./ucase.py", argv, NULL) < 0) exit(-1);
	}
	else{		//parent
		close(fd1[0]);
		close(fd2[1]);
		while(1){
			char buff[100];
			scanf(" %99[0-9 A-Za-z]", buff);
			if(strcmp(buff, "exit") == 0)
				break;
			write(fd1[1], buff, strlen(buff));
			write(fd1[1], "\n", 1);
			int n = read(fd2[0], buff, sizeof(buff)-1);
			buff[n-1] = '\0';

			//caeser cipher part
			int key = 1;
			char *tmp = buff;
			while(*tmp){
				if(*tmp>='A' && *tmp<='Z')
					*tmp = 'A' + (*tmp - 'A' + 1)%26;
				tmp++;
			}
			printf("\033[32m%s\033[0m\n", buff);
		}
		close(fd1[1]);
		close(fd2[0]);
	}
	int status;
	pid_t wpid = waitpid(p, &status, 0);
	if(WIFEXITED(status))
		printf("Child existed with status %d\n", WEXITSTATUS(status));
	return 0;
}

