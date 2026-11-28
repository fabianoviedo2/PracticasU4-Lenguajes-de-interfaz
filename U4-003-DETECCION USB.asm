;Institución: Instituto Tecnológico de Culiacán
;Carrera: Ingeniería en Sistemas Computacionales
;Materia: Lenguajes de Interfaz
;Alumno: Camacho Oviedo Fabian Alexis
;Docente: Dr. José Luis Medina Jiménez
;Unidad: 4

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL

.data
TITULO BYTE "UNIDADES DISPONIBLES",0
AVISO BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR",0
SALIDA BYTE "PRESIONE ESC PARA TERMINAR",0
ERROR_MSG BYTE "ERROR AL LEER LAS UNIDADES",0
UNIDAD BYTE "A:\",0
mascara DWORD ?

.code
main PROC

Actualizar:
    call Clrscr
    mov edx, OFFSET TITULO
    call WriteString
    call Crlf
    call Crlf

    ; Obtener las unidades disponibles
    INVOKE GetLogicalDrives
    cmp eax, 0
    je ErrorLectura

    mov mascara, eax
    mov UNIDAD, "A"

Revisar:
    ; Comprobar si la unidad existe
    test mascara, 1
    jz Siguiente

    mov edx, OFFSET UNIDAD
    call WriteString
    call Crlf

Siguiente:
    ; Revisar la siguiente unidad
    shr mascara, 1
    inc UNIDAD

    cmp UNIDAD, "Z"
    jbe Revisar

Esperar:
    call Crlf

    mov edx, OFFSET AVISO
    call WriteString
    call Crlf

    mov edx, OFFSET SALIDA
    call WriteString
    call Crlf

    ; Leer una tecla
    call ReadChar

    ; Comprobar si se presiono ESC
    cmp al, 27
    je Terminar

    ; Cualquier otra tecla actualiza las unidades
    jmp Actualizar

ErrorLectura:
    mov edx, OFFSET ERROR_MSG
    call WriteString
    call Crlf
    jmp Esperar

Terminar:
    exit

main ENDP
END main
