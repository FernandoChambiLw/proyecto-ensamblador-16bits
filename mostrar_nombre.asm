; Programa 1: Muestra nombre completo y carrera (INT 21h, funcion 09h)
; Autor: Fernando Aduviri Chambi
.MODEL SMALL
.STACK 100h
.DATA
    nombre  DB 'Nombre: Fernando Aduviri Chambi', 0Dh, 0Ah, '$'
    carrera DB 'Carrera: Ingenieria de Sistemas - Proyecto Final ASM$'
.CODE
INICIO:
    MOV AX, @DATA        ; direccion del segmento de datos
    MOV DS, AX           ; se carga en DS
    MOV AH, 09h          ; funcion 09h: imprimir cadena terminada en '$'
    LEA DX, nombre       ; DX apunta a la cadena nombre
    INT 21h
    LEA DX, carrera      ; DX apunta a la cadena carrera
    INT 21h
    MOV AH, 4Ch          ; funcion 4Ch: terminar programa
    INT 21h
END INICIO
