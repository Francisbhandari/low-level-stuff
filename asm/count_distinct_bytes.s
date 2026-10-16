#rdi: input ptr to array of bytes
#rsi: input number of bytes
#rax: output distinct bytes

.intel_syntax noprefix
.global count

count:
sub rsp, 256

mov rcx, 0
loop1:
mov qword ptr [rsp+rcx], 0
add rcx, 8
cmp rcx, 256
jne loop1

mov rcx, 0
loop2:
mov cl, [rdi]
mov byte ptr [rsp+rcx], 1
dec rsi
inc rdi
cmp rsi, 0
jne loop2

mov rcx, 0
mov rax, 0
loop3:
cmp byte ptr [rsp+rcx], 1
jne here
inc rax
here:
inc rcx
cmp rcx, 256
jne loop3

add rsp, 256
ret
