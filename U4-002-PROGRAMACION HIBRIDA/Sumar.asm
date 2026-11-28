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