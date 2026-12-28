/* declare constants for the multiboot header. */
.set ALIGN, 1<<0	// align loaded modules on page boundaries
.set MEMINFO, 1<<1	// provide memory map
.set FLAGS,	ALIGN | MEMINFO // this is the Multiboot 'flag' field
.set MAGIC,	0x1BADB002	// 'magic number' lets bootloader find the header
.set CHECKSUM, -(MAGIC + FLAGS)	// checksum of above, to prove we are multiboot

/*
Declare a multiboot header that marks the program as a kernel. */
.section .multiboot
.align 4
.long MAGIC
.long FLAGS
.long CHECKSUM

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


/*
Enter the C kernel. esp is 16-byte aligned here, as the ABI requires at a call. kernel_main isn't expected to return; if it does, we fall through to the halt loop below.
*/
	call kernel_main

/*
we put the computer into an infinite loop:
	1. Disable interrupts with cli (clear interuppt enable in eflags).
	2. Wait for the next interrupt to arrive with hlt(halt instruction). Since they are disabled, this will lock up the computer
	3) jump to the hlt instruction if it ever wakes up due to a non-maskable interrupt occuring or due to system mamnagement mode

*/

	cli
1:	hlt
	jmp 1b

/*
Set the size of the _start symbol: current address (.) minus its start. ONly used by debuggers and other tools; it emits no code*/
.size _start, . - _start
