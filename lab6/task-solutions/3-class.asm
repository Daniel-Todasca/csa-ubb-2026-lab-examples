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
    input1 dw 1,2,3,4
    input2 dw 2,6,12
    len1 equ (input2-input1)/2
    len2 equ ($-input2)/2
    output resw (len1+len2)/2


segment code use32 class=code
    start:
        mov ESI,0
        mov ECX,0
        mov EDI,output

        loop_start:
            cmp ESI,len1
            jge loop_end
            cmp ECX,len2
            jge loop_end
            mov AX,[input2+2*ECX]
            cmp [input1+2*ESI],AX
            jg move2
            jmp move1

            move1:
                mov AX,[input1+2*ESI]
                stosw 
                inc ESI
                jmp loop_start
            move2:
                stosw
                inc ECX
             jmp loop_start
        loop_end:
        loop_i:
            cmp ESI,len1
            jge loop_i_end
            movei:
                mov AX,[input1+2*ESI]
                stosw
                inc ESI
            jmp loop_i
        loop_i_end:
        loop_j:
            cmp ECX,len2
            jge loop_j_end
            movej:
                mov AX,[input2+2*ECX]
                stosw
                inc ECX
            jmp loop_j
        loop_j_end:
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program