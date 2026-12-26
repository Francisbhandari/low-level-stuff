#	as web_server.s -o web_server.o
#	ld web_server.o atoi.o -o web_server
#	./web_server

.intel_syntax noprefix
.global _start

_start:
#socket
mov rdi, 2
mov rsi, 1
mov rdx, 0
mov rax, 41
syscall

#saving socket fd number for future reference
push rax

#bind
mov rdi, rax
lea rsi, [rip+addr]
mov rdx, 16
mov rax, 49
syscall

#listen
mov rdi, [rsp]
mov rsi, 0
mov rax, 50
syscall

queue:
#accept
mov rdi, [rsp]
#lea rsi, [rip+addr_client]
#lea rdx, [rip+client_len]
xor rsi, rsi
xor rdx, rdx
mov rax, 43
syscall

#saving the socket fd for the current accepted client
push rax

#fork
mov rax, 57
syscall

test ax, ax
jz child_process
#close the accepted socket in parent
pop rdi
mov rax, 3
syscall
jmp queue


child_process:
#close the listening socket in child
pop rbx
pop rdi
mov rax, 3
syscall

push rbx

#read
mov rdi, [rsp]
sub rsp, 700
lea rsi, [rsp]
mov rdx, 700
mov rax, 0
syscall

#choose GET or POST
cmp dword ptr [rsp], 0x20544547		#should equal " TEG" when read in little endian
je GET
cmp dword ptr [rsp], 0x54534F50		#should equal "TSOP" when read in little endian
je POST
jmp close_child_and_exit

GET:
#open file
lea rdi, [rsp+3]
loop1:
inc rdi
cmp byte ptr [rdi], 0x20	#space is encountered and we change that to the null character
jne loop1
mov byte ptr [rdi], 0
lea rdi, [rsp+4]
mov rsi, 0
mov rax, 2
syscall
mov rbx, rax

#read file
mov rdi, rax
lea rsi, [rsp]
mov rdx, 700
mov rax, 0
syscall
push rax

#close file
mov rdi,rbx
mov rax, 3
syscall


pop rbx
#write response header
mov rdi, [rsp+700]
lea rsi, [rip+response_head]
mov rdx, 19
mov rax, 1
syscall

#write response body
mov rdi, [rsp+700]
lea rsi, [rsp]
mov rdx, rbx
mov rax, 1
syscall

jmp close_child_and_exit

POST:
#open file
lea rdi, [rsp+4]
loop2:
inc rdi
cmp byte ptr [rdi], 0x20	#changing space to null character
jne loop2
mov byte ptr [rdi], 0
lea rdi, [rsp+5]
mov rsi, 0x41
mov rdx, 0777
mov rax, 2
syscall
mov rbx, rax

#write POST body to file
call parse_POST
mov rdi, rbx
mov rax, 1
syscall

#close file
mov rdi, rbx
mov rax, 3
syscall

#write response header
mov rdi, [rsp+700]
lea rsi, [rip+response_head]
mov rdx, 19
mov rax, 1
syscall

jmp close_child_and_exit

close_child_and_exit:
add rsp, 700
#close accepted connection
pop rdi
mov rax, 3
syscall


#exit
mov rdi, 0
mov rax, 60
syscall

parse_POST:
#should first push content-length
#then push the starting address of the content
mov rdi, rsp
dec rdi
parsing_loop_1:
inc rdi
cmp byte ptr [rdi], 'C'
jne parsing_loop_1
cmp byte ptr [rdi+1], 'o'
jne parsing_loop_1
cmp byte ptr [rdi+2], 'n'
jne parsing_loop_1
cmp byte ptr [rdi+3], 't'
jne parsing_loop_1
cmp byte ptr [rdi+4], 'e'
jne parsing_loop_1
cmp byte ptr [rdi+5], 'n'
jne parsing_loop_1
cmp byte ptr [rdi+6], 't'
jne parsing_loop_1
cmp byte ptr [rdi+7], '-'
jne parsing_loop_1
cmp byte ptr [rdi+8], 'L'
jne parsing_loop_1
cmp byte ptr [rdi+9], 'e'
jne parsing_loop_1
cmp byte ptr [rdi+10], 'n'
jne parsing_loop_1
cmp byte ptr [rdi+11], 'g'
jne parsing_loop_1
cmp byte ptr [rdi+12], 't'
jne parsing_loop_1
cmp byte ptr [rdi+13], 'h'
jne parsing_loop_1

add rdi, 16

push rdi
call atoi
pop rdi

mov rdx, rax

#checking for /r/n/r/n that signifies end of header
parsing_loop_2:
inc rdi
cmp byte ptr [rdi], 13
jne parsing_loop_2
cmp byte ptr [rdi+1], 10
jne parsing_loop_2
cmp byte ptr [rdi+2], 13
jne parsing_loop_2
cmp byte ptr [rdi+3], 10
jne parsing_loop_2

add rdi, 4

mov rsi, rdi

ret


addr:
.byte 2,0
.byte 0,80
.4byte 0
.8byte 0

addr_client:
.8byte 0
.8byte 0

client_len:
.4byte 16

response_head:
.asciz "HTTP/1.0 200 OK\r\n\r\n"
