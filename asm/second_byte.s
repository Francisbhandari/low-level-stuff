#rdi: input
#rax: output second byte of rdi

.intel_syntax noprefix
.global second_byte

second_byte:
shr rdi, 8
mov rax, rdi
and rax, 0xFF
ret
