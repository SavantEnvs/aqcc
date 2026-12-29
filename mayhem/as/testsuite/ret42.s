.text
.global main
main:
push %rbp
mov %rsp, %rbp
/* FUNCDEF START */
mov $42, %r10d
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
