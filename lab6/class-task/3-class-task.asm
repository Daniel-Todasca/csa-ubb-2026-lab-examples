bits 32
global start        
extern exit             
import exit msvcrt.dll    
                          
segment data use32 class=data
    ; >>>> TASK: Given a sorted word string S of length l1, 
    ; >>>> and a sorted word string D of length l2,
    ; >>>> obtain word string P of length (l1+l2) which is the result of merging the two sorted lists together
    ; Example:
    ; S: 1, 2, 3, 4
    ; D: 2, 6, 12
    ; => P: 1, 2, 2, 3, 4, 6, 12

segment code use32 class=code
    start:

        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program