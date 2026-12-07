; =================    TASK   ====================
; TOTAL WORKING TIME: 45min
;
; Read a number N (32 bits, signed integer) from the console.
;
; GRADE 8:  1) Given a text T in the data segment, represented
; as a string of bytes, encrypt the text using the Caesar cipher.
;
; Shift each character that is not a separator N positions
; forward in the alphabet.
;
; Separators (space, comma, dot, etc.) must remain unchanged.
;
; Print the encrypted text to the console.
;
; GRADE 10: 2) Instead of doing I/O on the console, do it on
; the file. Read N from input.txt and write the encrypted
; text to output.txt.
;
; PLEASE NOTE:
; Do not read T from the console. It will be defined in
; the data segment.
;
; =================  TIPS  =====================
; * Use indentation and add spaces to separate logical parts
;   of your code to make it easier to read.
; * Add code comments explaining what each instruction does.
; * The alphabet is circular: after Z comes A, and after z
;   comes a. Add the number value using ADD and
;   use modulo if it is outside the character values.
; * Preserve uppercase and lowercase letters.
; * Characters that are not letters must remain unchanged.
;
; ==========  SUBMITTING YOUR SOLUTION  ==============
; If you are done early, you can send the solution faster - send it via Teams ;)
;
; ============ ALLOWED ASM INSTRUCTIONS ==============
; For any other instructions, please ask.
;
; ADD, SUB, ADC, SBB, MUL, DIV, IDIV, IMUL, AND, OR, XOR, NOT, PUSH, POP, PUSHAD, POPAD,
; CALL, RET, MOV, INC, CMP, DEC, LEA, SHL, SHR, SAL, SAR, ROL, ROR, RCL, RCR
; LODSB, LODSW, LODSD, STOSB, STOSW, STOSD, CMPSB, CMPSW, CMPSD, LOOP, JMP, JXX (any kind of jump)
;
; ============ EXAMPLE ==============
;
; Input (Console / File):
; 23
;
; Text T:
; "Khoor, Zruog! DEF abc."
;
; Output (Console / File):
; "Hello, World! ABC xyz."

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
    T db "Khoor, Zruog! DEF abc.", 0 ; encrypted in place
   
    N dd 0
   
    input_file db "input.txt", 0
    output_file db "output.txt", 0
    read_mode db "r", 0
    write_mode db "w", 0
   
    input_handle dd 0
    output_handle dd 0
   
    int_format db "%d", 0 ; for reading N
    text_format db "%s", 0 ; for writing the text
 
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
       
        ; shift = N % 26, brought in 0..25
        mov EAX, [N]
        cdq
        mov ECX, 26
        idiv ECX ; EDX:EAX / ECX = EAX, remainder in EDX
        cmp EDX, 0
        jge shift_ok
            add EDX, 26 ; negative remainder
        shift_ok:
        mov EBX, EDX ; BL = shift
       
        mov ESI, T ; use ESI as a reference for lodsb
        mov EDI, T ; use EDI as a reference for stosb (same text)
        text_loop:
            lodsb
           
            cmp AL, 'A'
            jb store_char ; not a letter
            cmp AL, 'Z'
            ja check_lower
           
            ; AL = (AL - 'A' + shift) % 26 + 'A'
            sub AL, 'A'
            add AL, BL
            cmp AL, 26
            jb upper_ok
                sub AL, 26 ; after 'Z' comes 'A'
            upper_ok:
            add AL, 'A'
            jmp store_char
           
            check_lower:
            cmp AL, 'a'
            jb store_char ; not a letter
            cmp AL, 'z'
            ja store_char ; not a letter
           
            ; AL = (AL - 'a' + shift) % 26 + 'a'
            sub AL, 'a'
            add AL, BL
            cmp AL, 26
            jb lower_ok
                sub AL, 26 ; after 'z' comes 'a'
            lower_ok:
            add AL, 'a'
           
            store_char:
            stosb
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
       
        ; fprintf(output_handle, "%s", T)
        push T
        push text_format
        push dword [output_handle]
        call [fprintf]
        add ESP, 4 * 3
       
        ; fclose(output_handle)
        push dword [output_handle]
        call [fclose]
        add ESP, 4 * 1
       
        skip_program:
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program
