bits 32
global start        
extern exit             
import exit msvcrt.dll    

segment data use32 class=data
    ; >>>> TASK: move only the special characters to the special_characters
    phrase db "H3ll@ th#r#! 123", 0
    ; be aware the string is null-terminated
    special_characters resb 100
    lookup db "!@#$%^&*()_+-=[]{}|;':\,.<>/?", 0
    special_characters_count dd 0

segment code use32 class=code
    start:

        ; suggestion: use lodsb, stosb OR esi and edi as index registers
        ; suggestion: separate array for special characters     
    mov esi, phrase     
             ; load the address of the phrase into ESI

    loop_start:
        lodsb                   ; load the next byte from [ESI] into AL and increment ESI
        cmp al, 0                 ; check for null terminator
        je loop_end              ; if null terminator, exit the loop
        mov ecx, lookup         ; load the address of the lookup string into ECX

        mov ebx, 0             ; reset index for lookup
        special_search: 
            cmp AL, [lookup+ebx] ; compare AL with the current character in lookup
            je store_special        ; if match, jump to store_special
            inc ebx                 ; increment index for lookup
            cmp byte [lookup+ebx], 0 ; check if we reached the end of lookup
            jne special_search          ; if not, continue checking
            jmp loop_start          ; if no match, continue to next character
        store_special:
            mov edx, [special_characters_count] ; store the special character
            mov [special_characters+edx], al ; store the special character
            inc dword [special_characters_count] ; increment the count of special characters
            
    jmp loop_start          ; continue to next character
    loop_end:

        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program