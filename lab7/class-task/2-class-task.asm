bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: Being given a string of bytes representing a text (succession of words separated by spaces), 
    ; determine which words are palindromes (meaning may be interpreted the same way in either forward or reverse direction);
    ; ex.: "cojoc", "capac" etc.

segment code use32 class=code
    start:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program