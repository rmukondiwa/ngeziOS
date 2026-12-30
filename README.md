# Ngezi Operating System

A 32-bit x86 operating system written from scratch in C and assembly. Named after Ngezi, my ancestral clan name.

**Status:** in progress. The boot code is written, and the C kernel is next.

## Watch me build it
 
[![OS From Scratch: My First Kernel](https://i.ytimg.com/vi/95qOef52z_0/hqdefault.jpg)](https://www.youtube.com/watch?v=95qOef52z_0)
 
[Creating an Operating System | My First Kernel](https://www.youtube.com/watch?v=95qOef52z_0)


## Roadmap
- [x] Boot code: multiboot header, stack, and entry point
- [x] C Kernel that prints to the screen
- [] Interrupts, timer, and keyboad
- [] Memory management and multitasking
- [] User programs and a shell

## Tools

- `i686-elf` GCC cross-compiler and binutils
- GRUB (Multiboot)
- QEMU

## Building

On macOs with Homebrew:

```
brew install i686-elf-gcc qemu
i686-elf-as boot.s -o boot.o
```

Full build and run steps will be added once the kernel links and boots.

## Acknowledgements

I'm using the [OSDev Wiki](https://wiki.osdev.org/) as a guide. The boot code is based on its [Bare Bones](https://wiki.osdev.org/Bare_Bones) tutorial.
