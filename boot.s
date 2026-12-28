/*
_start is the entry point to the kernel and the bootloader will jump to this position once the kernel has been loaded.*/

.section .text
.global _start
.type _start, @function
_start:

/* Once bootloader loads us into 32bit protected mode, paging and interrups are disabled and the kernel has full control of CPU. So we set up a stack and set the esp register to point to the top of the stack (it grows downwards). We do this in assemply because languages like C cannot work without a stack*/
	mov $stack_top, %esp
