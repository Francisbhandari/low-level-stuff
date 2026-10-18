#as calculator.s -o calculator.o
#ld calculator.o ./atoi.so ./itoa.so -o calculator
#./calculator operand operator operand

.intel_syntax noprefix
.global _start

_start:
cmp qword ptr [rsp], 4
je binary

cmp qword ptr [rsp], 3
je unary

jmp skip

unary:
mov rdi, [rsp+24]
call atoi
mov r8, rax

mov rdx, [rsp+16]
mov dl, [rdx]

cmp dl, '-'
je negation

cmp dl, '~'
je noting

jmp skip

binary:
mov rdi, [rsp+16]
call atoi
mov r8, rax

mov rdi, [rsp+32]
push r8
call atoi
pop r8
mov r9, rax

mov rdx, [rsp+24]
mov dl, [rdx]

cmp dl, '+'
je addition

cmp dl, '-'
je subtraction

cmp dl, '*'
je multiplication

cmp dl, '^'
je xoring

cmp dl, '|'
je oring

cmp dl, '&'
je anding

skip:
mov rdi, 1

exit:
mov rax, 60
syscall

write:
mov rdi, 1
mov rsi, rsp
mov rdx, rax

mov rax, 1
syscall

mov rdi, 0
jmp exit

addition:
add r8, r9
jmp stringify

subtraction:
sub r8, r9
jmp stringify

multiplication:
imul r8, r9
jmp stringify

xoring:
xor r8, r9
jmp stringify

anding:
and r8, r9
jmp stringify

oring:
or r8, r9
jmp stringify

noting:
not r8
jmp stringify

negation:
neg r8
jmp stringify


stringify:
sub rsp, 0x80
mov rsi, rsp
mov rdi, r8
call itoa
jmp write

