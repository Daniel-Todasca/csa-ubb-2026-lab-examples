bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: A string of bytes 'input' is given together with two additional strings of N bytes each, 
    ; 'src' and 'dst'. Obtain a new string of bytes called 'output' from the 'input' string, 
    ; by replacing all the bytes with the value src[i] with the new value dst[i], for i=1..N.


segment code use32 class=code
    start:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program