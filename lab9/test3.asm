; =================    TASK   ====================
; TOTAL WORKING TIME: 45min
;
; Read a number N (32 bits, signed integer) from the console.
;
; GRADE 8:  1) Given a text T in the data segment, count how many words have the length N: count(T, N). T is a character array represented on a string of bytes. Print to the console the count of how many words from the text have the length N. Print to the console each word which has the length N on a separate newline.
; GRADE 10: 2) Instead of doing I/O on the console, do it on the file. Read N from file input.txt, output the count and each word in file output.txt.
;
; PLEASE NOTE: Do not read T from the console, it will be defined in the data segment.
;
; =================  TIPS  =====================
; * use indentation and add spaces to separate logical parts of your code to make it easier to read
; * add code comments going line by line over what is happening
;      
; ==========  SUBMITTING YOUR SOLUTION  ==============
; If you are done early, you can send the solution faster - send it via Teams;)
;
; ============ ALLOWED ASM INSTRUCTIONS ==============
; For any other instructions, please ask.
;
; ADD, SUB, ADC, SBB, MUL, DIV, IDIV, IMUL, AND, OR, XOR, NOT, PUSH, POP, PUSHAD, POPAD,
; CALL, RET, MOV, INC, CMP, DEC, LEA, SHL, SHR, SAL, SAR, ROL, ROR, RCL, RCR
; LODSB, LODSW, LODSD, STOSB, STOSW, STOSD, CMPSB, CMPSW, CMPSD, LOOP, JMP, JXX (any kind of jump)
;
; ============ EXAMPLE ==============
; Input (Console / File):
; 3
;
; Text T:
; "Ana, has a red car andd 444 big dog."
;
; Output (Console / File):
; 6
; Ana
; has
; red
; car
; big
; dog
 
bits 32
global start

extern exit, fopen, fclose, fscanf, fprintf, printf  
import exit msvcrt.dll
import fopen msvcrt.dll
import fclose msvcrt.dll
import fscanf msvcrt.dll
import fprintf msvcrt.dll
import printf msvcrt.dll

segment data use32 class=data
    T db "Ana, has a red car andd 444 big dog.", 0
   
    N dd 0
    count dd 0
    result resb 100 ; buffer for the words of length N (each ends with 0)
   
    input_file db "input.txt", 0
    output_file db "output.txt", 0
    read_mode db "r", 0
    write_mode db "w", 0
   
    input_handle dd 0
    output_handle dd 0
   
    int_format db "%d", 0 ; for reading N
    line_format db "%d", 10, 0 ; for writing a number on a new line
    word_format db "%s", 10, 0 ; for writing a word on a new line
 
segment code use32 class=code
    start:
        ; fopen("input.txt", "r")
        push read_mode
        push input_file
        call [fopen]        ; EAX = file handle
        add ESP, 4 * 2
        cmp EAX, 0
        je skip_program      ; skip program if file could not be opened
        mov [input_handle], EAX
       
        ; fscanf(input_handle, "%d", &N)
        push N
        push int_format
        push dword [input_handle]
        call [fscanf]
        add ESP, 4 * 3
       
        ; fclose(input_handle)
        push dword [input_handle]
        call [fclose]
        add ESP, 4 * 1
       
        ; a word is a sequence of letters, anything else is a separator
        mov ESI, 0 ; ESI = index in T
        mov EDI, result ; use EDI as a reference for stosb
        mov EDX, 0 ; EDX = length of the current word
        text_loop:
            mov AL, [T + ESI] ; AL = T[i]
            inc ESI
           
            cmp AL, 'A'
            jb separator
            cmp AL, 'Z'
            jbe letter
            cmp AL, 'a'
            jb separator
            cmp AL, 'z'
            ja separator
           
            letter:
                stosb ; copy the letter to the current word in result
                inc EDX
                jmp text_loop
           
            separator:
                cmp EDX, 0
                je reset_length ; no word before this separator
                cmp EDX, [N]
                jne discard_word ; length != N
               
                mov byte [EDI], 0 ; end the word with 0
                inc EDI
                inc dword [count]
                jmp reset_length
               
                discard_word:
                sub EDI, EDX ; go back to the start of the word, it will be overwritten
               
                reset_length:
                mov EDX, 0
                cmp AL, 0
                jne text_loop ; until the end of T
       
        ; fopen("output.txt", "w")
        push write_mode
        push output_file
        call [fopen]        ; EAX = file handle
        add ESP, 4 * 2
        cmp EAX, 0
        je skip_program  
        
        mov [output_handle], EAX
       
        ; fprintf(output_handle, "%d\n", count)
        push dword [count]
        push line_format
        push dword [output_handle]
        call [fprintf]
        add ESP, 4 * 3
       
        ; write every word from result on a new line
        mov ESI, result ; use ESI as a reference for printing
        mov ECX, [count]
        jecxz print_end        ; nothing to print
        print_loop:
            push ECX ; save ECX, it is modified by fprintf
           
            ; fprintf(output_handle, "%s\n", word)
            push ESI
            push word_format
            push dword [output_handle]
            call [fprintf]
            add ESP, 4 * 3
           
            ; move ESI after the 0 of the current word
            skip_word:
                mov AL, [ESI]
                inc ESI
                cmp AL, 0
                jne skip_word
           
            pop ECX
        loop print_loop
        print_end:
       
        ; fclose(output_handle)
        push dword [output_handle]
        call [fclose]
        add ESP, 4 * 1
       
        skip_program:
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program