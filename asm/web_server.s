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

#read
mov rdi, [rsp]
lea rsi, [rsp+16]
mov rdx, 200
mov rax, 0
syscall

#write
mov rdi, [rsp]
lea rsi, [rip+response]
mov rdx, 19
mov rax, 1
syscall

#close accepted connection socket
pop rdi
mov rax, 3
syscall

#close listening socket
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
