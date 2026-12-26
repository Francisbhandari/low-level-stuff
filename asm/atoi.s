#rdi: input ptr to digit string
#rax: output signed int
#before calling this function atoi, save rax, r8, rdi, rcx yourself

.intel_syntax noprefix
.global atoi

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
movzx rcx, al
pop rax
cmp cl, 0xff
je end
imul rax, 10
add rax, rcx
inc rdi
jmp loop

end:
cmp r8, 1
jne here
neg rax
here:
ret

atoi_digit:
push rbx
movzx rax, byte ptr [rdi]
mov bl, al
and al, 0x0f
and bl, 0xf0
cmp bl, 0x30
jne not_number
cmp al, 9
ja not_number
cmp al, 0
jb not_number
pop rbx
ret
not_number:
mov al, 0xff
pop rbx
ret
