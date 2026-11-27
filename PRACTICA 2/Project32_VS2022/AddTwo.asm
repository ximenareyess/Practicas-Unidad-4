; ============================================================
; Materia:  Lenguaje de Interfaz
; Nombre:   Ximena Berenice Reyes Leyva
; Horario:  9:00 - 10:00
; Docente:  Jose Luis Medina Jimenez
; ------------------------------------------------------------
; Practica 3.
; Objetivo: PROGRAMACION HIBRIDA            
; ============================================================

INCLUDE Irvine32.inc
option casemap:none   ; este hace que distinga mayusculas de minusculas , con esto sumar y restar seran distintos.

.data

.code
Sumar PROC primero:SDWORD, segundo:SDWORD ; numero de enteros de 32 bits con signo 
    mov eax, primero
    add eax, segundo
    ret
Sumar ENDP

END

                   