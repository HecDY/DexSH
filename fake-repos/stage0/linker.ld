ENTRY(_start)
SECTIONS
{
    . = 0x7c00;
    .text : {
        *(.text.boot)
        *(.text*)
    }
    .rodata : { *(.rodata*) }
    .data   : { *(.data*) }
    .bss    : {
        __bss_start = .;
        *(.bss*)
        __bss_end = .;
    }
    . = ALIGN(512);
    __stage2_end = .;
}
