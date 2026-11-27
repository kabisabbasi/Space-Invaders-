
INCLUDE Irvine32.inc

.data
    arr BYTE 10, 20, 30, 40, 50
    msg1 BYTE "Original Array: ", 0
    msg2 BYTE "Reversed Array: ", 0

.code
main PROC

    mov edx, OFFSET msg1
    call WriteString

    mov ebx, OFFSET arr
    mov esi, 0
    mov ecx, LENGTHOF arr

PrintOriginal:
    movzx eax, BYTE PTR [ebx+esi]
    call WriteDec

    mov al, ' '
    call WriteChar

    inc esi
    loop PrintOriginal

    call Crlf

    mov edx, OFFSET msg2
    call WriteString

    mov ebx, OFFSET arr
    mov esi, LENGTHOF arr
    dec esi

    mov ecx, LENGTHOF arr

PrintReverse:
    movzx eax, BYTE PTR [ebx+esi]
    call WriteDec

    mov al, ' '
    call WriteChar

    dec esi
    loop PrintReverse

    call Crlf

    exit
main ENDP
END main
