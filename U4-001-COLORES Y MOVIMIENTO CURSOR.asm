;Institución: Instituto Tecnológico de Culiacán
;Carrera: Ingeniería en Sistemas Computacionales
;Materia: Lenguajes de Interfaz
;Alumno: Camacho Oviedo Fabian Alexis
;Docente: Dr. José Luis Medina Jiménez
;Unidad: 4

INCLUDE Irvine32.inc

.data
aviso BYTE "Presiona una tecla para avanzar. ", 0
textoInicial BYTE "ABCD", 0
reemplazo BYTE "XY", 0

.code
main PROC

    ; Establecer color del texto y fondo
    mov eax, blue + (red*16)
    call SetTextColor
    call Clrscr

    ; Mostrar aviso
    mov edx, OFFSET aviso
    call WriteString
    call ReadChar

    ; Posicionar el cursor
    mov dl, 64
    mov dh, 2
    call Gotoxy

    ; Mostrar texto inicial
    mov edx, OFFSET textoInicial
    call WriteString
    call ReadChar

    ; Regresar el cursor a la misma posicion
    mov dl, 64
    mov dh, 2
    call Gotoxy

    ; Reemplazar los primeros dos caracteres
    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    exit

main ENDP
END main
