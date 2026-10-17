#rdi: input ptr to digit as char
#rax: output digit as int

.intel_syntax noprefix
.global atoi_digit

atoi_digit:
mov rax, 0
mov al, [rdi]
and al, 0x0f
ret
