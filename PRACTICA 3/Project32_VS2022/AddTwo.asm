; ============================================================
; Materia:  Lenguaje de Interfaz
; Nombre:   Ximena Berenice Reyes Leyva
; Horario:  9:00 - 10:00
; Docente:  Jose Luis Medina Jimenez
; ------------------------------------------------------------
; Practica 2.
; Objetivo: detencion de usb 
            
; ============================================================

INCLUDE Irvine32.inc

GetlogicalDrives PROTO STDCALL

.data
titulo BYTE "unidades disponibles", 0
aviso  BYTE "conecte o retire una usb y presione una tecla ",0
salir  BYTE "presione ESC para terminar ",0
unidad BYTE "A:\",0
mascara DWORD ?



.code
main PROC
Actualizar:
   call Clrscr     ; limpia la pantalla en cada actualizacion


       mov edx, OFFSET titulo
       call WriteString
       call Crlf

       INVOKE GetlogicalDrives

       cmp eax, 0
       je ErrorLectura

       mov  mascara, eax 
       mov unidad,'A'


    Revisar:

    test mascara, 1
    jz Siguiente

    mov edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    shr mascara, 1           ; desplaza a la derecha: el siguiente bit pasa a ser el bit 0
    inc unidad               ; 'A' -> 'B' -> 'C'... (incrementa el primer byte de la cadena)

     cmp unidad, 'Z'                
    jbe Revisar                     ;  Repite mientras letra <= 'Z'

    jmp Esperar 

Esperar:
    mov edx, OFFSET aviso   
    call WriteString
    call Crlf

    mov edx, OFFSET salir  
    call WriteString
    call Crlf

    call ReadChar           ; espera una tecla, queda en AL

    cmp al, 27              ; 27 = ESC
    jne Actualizar          ; otra tecla -> vuelve a consultar las unidades
          
    exit  
    
main ENDP

END main                            