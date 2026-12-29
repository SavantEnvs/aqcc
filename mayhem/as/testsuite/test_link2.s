.text
.global test004
test004:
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
mov $20, %r10d
mov %r10, %rax
mov %rbp, %rsp
pop %rbp
ret
mov $0, %rax
/* FUNCDEF END */
mov %rbp, %rsp
pop %rbp
ret
.global test007
test007:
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
.data
test003004var:
.long 20
