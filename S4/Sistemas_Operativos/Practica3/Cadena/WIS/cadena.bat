nasm -f win32 -o cadena.obj cadena.asm
i686-w64-mingw32-gcc cadena.obj -o cadena.exe
cadena.exe