; =================    TASK   ====================
; TOTAL WORKING TIME: 45min
;
; Read A number N (32 bits, signed integer) from the console.
;
; GRADE 8:  1) There is A number array A of natural numbers (> 0) of length M in the data segment. The elements are stored on 16 bits. Count how many elements have N digits. Print the count and each element to the console on separate new lines.
; GRADE 10: 2) Instead of doing I/O on the console, do it on the file. Read N from file input.txt, output the count and each element in file output.txt.
;
; PLEASE NOTE: Do not read A from the console, it will be defined in the data segment.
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
; Array A:
; 12, 345, 678, 9, 123
;
; Output (Console / File):
; 3
; 345
; 678
; 123
 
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
    A dw 12, 345, 678, 9, 123  
    len equ ($-A)/2 ; words are 2 bytes, divided by 2
   
    N dd 0
    count dd 0
    result resw 100 ; buffer for the elements that have N digits
   
    input_file db "input.txt", 0
    output_file db "output.txt", 0
    read_mode db "r", 0
    write_mode db "w", 0
   
    input_handle dd 0
    output_handle dd 0
   
    int_format db "%d", 0 ; for reading N
    line_format db "%d", 10, 0  ; for writing A number on A new line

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
       
        mov ESI, A ; use ESI as a reference for lodsw
        mov EDI, result ; use EDI as a reference for stosw
        mov ECX, len
        jecxz skip_loop
        array_loop:
            mov EAX, 0
            lodsw
            
            push ECX
           
            ; repetitive divisions with 10
            mov EBX, 0 ; EBX = number of digits
            digits_loop:
                mov EDX, 0      ; EDX:EAX = number
                mov ECX, 10
                div ECX ; EDX:EAX / ECX = EAX, remained in EDX
                inc EBX         ; digits++
                cmp EAX, 0
                jne digits_loop ; while number != 0
           
            cmp EBX, [N]
            jne skip_store  ; digits != N
                mov AX, [ESI - 2] ; AX = A[i] again (EAX was destroyed by div)
                stosw 
                inc dword [count]
            skip_store:
            
            pop ECX
        loop array_loop
        skip_loop:
       
        ; fopen("output.txt", "w")
        push write_mode
        push output_file
        call [fopen]        ; EAX = file handle
        add ESP, 4 * 2
        cmp EAX, 0
        je skip_program  
        mov [output_handle], EAX
       
        ; fprintf(output_handle, "%d\N", count)
        push dword [count]
        push line_format
        push dword [output_handle]
        call [fprintf]
        add ESP, 4 * 3
       
        ; write every element from result on A new line
        mov ESI, result ; use ESI as a reference for printing
        mov ECX, [count]
        jecxz print_end        ; nothing to print
        print_loop:
            mov EAX, 0
            lodsw ; AX = result[i], ESI += 2
           
            push ECX ; save ECX, it is modified by fprintf
           
            ; fprintf(output_handle, "%d\N", result[i])
            push EAX
            push line_format
            push dword [output_handle]
            call [fprintf]
            add ESP, 4 * 3
           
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