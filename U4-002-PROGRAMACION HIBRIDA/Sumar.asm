;Institución: Instituto Tecnológico de Culiacán
;Carrera: Ingeniería en Sistemas Computacionales
;Materia: Lenguajes de Interfaz
;Alumno: Camacho Oviedo Fabian Alexis
;Docente: Dr. José Luis Medina Jiménez
;Unidad: 4

INCLUDE Irvine32.inc

option casemap:none

.data

.code
Sumar PROC STDCALL PUBLIC primero:SDWORD, segundo:SDWORD

    mov eax, primero
    add eax, segundo

    ret

Sumar ENDP

END
