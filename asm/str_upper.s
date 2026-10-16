#rdi: input ptr to string
#rdi: output ptr to string in uppercase

.intel_syntax noprefix
.global str_upper

str_upper:
loop:
and byte ptr [rdi], 0b11011111
inc rdi
cmp byte ptr [rdi], 0
jne loop

ret
