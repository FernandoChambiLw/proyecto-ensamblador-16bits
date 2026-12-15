; Programa 5: Divide dos digitos con DIV, muestra cociente (AL) y residuo (AH)
; Autor: Fernando Aduviri Chambi
.MODEL SMALL
.STACK 100h
.DATA
    msg1      DB 'Ingrese dividendo (0-9): $'
    msg2      DB 0Dh, 0Ah, 'Ingrese divisor (1-9): $'
    msgCoc    DB 0Dh, 0Ah, 'Cociente: $'
    msgRes    DB 0Dh, 0Ah, 'Residuo: $'
    dividendo DB ?
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, msg1
    INT 21h
    MOV AH, 01h
    INT 21h
    SUB AL, '0'
    MOV dividendo, AL
    MOV AH, 09h
    LEA DX, msg2
    INT 21h
    MOV AH, 01h
    INT 21h
    SUB AL, '0'
    MOV BL, AL           ; BL = divisor
    MOV AL, dividendo    ; AL = dividendo
    MOV AH, 0            ; AX = dividendo (16 bits)
    DIV BL               ; AL = cociente, AH = residuo
    MOV BX, AX           ; BL = cociente, BH = residuo
    MOV AH, 09h
    LEA DX, msgCoc
    INT 21h
    MOV DL, BL
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    MOV AH, 09h
    LEA DX, msgRes
    INT 21h
    MOV DL, BH
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    MOV AH, 4Ch
    INT 21h
END INICIO
