; ============================================================
; Materia:  Lenguaje de Interfaz
; Nombre:   Ximena Berenice Reyes Leyva
; Horario:  9:00 - 10:00
; Docente:  Jose Luis Medina Jimenez
; ------------------------------------------------------------
; Practica 1. Posicion y color
; Objetivo: CAMBIAR EL COLOR DE LA CONSOLA Y DEL TEXTO INICIAL 
; ============================================================
INCLUDE Irvine32.inc

.data
AVISO         BYTE "Presione una tecla para continuar", 0
MENSAJEINICIO BYTE "ABCD", 0
REMPLAZO      BYTE "XY", 0
MENSAJEFINAL  BYTE "Fin del programa", 0

.code
main PROC
    ; COLOR A LA CONSOLA Y TEXTO INICIAL
    mov  eax, green + (black * 16)
    call SetTextColor
    call Clrscr

    mov  edx, OFFSET AVISO
    call WriteString
    call ReadChar

    ; Escribir "ABCD" en fila 20, columna 60
    mov  dh, 20             ; fila
    mov  dl, 60             ; columna
    call Gotoxy

    mov  edx, OFFSET MENSAJEINICIO
    call WriteString
    call ReadChar

    ; Reposicionar en columna 61 y sobrescribir "BC" con "XY" -> "AXYD"
    mov  dh, 20
    mov  dl, 61
    call Gotoxy

    mov  edx, OFFSET REMPLAZO
    call WriteString
    call ReadChar

    ;  Cambiar el color SOLO de las letras del medio 
    mov  eax, red + (blue * 16)     ; letra roja sobre fondo azul
    call SetTextColor

    mov  dh, 20                     ; misma fila
    mov  dl, 61                     ; misma columna donde esta la "X"
    call Gotoxy

    mov  edx, OFFSET REMPLAZO
    call WriteString                ; reescribe "XY" con el color nuevo
    call ReadChar

    ; Regresar al color original para el mensaje final
    mov  eax, green + (black * 16)
    call SetTextColor

    mov  dh, 22                     ; fila 22 para no encimarse con "AXYD"
    mov  dl, 0
    call Gotoxy
    mov  edx, OFFSET MENSAJEFINAL
    call WriteString
    call ReadChar

    exit
main ENDP

END main
