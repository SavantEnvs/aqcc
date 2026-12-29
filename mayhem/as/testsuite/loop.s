.text
.global f
f:
push %rbp
mov %rsp, %rbp
sub $16, %rsp
/* FUNCDEF START */
push %r14
push %r13
push %r12
mov %edi, -4(%rbp)
lea -8(%rbp), %r10
mov $0, %r11d
mov %r11d, (%r10)
lea -12(%rbp), %r10
mov $0, %r11d
mov %r11d, (%r10)
.L2:
lea -12(%rbp), %r10
mov (%r10), %r11d
mov $3, %r10d
cmp %r10d, %r11d
setl %al
movzb %al, %r11d
cmp $0, %r11d
jne .L3
jmp .L0
.L3:
/* BLOCK START */
lea -8(%rbp), %r10
mov -8(%rbp), %r12d
mov -4(%rbp), %r13d
mov -12(%rbp), %r14d
imul %r13d, %r14d
add %r12d, %r14d
mov %r14d, (%r10)
/* BLOCK END */
.L1:
lea -12(%rbp), %r10
mov (%r10), %r11d
incl (%r10)
jmp .L2
.L0:
lea -8(%rbp), %r10
mov (%r10), %r11d
mov %r11, %rax
pop %r12
pop %r13
pop %r14
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
pop %r12
pop %r13
pop %r14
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
mov $2, %r10d
push %r10
pop %rdi
mov $0, %eax
call f
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov $6, %r11d
cmp %r11d, %r10d
sete %al
movzb %al, %r10d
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
