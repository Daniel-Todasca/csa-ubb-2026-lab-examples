bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: move only the special characters to the special_characters
    phrase db "H3ll@ th#r#! 123", 0
    ; be aware the string is null-terminated
    special_characters resb 100

segment code use32 class=code
    start:
        ; suggestion: use lodsb, stosb OR esi and edi as index registers
        ; suggestion: separate array for special characters
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program