bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; array of bytes
    input db -10, 10, 3, -46
    len equ $-input
    ; move only the positive numbers to a new array
    positive_only resb len

segment code use32 class=code
    start:
        mov esi, 0
        mov edi, 0
        mov ecx, len
        ; if input is empty
        jecxz loop_end
        
        loop_start:
            mov AL, [input + esi]
            inc esi 
            cmp AL, 0
            jg add_to_array ; AL > 0 ? then jump to add_to_array
            jmp add_to_array_end ; else skip the next lines

            add_to_array:
                mov [positive_only + edi], AL 
                inc edi
            add_to_array_end:
        loop loop_start
        loop_end:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program