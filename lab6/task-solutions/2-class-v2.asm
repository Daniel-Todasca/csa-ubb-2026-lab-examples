bits 32
global start        
extern exit             
import exit msvcrt.dll    

segment data use32 class=data
    ; >>>> TASK: count how many lines this text below has
    text db "test1",0xA,"test2",0xA,"test3",0xA,"test4",0xA,0
    ; result should be inside count
    count db 0

segment code use32 class=code
    start:
        mov ESI, 0

        loop_start:
            mov AL,[text+ESI]
            inc ESI

            cmp AL, 0
            je loop_end

            cmp AL, 0xA
            je add_count
            jmp add_count_end

            add_count:
                inc byte [count]
            add_count_end:

            jmp loop_start
        loop_end:

        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program