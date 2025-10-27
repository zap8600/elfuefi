OUTPUT_FORMAT(elf64-x86-64)
ENTRY(_start)
SECTIONS {
    . = 0;
    image_base = .;
    .text : ALIGN(4K)
    {
        *(.text)
    }
    .rodata : ALIGN(4K)
    {
        *(.rodata)
    }
    .data : ALIGN(4K)
    {
        *(.data)
        *(.sdata)
        *(COMMON)
        *(.bss)
    }
    .dynamic: ALIGN(4K) {
        *(.dynamic)
    }
}