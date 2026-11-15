bits 32
global start        
extern exit             
import exit msvcrt.dll    

segment data use32 class=data
    ; >>>> TASK: A byte string S is given. Obtain in the string D the set of the elements of S.
    ; S: 1, 4, 2, 4, 8, 2, 1, 1
    ; D: 1, 4, 2, 8

    S db 1,4,2,4,8,2,1,1
    lenS equ $-S
    D resb lenS

segment code use32 class=code
    start:

        mov ESI, S
        mov EDI, D
        mov ECX, lenS
        jecxz loop_end

        loop_start:
            lodsb

            mov DL, AL

            push ESI
            push ECX
            mov ESI, D
            mov ECX, EDI
            sub ECX, D
            jecxz check_existing_end
            check_existing:
                lodsb
                cmp AL, DL
                je skip_add

                loop check_existing
            check_existing_end:

            add_val:
                mov AL, DL
                stosb
            skip_add:
            pop ECX
            pop ESI


            loop loop_start
        loop_end:
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program