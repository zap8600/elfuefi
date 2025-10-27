#include "efi.h"

__attribute__((naked))
void bootstrap(void) {
    asm volatile(
        "    .align 4\n"
        "    .globl _start\n"
        "_start:\n"
        "    lea image_base(%rip), %rdi\n"
        "    lea_DYNAMIC(%rip)"
    );
}