bits 32

; Declaración de funciones externas de la API de Windows
extern _GetStdHandle@4
extern _WriteConsoleA@20
extern _ReadConsoleA@20
extern _ExitProcess@4

section .data
    prompt      db "Ingrese cadena: ", 0
    prompt_len  equ $ - prompt
    msg_concat  db 10, "1. Concatenada: ", 0
    msg_concat_l equ $ - msg_concat
    msg_inv     db 10, "2. Inversa:     ", 0
    msg_inv_l   equ $ - msg_inv
    msg_vocales db 10, "3. Total vocales: ", 0
    msg_voc_l   equ $ - msg_vocales
    newline     db 10, 0

    hStdIn      dd 0
    hStdOut     dd 0
    bytesWritten dd 0
    bytesRead    dd 0

section .bss
    buffer_in   resb 100
    buffer_res  resb 505
    buffer_rev  resb 505
    vocal_str   resb 12
    total_len   resd 1

section .text
    global _main

_main:
    ; --- Obtener Handles de consola ---
    push -10                ; STD_INPUT_HANDLE
    call _GetStdHandle@4
    mov [hStdIn], eax

    push -11                ; STD_OUTPUT_HANDLE
    call _GetStdHandle@4
    mov [hStdOut], eax

    mov dword [total_len], 0
    mov edi, 5              ; Contador de 5 cadenas

leer_bucle:
    push edi
    
    ; Mostrar Prompt
    push 0
    push bytesWritten
    push prompt_len
    push prompt
    push dword [hStdOut]
    call _WriteConsoleA@20

    ; Leer teclado
    push 0
    push bytesRead
    push 100
    push buffer_in
    push dword [hStdIn]
    call _ReadConsoleA@20

    ; Windows incluye \r\n (2 bytes) al final. Los quitamos.
    mov eax, [bytesRead]
    cmp eax, 2
    jle sig_iter
    
    sub eax, 2                  ; Quitar CR y LF
    mov ecx, eax
    mov esi, buffer_in
    mov edi, buffer_res
    add edi, [total_len]
    rep movsb                   ; Concatenar
    add [total_len], eax

sig_iter:
    pop edi
    dec edi
    jnz leer_bucle

    ; --- 1. MOSTRAR CONCATENADA ---
    push 0
    push bytesWritten
    push msg_concat_l
    push msg_concat
    push dword [hStdOut]
    call _WriteConsoleA@20

    push 0
    push bytesWritten
    push dword [total_len]
    push buffer_res
    push dword [hStdOut]
    call _WriteConsoleA@20

    ; --- 2. INVERTIR ---
    mov ecx, [total_len]
    test ecx, ecx
    jz contar_vocales

    mov esi, buffer_res
    add esi, ecx
    dec esi
    mov edi, buffer_rev
inv_loop:
    mov al, [esi]
    mov [edi], al
    dec esi
    inc edi
    loop inv_loop

    push 0
    push bytesWritten
    push msg_inv_l
    push msg_inv
    push dword [hStdOut]
    call _WriteConsoleA@20

    push 0
    push bytesWritten
    push dword [total_len]
    push buffer_rev
    push dword [hStdOut]
    call _WriteConsoleA@20

    ; --- 3. CONTAR VOCALES ---
contar_vocales:
    xor ebx, ebx
    mov ecx, [total_len]
    mov esi, buffer_res
    test ecx, ecx
    jz mostrar_v
v_loop:
    lodsb
    or al, 0x20
    cmp al, 'a'
    je is_v
    cmp al, 'e'
    je is_v
    cmp al, 'i'
    je is_v
    cmp al, 'o'
    je is_v
    cmp al, 'u'
    je is_v
    jmp next_v
is_v: inc ebx
next_v: loop v_loop

mostrar_v:
    push ebx
    push 0
    push bytesWritten
    push msg_voc_l
    push msg_vocales
    push dword [hStdOut]
    call _WriteConsoleA@20
    pop eax

    ; --- Convertir número a ASCII ---
    mov edi, vocal_str
    mov dword [edi], 0x20202020 ; Limpiar con espacios
    add edi, 10
    mov byte [edi], 0
    mov ecx, 10
conv:
    xor edx, edx
    div ecx
    add dl, '0'
    mov [edi], dl
    dec edi
    test eax, eax
    jnz conv

    push 0
    push bytesWritten
    push 12
    push vocal_str
    push dword [hStdOut]
    call _WriteConsoleA@20

    ; --- Salir ---
    push 0
    call _ExitProcess@4