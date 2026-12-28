




/*
* Entry point for the C kernel, called from _start in boot.s
* Runs in 32-bit protected mode with niterrupts and paging disabled.
* If it returns, _start halts the CPU
*/
void kernel_main(void)
{
	terminal_initialize();
	terminal_writestring("Welcome to Ngezi OS\n");
}
