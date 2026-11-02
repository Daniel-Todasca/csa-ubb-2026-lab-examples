bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: Given a byte string S of length l, obtain the string D of length l-1 as D(i) = S(i) * S(i+1) 
    ; (each element of D is the product of two consecutive elements of S).
    ; Example:
    ; S: 1, 2, 3, 4
    ; D: 2, 6, 12
    S db ...
    D db ...

segment code use32 class=code
    start:

        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program