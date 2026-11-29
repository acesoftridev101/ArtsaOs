ArtsaOS



ArtsaOS is an experimental 32-bit x86 operating system written in C++.



Features

Multiboot 1 boot support

GRUB bootloader

VGA text-mode console

PS/2 keyboard input

Interactive command interpreter

Basic system information

Reboot and CPU halt commands

Architecture

Language: C++

Architecture: x86 32-bit

Bootloader: GRUB

Boot protocol: Multiboot 1

Status


ArtsaOS is currently an experimental hobby operating system under development.



Roadmap

Memory management

Interrupt handling

Graphical desktop

Mouse support

Filesystem

Application support



Warning: This project is experimental. Test it in an emulator such as QEMU before attempting to boot physical hardware.

Also! Me (so as acesoftridev101) will NOT be responsible for any of the damages that is caused with improper use.

This took me about a year to make. Don't mind the file size, but the file size is really small (for raw source code atleast). I did not vibe code it. This needs GRUB and QEMU I think so that it can work.

I never tested this operating system before, so don't expect it to work all the time. This operating system is made in Makefile, Shell, Assembly, Linker Script, and c++.

By the way, this is my first operating system I ever made. I needed a lot of experience in programming to make this.

Keep the Makefile, bendo.bash, boot.s, grub.cfg, and the linker.ld with the Astraos.cpp, the .gitignore, and the readme.md.

 You need WSL (Windows Subsystem Linux) or you will need to be on a Linux operating system. Don't expect this to work on Windows. Unless you somehow boot into multiboot 1 and make the .iso file for my operating system on Windows. This uses the i686-elf-g++ compiler which is only installed on Linux. 

This was made as an example that you can use for kernels, and other things that you will need for your own operating system. I did provide enough to make an actual Operating System though.
