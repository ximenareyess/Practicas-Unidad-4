# Practicas-Unidad-4

**MATERIA:** Lenguajes de Interfaz
**UNIDAD:** U4 - Prácticas de Lenguaje de Interfaz
**ALUMNO:** REYES LEYVA XIMENA BERENICE
**NO. CONTROL:** 24170698
**HORARIO:** 9:00, 10:00
**DOCENTE:** DR. José Luis Medina Jiménez

---

## Índice de prácticas

- [Posicionamiento del cursor y cambio de colores en consola](https://github.com/ximenareyess/Practicas-Unidad-4/blob/main/PRACTICA%201/Project32_VS2022/AddTwo.asm)
- [Programación híbrida entre C y ensamblador](https://github.com/ximenareyess/Practicas-Unidad-4/blob/main/PRACTICA%202/Project32_VS2022/AddTwo.asm)
- [Consulta de unidades de almacenamiento y detección de una nueva unidad](https://github.com/ximenareyess/Practicas-Unidad-4/blob/main/PRACTICA%203/Project32_VS2022/AddTwo.asm)

---

## 1. Posicionamiento del cursor y cambio de colores en consola

Objetivo: Controlar la apariencia y la posición de la salida en la consola usando las funciones de la biblioteca Irvine32 (`Gotoxy`, `SetTextColor`, `WriteString`, `Clrscr`). Se comprueba que el cursor se coloca en las coordenadas (columna, fila) indicadas en `DL` y `DH`, y que el color del texto cambia según el valor cargado en `EAX`.

Conceptos 

- `Gotoxy` recibe la columna en `DL` y la fila en `DH`.
- `SetTextColor` usa `EAX`: los 4 bits bajos son el color del texto y los 4 bits altos el color de fondo.
- El color permanece activo hasta que se vuelve a cambiar.
- `Clrscr` limpia la pantalla y aplica el color de fondo actual.

## 2. Programación híbrida entre C y ensamblador

Objetivo: Combinar un programa principal en C con un procedimiento escrito en ensamblador. Se declara la función con `extern` en el archivo `.c`, se exporta con `PUBLIC` en el `.asm`, y ambos archivos se compilan y enlazan en un mismo proyecto. Los parámetros se reciben por la pila siguiendo la convención de llamadas de C (`cdecl`) y el resultado se devuelve en `EAX`.

**Archivos incluidos**

- `main.c`: programa principal en C que llama a la rutina.
- `AddTwo.asm`: procedimiento en ensamblador.

Conceptos clave

- En `cdecl` los parámetros se apilan de derecha a izquierda y el llamador limpia la pila.
- El valor de retorno de tipo entero se entrega en `EAX`.
- Se deben preservar `EBX`, `ESI`, `EDI` y `EBP` si se modifican.
- El nombre del procedimiento debe coincidir en ambos archivos (considerando el prefijo `_` en 32 bits).



## 3. Consulta de unidades de almacenamiento y detección de una nueva unidad

**Objetivo:** Consultar las unidades de almacenamiento del sistema mediante la función de Windows `GetLogicalDrives`, que devuelve en `EAX` una máscara de bits donde cada bit representa una letra de unidad (bit 0 = A, bit 1 = B, bit 2 = C, etc.). Se recorre la máscara con `SHR` y se muestra cada unidad disponible. Después se vuelve a consultar y se compara con la lectura anterior mediante `XOR` para detectar si se conectó una nueva unidad (por ejemplo, una USB).

**Conceptos clave**

- Cada bit en 1 indica una unidad presente.
- `SHR` desplaza la máscara y deja el bit consultado en la bandera de acarreo (CF).
- `XOR` entre la máscara anterior y la actual deja en 1 solo los bits que cambiaron.
- `GetLogicalDrives` se invoca con `INVOKE` o `call` 

│       ├── AddTwo.asm
│       └── main.c
└── PRACTICA 3/
    └── Project32_VS2022/
        └── AddTwo.asm
```
