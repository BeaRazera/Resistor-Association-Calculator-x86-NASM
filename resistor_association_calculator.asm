section .data
msg db 10,"ASSOCIACAO DE RESISTORES",10
lmsg equ $ - msg

msg_r1 db 10,"Digite o valor do Resistor 1: ",0
lmsg_r1 equ $ - msg_r1

msg_r2 db 10,"Digite o valor do Resistor 2: ",0
lmsg_r2 equ $ - msg_r2

msg_tipo db 10,"Tipo de associacao (1 - Serie, 2 - Paralelo): ",0
lmsg_tipo equ $ - msg_tipo

msgresult db 10,"Resultado (Req): "
lmsgresult equ $ - msgresult

msg_reuso db 10,"Deseja realizar alguma operacao com o resultado? (S/N): ",0
lmsg_reuso equ $ - msg_reuso

nlinha db 10
lnlinha equ $ - nlinha

msgerro db 10,"Comando ou valor invalido!",10
lmsgerro equ $ - msgerro


section .bss
r1 resd 1
r2 resd 1
req_guardado resd 1
tem_req resb 1

tipo_op resb 2
resp_reuso resb 4
result resb 15

section .text
global _start
_start:

    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, lmsg
    int 0x80

    mov byte [tem_req], 0

ler_dois_resistores:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_r1
    mov edx, lmsg_r1
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, r1
    mov edx, 8
    int 0x80

    mov esi, r1
    xor eax, eax
.l_r1:
    mov cl, byte [esi]
    cmp cl, '0'
    jl .f_r1
    cmp cl, '9'
    jg .f_r1
    sub cl, '0'
    movzx ecx, cl
    imul eax, eax, 10
    add eax, ecx
    inc esi
    jmp .l_r1
.f_r1:
    mov [r1], eax

    mov eax, 4
    mov ebx, 1
    mov ecx, msg_r2
    mov edx, lmsg_r2
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, r2
    mov edx, 8
    int 0x80

    mov esi, r2
    xor eax, eax
.l_r2:
    mov cl, byte [esi]
    cmp cl, '0'
    jl .f_r2
    cmp cl, '9'
    jg .f_r2
    sub cl, '0'
    movzx ecx, cl
    imul eax, eax, 10
    add eax, ecx
    inc esi
    jmp .l_r2
.f_r2:
    mov [r2], eax

escolher_associacao:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_tipo
    mov edx, lmsg_tipo
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, tipo_op
    mov edx, 2
    int 0x80

    movzx eax, byte [tipo_op]
    sub al, '0'

    cmp al, 1
    je calc_serie
    cmp al, 2
    je calc_paralelo
    jmp erro

calc_serie:
    mov eax, [r1]
    mov ebx, [r2]
    add eax, ebx
    jmp organizar

calc_paralelo:
    mov eax, [r1]
    mov ebx, [r2]
    add ebx, eax
    cmp ebx, 0
    je erro

    mov eax, [r1]
    mov ecx, [r2]
    imul eax, ecx
    xor edx, edx
    div ebx
    jmp organizar

organizar:
    mov [req_guardado], eax
    mov byte [tem_req], 1

    mov edi, result + 14
    mov byte [edi], 0
    dec edi

    mov ecx, eax
    cmp ecx, 0
    jne .convert_loop

    mov byte [edi], '0'
    dec edi
    jmp .print_result

.convert_loop:
    mov eax, ecx
    xor edx, edx
    mov ebx, 10
    div ebx
    mov ecx, eax

    add dl, '0'
    mov [edi], dl
    dec edi

    test ecx, ecx
    jnz .convert_loop

.print_result:
    inc edi

    mov edx, result + 14
    sub edx, edi

    push edx
    push edi

    mov eax, 4
    mov ebx, 1
    mov ecx, msgresult
    mov edx, lmsgresult
    int 0x80

    pop edi
    pop edx

    mov eax, 4
    mov ebx, 1
    mov ecx, edi
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, nlinha
    mov edx, lnlinha
    int 0x80

perguntar_reuso:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_reuso
    mov edx, lmsg_reuso
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, resp_reuso
    mov edx, 4
    int 0x80

    mov al, byte [resp_reuso]
    cmp al, 'S'
    je usar_resultado_e_novo_valor
    cmp al, 's'
    je usar_resultado_e_novo_valor
    cmp al, 'N'
    je fim
    cmp al, 'n'
    je fim
    jmp perguntar_reuso

usar_resultado_e_novo_valor:
    mov eax, [req_guardado]
    mov [r1], eax

    mov eax, 4
    mov ebx, 1
    mov ecx, msg_r2
    mov edx, lmsg_r2
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, r2
    mov edx, 8
    int 0x80

    mov esi, r2
    xor eax, eax
.l_r2_novo:
    mov cl, byte [esi]
    cmp cl, '0'
    jl .f_r2_novo
    cmp cl, '9'
    jg .f_r2_novo
    sub cl, '0'
    movzx ecx, cl
    imul eax, eax, 10
    add eax, ecx
    inc esi
    jmp .l_r2_novo
.f_r2_novo:
    mov [r2], eax

    jmp escolher_associacao

erro:
    mov eax, 4
    mov ebx, 1
    mov ecx, msgerro
    mov edx, lmsgerro
    int 0x80
    cmp byte [tem_req], 1
    je escolher_associacao
    jmp ler_dois_resistores

fim:
    mov eax, 1
    int 0x80
