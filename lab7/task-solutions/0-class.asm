bits 32
global start        
extern exit             
import exit msvcrt.dll    

segment data use32 class=data
    ; >>>> TASK: Being given a string of bytes representing a text (succession of words separated by spaces),
    ; sum up the numbers that appear in the text.
    ; for instance, for the text: I ate 3 apples, 123   9h3ell0 ! 4
    ; The answer is: 130 = 3 + 123 + 4

    text db "I ate 3 apples, 123   9h3ell0 ! 4", 0
    sum dd 0


segment code use32 class=code
    start:
        mov ESI, text
        xor EAX, EAX
        mov BL, 1
        xor EDX, EDX

        loop_start:
            lodsb ; AL = text[i]
            cmp AL, 0
            je loop_end

            cmp AL, '0'
            jb not_char

            cmp AL, '9'
            ja not_char

            sub AL, '0'
            lea EDX, [EDX*2]
            lea EDX, [EDX*5]
            add EDX, EAX

            jmp loop_start

            not_char:
                cmp AL, ' '
                je is_whitespace
                mov BL, 0 ; not a numbers
                jmp loop_start

            is_whitespace:
                cmp BL, 1
                je add_to_sum
                mov BL, 1
                xor EDX, EDX
                jmp loop_start

            add_to_sum:
                add [sum], EDX
                mov BL, 1
                xor EDX, EDX
                jmp loop_start
        loop_end:

        cmp BL, 1
        je add_to_sum_end
        jne skip

        add_to_sum_end:
            add [sum], EDX

        skip:

        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program