#as printf.s -o printf.o
#ld printf.o ./atoi.so ./itoa.so -o printf
#./printf strings str_args

.intel_syntax noprefix
.global _start

_start:
mov rdx, -1
mov r11, 2
mov rsi, [rsp+16]

count:
inc rdx
cmp byte ptr [rsi+rdx], 92
je escape_sequence_1
cmp byte ptr [rsi+rdx], '%'
je escape_sequence_2
cmp byte ptr [rsi+rdx], 0
jne count

call write

exit:
mov rdi, 0
mov rax, 60
syscall

escape_sequence_1:
dec rdx
cmp byte ptr [rsi+rdx+2], 'n'
je newline
cmp byte ptr [rsi+rdx+2], 92  # char: \
je slash
cmp byte ptr [rsi+rdx+2], 'x'
je hex_byte
inc rdx
jmp count

escape_sequence_2:
dec rdx
cmp byte ptr [rsi+rdx+2], '%'
je percent
cmp byte ptr [rsi+rdx+2], 'd'
je print_int
cmp byte ptr [rsi+rdx+2], 's'
je print_string
inc rdx
jmp count

print_string:
inc rdx
push r11
call write
pop r11
push rsi
push rdx
mov rsi, [rsp+16+8+r11*8]

mov rax, -1
loop:
inc rax
cmp byte ptr [rsi+rax], 0
jne loop

mov rdx, rax
push r11
call write
pop r11
pop rdx
pop rsi
add rsi, rdx
add rsi, 2
mov rdx, -1
inc r11
jmp count


print_int:
inc rdx
push r11
call write
pop r11
push rsi
push rdx
mov rdi, [rsp+16+8+r11*8]
push r11
call atoi
pop r11
mov rdi, rax
mov rsi, [rsp+16+8+r11*8]
push r11
call itoa
pop r11
mov rsi, [rsp+16+8+r11*8]
mov rdx, rax
push r11
call write
pop r11
pop rdx
pop rsi
add rsi, rdx
add rsi, 2
mov rdx, -1
inc r11
jmp count

percent:
xor r8, r8
push r8
mov r8b, '%'
jmp remaining

slash:
xor r8, r8
push r8
mov r8b, 92
jmp remaining

newline:
xor r8, r8
push r8
mov r8b, 10    # char: \n
jmp remaining

hex_byte:
mov r8, 2
push r8
push r9
xor r9, r9
mov r9b, [rsi+rdx+3]
mov r8, r9
and r9b, 0xf0
cmp r9b, 0x30
je skip1
add r8b, 9
skip1:
shl r8, 4
mov r9b, [rsi+rdx+4]
push r9
and r9b, 0x0f
add r8b, r9b
pop r9
and r9b, 0xf0
cmp r9b, 0x30
je skip2
add r8b, 9
skip2:
pop r9
jmp remaining

remaining:
inc rdx
push r11
call write
pop r11
add rsi, rdx
pop rdx
add rsi, rdx
inc rsi
mov  [rsi], r8b
xor rdx, rdx
jmp count

write:
mov rdi, 1
mov rax, 1
syscall
ret
