section .data
    mensagem_entrada db "Digite o nome do arquivo de entrada : ", 0
    mensagem_saida db "Digite o nome do arquivo de saida : ", 0
    formato db "%255s", 0

section .bss
    numero_entrada resd 1
    numero_saida resd 1
    cabecalho resb 15
    linha_pixels resb 640
    contador_linhas resd 1
    entrada resb 256
    saida resb 256

section .text
    global main
    extern printf
    extern scanf

main:       
    push ebp
    mov ebp, esp

    push ebx
    push esi

    and esp, -16

    sub esp, 12
    push mensagem_entrada
    call printf

    add esp, 16
    sub esp, 8
    push entrada
    push formato
    call scanf
    add esp, 16

    sub esp, 12
    push mensagem_saida
    call printf

    add esp, 16
    sub esp, 8
    push saida
    push formato
    call scanf
    add esp, 16

    mov eax, 5
    mov ebx, entrada 
    mov ecx, 0
    mov edx, 0
    int 80h
    mov [numero_entrada], eax

    mov eax, 8
    mov ebx, saida
    mov ecx, 0o644
    mov edx, 0
    int 80h
    mov [numero_saida], eax

    mov eax, 3
    mov ebx, [numero_entrada]
    mov ecx, cabecalho
    mov edx, 15
    int 80h

    mov eax, 4
    mov ebx, [numero_saida]
    mov ecx, cabecalho
    mov edx, 15
    int 80h

    mov dword[contador_linhas], 0
    repeticao:
        mov eax, 3
        mov ebx, [numero_entrada]
        mov ecx, linha_pixels
        mov edx, 640
        int 80h

        mov esi, 0
        processar:
            mov al, [linha_pixels + esi]

            cmp al, 180
            ja maior

            mov al, 0
            jmp continuar

            maior:
                mov al, 255
            
            continuar:
                mov [linha_pixels + esi], al
                inc esi
                cmp esi, 640
                jne processar

        mov eax, 4
        mov ebx, [numero_saida]
        mov ecx, linha_pixels
        mov edx, 640
        int 80h

        inc dword[contador_linhas]
        cmp dword[contador_linhas], 480
        jne repeticao

    mov eax, 6
    mov ebx, [numero_entrada]
    int 80h
    
    mov eax, 6
    mov ebx, [numero_saida]
    int 80h

    lea esp, [ebp - 8]

    pop esi
    pop ebx
    pop ebp

    mov eax, 0
    ret