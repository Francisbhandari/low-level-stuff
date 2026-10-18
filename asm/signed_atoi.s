#requires atoi_digit.so
#rdi: input ptr to digit string
#rax: output signed int

.intel_syntax noprefix
.global atoi
.global atoi_digit

atoi:
xor rax, rax
xor r8, r8
cmp byte ptr [rdi], '-'
jne loop
mov r8, 1
inc rdi

loop:
push rax
call atoi_digit
mov rcx, rax
pop rax
imul rax, 10
add rax, rcx
inc rdi
cmp byte ptr [rdi], 0
jne loop

cmp r8, 1
jne here
neg rax
here:
ret

atoi_digit:
mov rax, 0
mov al, [rdi]
and al, 0x0f
ret
