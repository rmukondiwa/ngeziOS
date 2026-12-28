/*
Kernel stack (16 KiB)

GRUB doesn't guarantee a valid stack, so we reserve our own.
It lives in .bss so the zeros aren't stored in the kernel file.
x86 stacks grow down, so esp starts at the stack_top.
The System V ABI expects 16-byte stack alignment.
*/

.section .bss
.align 16
stack_bottom:
.skip 16384 # 16 kiloBytes
stack_top:



/*
_start is the entry point to the kernel and the bootloader will jump to this position once the kernel has been loaded.*/

.section .text
.global _start
.type _start, @function
_start:

/* Once bootloader loads us into 32bit protected mode, paging and interrups are disabled and the kernel has full control of CPU. So we set up a stack and set the esp register to point to the top of the stack (it grows downwards). We do this in assemply because languages like C cannot work without a stack*/
	mov $stack_top, %esp
