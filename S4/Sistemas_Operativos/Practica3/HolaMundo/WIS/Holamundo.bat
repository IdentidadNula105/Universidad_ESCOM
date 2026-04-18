nasm -f win32 -o HolaMundo.obj HolaMundo.asm
i686-w64-mingw32-gcc HolaMundo.obj -o HolaMundo.exe
HolaMundo.exe