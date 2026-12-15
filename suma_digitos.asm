; Programa 2: Lee dos digitos, convierte ASCII a numero y los suma
; Autor: Fernando Aduviri Chambi
.MODEL SMALL
.STACK 100h
.DATA
    msg1   DB 'Ingrese primer digito (0-4): $'
    msg2   DB 0Dh, 0Ah, 'Ingrese segundo digito (0-5): $'
    msgRes DB 0Dh, 0Ah, 'Resultado de la suma: $'
    num1   DB ?
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, msg1         ; pide el primer digito
    INT 21h
    MOV AH, 01h          ; funcion 01h: leer caracter (queda en AL)
    INT 21h
    SUB AL, '0'          ; ASCII -> numero
    MOV num1, AL         ; guarda el primer numero
    MOV AH, 09h
    LEA DX, msg2         ; pide el segundo digito
    INT 21h
    MOV AH, 01h
    INT 21h
    SUB AL, '0'          ; ASCII -> numero
    ADD AL, num1         ; AL = suma
    ADD AL, '0'          ; numero -> ASCII
    MOV BL, AL           ; guarda el resultado en BL
    MOV AH, 09h
    LEA DX, msgRes
    INT 21h
    MOV DL, BL           ; DL = caracter a imprimir
    MOV AH, 02h          ; funcion 02h: imprimir un caracter
    INT 21h
    MOV AH, 4Ch
    INT 21h
END INICIO
