bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: count how many lines this text below has
    text db "Fill this with a text containing 4 new lines"
    ; result should be inside count
    count db 0

segment code use32 class=code
    start:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program