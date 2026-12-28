/*
_start is the entry point to the kernel and the bootloader will jump to this position once the kernel has been loaded.*/

.section .text
.global _start
.type _start, @function
_start:

