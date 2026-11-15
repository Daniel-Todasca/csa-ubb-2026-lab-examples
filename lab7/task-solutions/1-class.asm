bits 32
global start        
extern exit             
import exit msvcrt.dll    

segment data use32 class=data
    ; >>>> TASK: A byte string S is given. Obtain in the string D the set of the elements of S.
    ; S: 1, 4, 2, 4, 8, 2, 1, 1
    ; D: 1, 4, 2, 8
    S db 1, 4, 2, 4, 8, 2, 1, 1
    len1 equ $-S
    D resb len1
    ok db 1
segment code use32 class=code
    start:
        mov ESI, 0 
        MOV ECX, len1
        MOV EDI, 0
        jecxz loop_end
        loop_start:
        MOV BL, [S+ESI]; BL=S[i]
        push ESI 
        MOV ESI, 0
        MOV byte[ok], 1
        loop2_start:
        cmp ESI, EDI
        jge loop2_end 
          cmp BL , [D+ESI]
          je found
          jmp continue_loop 
        found: 
        MOV byte[ok], 0
        jmp loop2_end 
        continue_loop:
        INC ESI 
        jmp loop2_start

        loop2_end:

        cmp byte[ok], 1
        je add_number
        jmp skip_number
        add_number:
        MOV [D+EDI], BL
        INC EDI 
        skip_number:
        pop ESI
        INC ESI 
        loop loop_start
        loop_end:    

        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program