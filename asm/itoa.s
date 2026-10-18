#rdi: input int value
#rsi: input buffer for storing converted string

.intel_syntax noprefix
.global itoa

itoa:
push r14
xor r8, r8
mov rax, rdi
mov rcx, 10

cmp rax, 0
jnl loop1
neg rax
mov r14, 1

loop1:
xor rdx, rdx
inc r8
div rcx
#quotient in rax
#remainder in rdx
push rdx
test rax, rax
jnz loop1
#push rdx

mov r9, r8

cmp r14, 1
jne loop2
mov byte ptr [rsi], '-'
inc r8
inc rsi

loop2:
pop rdi
call itoa_digit
mov [rsi], al
inc rsi
dec r9
cmp r9, 0
jne loop2

mov rax, r8
pop r14
ret

itoa_digit:
mov rax, 0x30
add rax, rdi
ret
