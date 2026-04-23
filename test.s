.section .data
msg:
    .asciz "Hello, World\n"

.section .text
.globl _start

_start:
    # write(1, msg, 14)
    mov $1, %rax        # syscall number for write
    mov $1, %rdi        # file descriptor (stdout)
    lea msg(%rip), %rsi # address of message
    mov $14, %rdx       # message length
    syscall

    # exit(0)
    mov $60, %rax       # syscall number for exit
    xor %rdi, %rdi      # status 0
    syscall
