bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; working with character arrays:
    ; usually we will not specifiy the length, but rather we will
    ; stop at the NULL character
    ; because character arrays are generally variable in length
    phrase db "H3ll@ th#r#! 123", 0
    ; move only the positive numbers to a new array
    digits resb 100

segment code use32 class=code
    start:
        mov esi, 0 ; index for phrase
        mov edi, 0 ; index for digits
        
        loop_start:
            mov AL, [phrase + esi]
            cmp AL, 0
            je loop_end

            cmp AL, '0'
            jb loop_continue
            cmp AL, '9'
            ja loop_continue

            mov [digits + edi], AL
            inc edi
        
        loop_continue:
        inc esi 
        jmp loop_start
        loop_end:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program