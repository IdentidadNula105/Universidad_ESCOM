nasm -f elf32 EJ4LNX.asm -o EJ4LNX.o
ld -m elf_i386 EJ4LNX.o -o EJ4LNX.exe
./EJ4LNX.exe