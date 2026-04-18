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

section .bss
    buffer_in   resb 100
    buffer_res  resb 505
    buffer_rev  resb 505
    vocal_str   resb 12
    total_len   resd 1

section .text
    global _start

_start:
    mov dword [total_len], 0
    mov edi, 5

leer_bucle:
    push edi
    ; Prompt
    mov eax, 4
    mov ebx, 1
    mov ecx, prompt
    mov edx, prompt_len
    int 0x80

    ; Leer
    mov eax, 3
    mov ebx, 0
    mov ecx, buffer_in
    mov edx, 100
    int 0x80

    cmp eax, 1
    jle sig_iter
    
    dec eax                     ; Eliminar \n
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
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_concat
    mov edx, msg_concat_l
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, buffer_res
    mov edx, [total_len]
    int 0x80

    ; --- 2. INVERTIR ---
    mov ecx, [total_len]
    test ecx, ecx
    jz mostrar_vocales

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

    mov eax, 4
    mov ebx, 1
    mov ecx, msg_inv
    mov edx, msg_inv_l
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, buffer_rev
    mov edx, [total_len]
    int 0x80

    ; --- 3. CONTAR VOCALES ---
mostrar_vocales:
    xor ebx, ebx                ; EBX = 0 (Contador real)
    mov ecx, [total_len]
    mov esi, buffer_res
    test ecx, ecx
    jz pr_v
v_loop:
    lodsb
    or al, 0x20                 ; Minúsculas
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
is_v:
    inc ebx
next_v:
    loop v_loop

pr_v:
    push ebx
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_vocales
    mov edx, msg_voc_l
    int 0x80
    pop eax                     ; EAX = número de vocales

    ; --- CONVERSIÓN A ASCII SEGURA ---
    mov edi, vocal_str
    mov ecx, 12
    xor edx, edx
limpiar_str:                    ; Limpiar buffer de salida con espacios
    mov byte [edi + edx], 32
    inc edx
    loop limpiar_str

    mov edi, vocal_str
    add edi, 10                 ; Apuntar al final
    mov ecx, 10                 ; Divisor
conv:
    xor edx, edx
    div ecx
    add dl, '0'
    mov [edi], dl
    dec edi
    test eax, eax
    jnz conv

    ; Imprimir solo el número convertido
    mov eax, 4
    mov ebx, 1
    mov ecx, vocal_str
    mov edx, 12
    int 0x80

    ; Salto de línea final
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80

    mov eax, 1
    xor ebx, ebx
    int 0x80