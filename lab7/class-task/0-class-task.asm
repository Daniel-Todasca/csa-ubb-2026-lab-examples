bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: Being given a string of bytes representing a text (succession of words separated by spaces),
    ; sum up the numbers that appear in the text.
    ; for instance, for the text: I ate 3 apples, 123   9h3ell0 ! 4
    ; The answer is: 130 = 3 + 123 + 4

segment code use32 class=code
    start:
    
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program