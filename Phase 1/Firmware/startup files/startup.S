.section .text
.global _start

_start:
    /* Initialize stack pointer */
    la sp, _stack_top

    /* Clear BSS section */
    la t0, __bss_start
    la t1, __bss_end

clear_bss:
    bge t0, t1, bss_done
    sd zero, 0(t0)
    addi t0, t0, 8
    j clear_bss

bss_done:
    /* Call main */
    call main

hang:
    j hang
