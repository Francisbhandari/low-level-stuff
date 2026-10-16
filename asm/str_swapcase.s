#rdi: input ptr to string
#rdi: output ptr to string with string case swapped

.intel_syntax noprefix
.global str_swapcase

str_swapcase:
loop:
xor byte ptr [rdi], 0b00100000
inc rdi
cmp byte ptr [rdi], 0
jne loop

ret
