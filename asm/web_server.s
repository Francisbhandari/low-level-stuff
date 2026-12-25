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
sub rsp, 200
lea rsi, [rsp]
mov rdx, 200
mov rax, 0
syscall

#open file
lea rdi, [rsp+3]
loop1:
inc rdi
cmp byte ptr [rdi], ' '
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
mov rdx, 200
mov rax, 0
syscall
push rax

#close file
mov rdi,rbx
mov rax, 3
syscall


pop rbx
#write response header
mov rdi, [rsp+200]
lea rsi, [rip+response]
mov rdx, 19
mov rax, 1
syscall

#write response body
mov rdi, [rsp+200]
lea rsi, [rsp]
#lea rsi, [rip+response]
mov rdx, rbx
mov rax, 1
syscall

add rsp, 200
#close accepted connection
pop rdi
mov rax, 3
syscall


#exit
mov rdi, 0
mov rax, 60
syscall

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

response:
.asciz "HTTP/1.0 200 OK\r\n\r\n"
