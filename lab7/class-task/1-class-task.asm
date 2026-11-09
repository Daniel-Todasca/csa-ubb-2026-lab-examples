bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: A byte string S is given. Obtain in the string D the set of the elements of S.
    ; S: 1, 4, 2, 4, 8, 2, 1, 1
    ; D: 1, 4, 2, 8

segment code use32 class=code
    start:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program