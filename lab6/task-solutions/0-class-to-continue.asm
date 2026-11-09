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
    S db 1, 2, 3, 4
    len equ $-S
    D resb len-1

segment code use32 class=code
    start:
        mov ESI, 0
        mov ECX, len-1
        jecxz loop_end
        loop_start:
        mov AL, [ESI + S]
        mov BL, [ESI + S+1]


        loop loop_start 
        loop_end:

        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program