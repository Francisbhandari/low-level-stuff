#rdi: input
#rax: output rdi shifted left by 4

.intel_syntax noprefix
.global shift_left_by_4

shift_left_by_4:
shl rdi, 4
mov rax, rdi
ret
