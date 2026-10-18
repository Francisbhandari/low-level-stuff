#link using: ld summing_argv.o ./atoi.so ./itoa.so -o summing_argv
#input numbers from command line arguments
#output on STDOUT

.intel_syntax noprefix
.global _start

_start:
mov rcx, [rsp]
xor rdx, rdx

cmp rcx, 1
je here

loop:
mov rdi, [rsp+rcx*8]

push rdx
push rcx

call atoi

pop rcx
pop rdx

add rdx, rax
dec rcx
cmp rcx, 1
jne loop

here:
mov rsi, rsp
mov rdi, rdx

push rsi
call itoa
pop rsi

mov rdi, 1
mov rsi, rsp
mov rdx, rax
mov rax, 1
syscall

mov rdi, 0
mov rax, 60
syscall
