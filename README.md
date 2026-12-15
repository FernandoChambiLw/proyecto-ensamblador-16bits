# Proyecto Final: Programación en Lenguaje Ensamblador (x86 16-bits)

Repositorio con prácticas y ejercicios desarrollados en **Lenguaje Ensamblador (MASM/TASM)** utilizando **Visual Studio Code** y el emulador **DOSBox**.

**Autor:** Fernando Aduviri Chambi
**Carrera:** Ingeniería de Sistemas

## Requisitos del Entorno
- **Editor:** Visual Studio Code + Extensión `MASM/TASM` (clcxsrolau)
- **Emulador:** DOSBox 0.74-3 / jsdos
- **Ensamblador y Enlazador:** MASM / TASM + TLINK

## Estructura del Repositorio
1. `mostrar_nombre.asm` - Impresión de cadenas mediante `INT 21h` (función `09h`).
2. `suma_digitos.asm` - Lectura de teclado (`01h`), conversión ASCII y suma (`ADD`).
3. `resta_digitos.asm` - Operación de sustracción (`SUB`) entre dos dígitos.
4. `multiplicacion_digitos.asm` - Multiplicación (`MUL`) y descomposición en decenas/unidades (`DIV 10`).
5. `division_digitos.asm` - División entera (`DIV`) mostrando cociente (`AL`) y residuo (`AH`).
6. `cuadrado_digito.asm` - Cálculo de potencia cuadrada con validación de rango (`CMP`).
7. `par_impar.asm` - Clasificación de paridad mediante residuo de división.
8. `mayor_dos_numeros.asm` - Comparación lógica entre dos entradas numéricas.
9. `minuscula_a_mayuscula.asm` - Conversión de caracteres mediante aritmética ASCII.
10. `contador_bucle.asm` - Iteración controlada con registro `CX` e instrucción `LOOP`.

## Cómo Compilar y Ejecutar
1. Abrir cualquier archivo `.asm` en **Visual Studio Code**.
2. Hacer clic derecho en el editor y seleccionar **Run ASM code** (o compilar manualmente en DOSBox con `TASM archivo.asm` y `TLINK archivo.obj`).
