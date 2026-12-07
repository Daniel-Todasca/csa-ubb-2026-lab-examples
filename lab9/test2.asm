; =================    TASK   ====================
; TOTAL WORKING TIME: 45min
;
; Read a number N (32 bits, signed integer) from the console.
;
; GRADE 8:  1) There is a number array A of natural numbers (> 0) of length M in the data segment. The elements are stored on 32 bits. Count how many numbers have the sum of digits equal to N: sum_digits(A[i]) == N. Print to the console the count and every such element.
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
; 10
;
; Array A:
; 1234, 12345, 111115, 1, 100000, 55555
;
; Output (Console / File):
; 2
; 1234
; 111115
 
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
    A dd 1234, 12345, 111115, 1, 100000, 55555
    len equ ($-A)/4 ; dwords are 4 bytes, divided by 4
   
    N dd 0
    count dd 0
    result resd 100 ; buffer for the elements that have the sum of digits N
   
    input_file db "input.txt", 0
    output_file db "output.txt", 0
    read_mode db "r", 0
    write_mode db "w", 0
   
    input_handle dd 0
    output_handle dd 0
   
    int_format db "%d", 0 ; for reading N
    line_format db "%d", 10, 0 ; for writing a number on a new line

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
       
        mov ESI, A ; use ESI as a reference for lodsd
        mov EDI, result ; use EDI as a reference for stosd
        mov ECX, len
        jecxz skip_loop
        array_loop:
            lodsd
           
            push ECX
           
            ; repetitive divisions with 10
            mov EBX, 0 ; EBX = sum of digits
            digits_loop:
                mov EDX, 0
                mov ECX, 10
                div ECX ; EDX:EAX / ECX = EAX, remainder in EDX
                add EBX, EDX    ; sum += last digit
                cmp EAX, 0
                jne digits_loop ; while number != 0
           
            cmp EBX, [N]
            jne skip_store  ; sum != N
                mov EAX, [ESI - 4] ; EAX = A[i] again (EAX was destroyed by div)
                stosd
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
       
        ; fprintf(output_handle, "%d\n", count)
        push dword [count]
        push line_format
        push dword [output_handle]
        call [fprintf]
        add ESP, 4 * 3
       
        ; write every element from result on a new line
        mov ESI, result ; use ESI as a reference for printing
        mov ECX, [count]
        jecxz print_end        ; nothing to print
        print_loop:
            lodsd ; EAX = result[i], ESI += 4
           
            push ECX ; save ECX, it is modified by fprintf
           
            ; fprintf(output_handle, "%d\n", result[i])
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
