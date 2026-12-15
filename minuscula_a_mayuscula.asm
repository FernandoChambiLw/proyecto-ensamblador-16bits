; Programa 9: Convierte una letra minuscula (a-z) a MAYUSCULA restando 32 (20h)
; Se agrego validacion de rango para rechazar caracteres que no sean a-z
; Autor: Fernando Aduviri Chambi
.MODEL SMALL
.STACK 100h
.DATA
    msg1      DB 'Ingrese una letra minuscula (a-z): $'
    msg2      DB 0Dh, 0Ah, 'En MAYUSCULA es: $'
    msg_error DB 0Dh, 0Ah, 'Error: Ingrese solo una letra minuscula (a-z).$'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, msg1
    INT 21h
    MOV AH, 01h
    INT 21h
    CMP AL, 'a'          ; menor que 'a' -> error
    JB error_input
    CMP AL, 'z'          ; mayor que 'z' -> error
    JA error_input
    SUB AL, 32           ; minuscula -> MAYUSCULA
    MOV BL, AL
    MOV AH, 09h
    LEA DX, msg2
    INT 21h
    MOV DL, BL
    MOV AH, 02h
    INT 21h
    JMP salir
error_input:
    MOV AH, 09h
    LEA DX, msg_error
    INT 21h
salir:
    MOV AH, 4Ch
    INT 21h
END INICIO
