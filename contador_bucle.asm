; Programa 10: Imprime los digitos del 1 al 9 usando CX y la instruccion LOOP
; Autor: Fernando Aduviri Chambi
.MODEL SMALL
.STACK 100h
.DATA
    titulo DB 'Conteo automatico con LOOP: $'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, titulo
    INT 21h
    MOV CX, 9            ; el bucle se repite 9 veces
    MOV BL, '1'          ; primer caracter a imprimir
ciclo:
    MOV DL, BL
    MOV AH, 02h
    INT 21h              ; imprime el digito
    MOV DL, ' '
    INT 21h              ; imprime un espacio (AH sigue en 02h)
    INC BL               ; siguiente digito
    LOOP ciclo           ; CX = CX - 1, si CX <> 0 vuelve a ciclo
    MOV AH, 4Ch
    INT 21h
END INICIO
