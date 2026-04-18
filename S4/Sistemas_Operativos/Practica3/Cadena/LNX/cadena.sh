nasm -f elf64 -o cadena.o cadena.asm
ld -m elf_x86_64 -o cadena.exe cadena.o
./cadena.exe