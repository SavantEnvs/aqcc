.text
.global fib
fib:
push %rbp
mov %rsp, %rbp
sub $16, %rsp
/* FUNCDEF START */
push %r12
mov %edi, -4(%rbp)
lea -4(%rbp), %r10
mov (%r10), %r11d
mov $1, %r10d
cmp %r10d, %r11d
setle %al
movzb %al, %r11d
mov %r11, %rax
cmp $0, %eax
jne .L2
jmp .L0
.L2:
lea -4(%rbp), %r10
mov (%r10), %r11d
push %r11
jmp .L1
.L0:
push %r10
push %r11
lea -4(%rbp), %r10
mov (%r10), %r11d
mov $1, %r10d
sub %r10d, %r11d
push %r11
pop %rdi
mov $0, %eax
call fib
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
push %r10
push %r11
lea -4(%rbp), %r11
mov (%r11), %r12d
mov $2, %r11d
sub %r11d, %r12d
push %r12
pop %rdi
mov $0, %eax
call fib
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r11
add %r10d, %r11d
push %r11
.L1:
pop %r10
mov %r10, %rax
pop %r12
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
pop %r12
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global test003
test003:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
lea test003004var(%rip), %r10
mov (%r10), %r11d
mov %r11, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
test005:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
mov $10, %r10d
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global test006
test006:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
push %r10
push %r11
mov $0, %eax
call test005
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global main
main:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
push %r10
push %r11
mov $5, %r10d
push %r10
pop %rdi
mov $0, %eax
call fib
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $5, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L25
jmp .L23
.L25:
push %r10
push %r11
mov $0, %eax
call test001
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $10, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L26
jmp .L23
.L26:
mov $1, %r10d
jmp .L24
.L23:
mov $0, %r10d
.L24:
cmp $0, %r10d
jne .L21
jmp .L19
.L21:
push %r10
push %r11
mov $0, %eax
call test002
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $20, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L22
jmp .L19
.L22:
mov $1, %r10d
jmp .L20
.L19:
mov $0, %r10d
.L20:
cmp $0, %r10d
jne .L17
jmp .L15
.L17:
push %r10
push %r11
mov $0, %eax
call test003
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $10, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L18
jmp .L15
.L18:
mov $1, %r10d
jmp .L16
.L15:
mov $0, %r10d
.L16:
cmp $0, %r10d
jne .L13
jmp .L11
.L13:
push %r10
push %r11
mov $0, %eax
call test004
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $20, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L14
jmp .L11
.L14:
mov $1, %r10d
jmp .L12
.L11:
mov $0, %r10d
.L12:
cmp $0, %r10d
jne .L9
jmp .L7
.L9:
push %r10
push %r11
mov $0, %eax
call test006
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $10, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L10
jmp .L7
.L10:
mov $1, %r10d
jmp .L8
.L7:
mov $0, %r10d
.L8:
cmp $0, %r10d
jne .L5
jmp .L3
.L5:
push %r10
push %r11
mov $0, %eax
call test007
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $20, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
cmp $0, %r10d
jne .L6
jmp .L3
.L6:
mov $1, %r10d
jmp .L4
.L3:
mov $0, %r10d
.L4:
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.data
test003004var:
.long 10
