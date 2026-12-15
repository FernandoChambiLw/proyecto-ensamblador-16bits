; Programa 3: Resta de dos digitos (minuendo >= sustraendo)
; Autor: Fernando Aduviri Chambi
.MODEL SMALL
.STACK 100h
.DATA
    msg1     DB 'Ingrese minuendo (ej. 8): $'
    msg2     DB 0Dh, 0Ah, 'Ingrese sustraendo (ej. 3): $'
    msgRes   DB 0Dh, 0Ah, 'Resultado de la resta: $'
    minuendo DB ?
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, msg1
    INT 21h
    MOV AH, 01h          ; lee el minuendo
    INT 21h
    SUB AL, '0'
    MOV minuendo, AL
    MOV AH, 09h
    LEA DX, msg2
    INT 21h
    MOV AH, 01h          ; lee el sustraendo
    INT 21h
    SUB AL, '0'
    MOV BL, AL           ; BL = sustraendo
    MOV AL, minuendo     ; AL = minuendo
    SUB AL, BL           ; AL = minuendo - sustraendo
    ADD AL, '0'
    MOV BL, AL
    MOV AH, 09h
    LEA DX, msgRes
    INT 21h
    MOV DL, BL
    MOV AH, 02h
    INT 21h
    MOV AH, 4Ch
    INT 21h
END INICIO
