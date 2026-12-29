.text
.global ret0
ret0:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
mov $0, %r10d
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global ret1
ret1:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
mov $1, %r10d
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global add1
add1:
push %rbp
mov %rsp, %rbp
sub $16, %rsp
/* FUNCDEF START */
mov %edi, -4(%rbp)
lea -4(%rbp), %r10
mov (%r10), %r11d
mov $1, %r10d
add %r11d, %r10d
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global add_all
add_all:
push %rbp
mov %rsp, %rbp
sub $32, %rsp
/* FUNCDEF START */
push %r13
push %r12
mov %edi, -24(%rbp)
mov %esi, -20(%rbp)
mov %edx, -16(%rbp)
mov %ecx, -12(%rbp)
mov %r8d, -8(%rbp)
mov %r9d, -4(%rbp)
lea 24(%rbp), %r10
mov (%r10), %r11d
lea -24(%rbp), %r10
mov (%r10), %r12d
lea -20(%rbp), %r10
mov (%r10), %r13d
add %r12d, %r13d
lea -16(%rbp), %r10
mov (%r10), %r12d
add %r13d, %r12d
lea -12(%rbp), %r10
mov (%r10), %r13d
add %r12d, %r13d
lea -8(%rbp), %r10
mov (%r10), %r12d
add %r13d, %r12d
lea -4(%rbp), %r10
mov (%r10), %r13d
add %r12d, %r13d
lea 16(%rbp), %r10
mov (%r10), %r12d
add %r13d, %r12d
sub %r12d, %r11d
mov %r11, %rax
pop %r12
pop %r13
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
pop %r12
pop %r13
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global add_two
add_two:
push %rbp
mov %rsp, %rbp
sub $16, %rsp
/* FUNCDEF START */
push %r12
mov %edi, -8(%rbp)
mov %esi, -4(%rbp)
lea -8(%rbp), %r10
mov (%r10), %r11d
lea -4(%rbp), %r10
mov (%r10), %r12d
add %r11d, %r12d
mov %r12, %rax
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
.global alloc4
alloc4:
push %rbp
mov %rsp, %rbp
sub $16, %rsp
/* FUNCDEF START */
push %r12
mov %rdi, -8(%rbp)
/* BLOCK START */
lea -8(%rbp), %r10
mov -8(%rbp), %r11
push %r10
push %r11
mov $4, %r10d
mov $4, %r12d
imul %r10d, %r12d
push %r12
pop %rdi
mov $0, %eax
call malloc
add $0, %rsp
pop %r11
pop %r10
mov %rax, %r10
mov %r10, (%r11)
/* BLOCK END */
/* BLOCK START */
mov $0, %r10d
mov -8(%rbp), %r12
mov (%r12), %r11
movslq %r10d, %r10
cltq
imul $4, %r10
add %r10, %r11
mov $10, %r10d
mov %r10d, (%r11)
/* BLOCK END */
/* BLOCK START */
mov $1, %r10d
mov -8(%rbp), %r12
mov (%r12), %r11
movslq %r10d, %r10
cltq
imul $4, %r10
add %r10, %r11
mov $11, %r10d
mov %r10d, (%r11)
/* BLOCK END */
/* BLOCK START */
mov $2, %r10d
mov -8(%rbp), %r12
mov (%r12), %r11
movslq %r10d, %r10
cltq
imul $4, %r10
add %r10, %r11
mov $12, %r10d
mov %r10d, (%r11)
/* BLOCK END */
/* BLOCK START */
mov $3, %r10d
mov -8(%rbp), %r12
mov (%r12), %r11
movslq %r10d, %r10
cltq
imul $4, %r10
add %r10, %r11
mov $13, %r10d
mov %r10d, (%r11)
/* BLOCK END */
lea -8(%rbp), %r10
mov (%r10), %r11
mov (%r11), %r10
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
.global test343inc
test343inc:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
/* BLOCK START */
lea test343inc_var(%rip), %r10
incl (%r10)
/* BLOCK END */
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global test344inc
test344inc:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
/* BLOCK START */
lea test344inc_var(%rip), %r10
incl (%r10)
/* BLOCK END */
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.data
.global test343inc_var
test343inc_var:
.long 343
.global test344inc_var
test344inc_var:
.long 344
