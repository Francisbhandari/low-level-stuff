#requires atoi_digit.so
#rdi: input ptr to 2 digit char
#rax: output 2 digit int

.intel_syntax noprefix
.global atoi
.global atoi_digit

atoi:
push rdi
call atoi_digit
pop rdi
mov rcx, rax
imul rcx, 10

inc rdi
push rdi
call atoi_digit
pop rdi

add rax, rcx

ret

atoi_digit:
mov rax, 0
mov al, [rdi]
and al, 0x0f
ret
