; =================    TASK   ====================
; Read lines from the console until the number -1 is read.
;
; Each line represents an operation of a Set-like data structure from Python.
; It is implemented as an unoptimized version using a simple array in the data segment.
;
; The operations are the following:
;
; A) 1 X => ADD X to the Set. X is a number between -2^31 and 2^31-1.
;    The Set contains distinct elements. If X is already in the Set, nothing happens.
;    submodule add.asm:    bool set_add(int* array, int count, int X)    -> true if X was added, false if not
;
; B) 2   => PRINT to the console all the numbers from the Set, in any order.
;    If the Set is empty, print nothing.
;    submodule print.asm:  void set_print(int* array, int count)
;
; C) 3 X => FIND X in the Set. Print "Found" or "Not found".
;    submodule find.asm:   bool set_find(int* array, int count, int X)   -> true if X exists, false if not
;    Note: you can simplify add.asm by using set_find from find.asm.
;
; D) 4 X => DELETE X from the Set. Print "Deleted" or "Not deleted".
;    submodule delete.asm: bool set_delete(int* array, int count, int X) -> true if X was deleted, false if not
;
; E) 5   => PRINT all the numbers from the Set in SORTED order.
;    submodule sort.asm:   void set_sort(int* array, int count)
;    Use set_print from print.asm inside sort.asm for printing.
;
; PLEASE NOTE:
; * All functions use CDECL. main.asm is already implemented, you only implement the submodules.
; * "add" is an instruction name in NASM, so it cannot be used as a label => all functions have the "set_" prefix.
; * main.asm updates count: it increments count when set_add returns true
;   and decrements count when set_delete returns true.
; * Start with A) and B) to make sure you have a stable implementation, then move on to C), D), E).
;
; ============ EXAMPLE ==============
; Input:          Output:
; 1 5
; 1 -3
; 1 5
; 1 10
; 2               5 -3 10
; 3 10            Found
; 4 10            Deleted
; 4 7             Not deleted
; 3 10            Not found
; 5               -3 5
; -1
;
; ============ CHALLENGE ==============
; If you finish and you are bored: change the code so instead of a Set of numbers
; you have a Set of CHARACTER ARRAYS. It can be done with minimal changes by implementing hash.asm:
;    int hash(const char* string) -> converts the string from base 26 to base 10
;

bits 32
global start

extern exit, printf, scanf
import exit msvcrt.dll
import printf msvcrt.dll
import scanf msvcrt.dll

extern set_add, set_print, set_find, set_delete, set_sort

segment data use32 class=data
    set resd 100 ; the elements of the Set
    count dd 0 ; how many elements are in the Set
    
    operation dd 0
    x dd 0
    
    int_format db "%d", 0
    found_message db "Found", 10, 0
    not_found_message db "Not found", 10, 0
    deleted_message db "Deleted", 10, 0
    not_deleted_message db "Not deleted", 10, 0

segment code use32 class=code
    start:
        read_loop:
            ; scanf("%d", &operation)
            push operation
            push int_format
            call [scanf]
            add ESP, 4 * 2
            cmp EAX, 1
            jne skip_program ; nothing more to read
            
            cmp dword [operation], -1
            je skip_program
            cmp dword [operation], 1
            je operation_add
            cmp dword [operation], 2
            je operation_print
            cmp dword [operation], 3
            je operation_find
            cmp dword [operation], 4
            je operation_delete
            cmp dword [operation], 5
            je operation_sort
            jmp read_loop ; unknown operation
            
            operation_add:
                call read_x
                
                ; set_add(set, count, x)
                push dword [x]
                push dword [count]
                push set
                call set_add
                add ESP, 4 * 3
                
                cmp EAX, 0
                je read_loop ; x was not added
                inc dword [count]
                jmp read_loop
            
            operation_print:
                ; set_print(set, count)
                push dword [count]
                push set
                call set_print
                add ESP, 4 * 2
                jmp read_loop
            
            operation_find:
                call read_x
                
                ; set_find(set, count, x)
                push dword [x]
                push dword [count]
                push set
                call set_find
                add ESP, 4 * 3
                
                cmp EAX, 0
                je not_found
                    push found_message
                    jmp print_find
                not_found:
                    push not_found_message
                print_find:
                ; printf("Found\n") or printf("Not found\n")
                call [printf]
                add ESP, 4 * 1
                jmp read_loop
            
            operation_delete:
                call read_x
                
                ; set_delete(set, count, x)
                push dword [x]
                push dword [count]
                push set
                call set_delete
                add ESP, 4 * 3
                
                cmp EAX, 0
                je not_deleted
                    dec dword [count]
                    push deleted_message
                    jmp print_delete
                not_deleted:
                    push not_deleted_message
                print_delete:
                ; printf("Deleted\n") or printf("Not deleted\n")
                call [printf]
                add ESP, 4 * 1
                jmp read_loop
            
            operation_sort:
                ; set_sort(set, count)
                push dword [count]
                push set
                call set_sort
                add ESP, 4 * 2
                jmp read_loop
        
        skip_program:
        ; exit(0)
        push    dword 0      ; push the parameter for exit onto the stack
        call    [exit]       ; call exit to terminate the program
    
    ; void read_x() - scanf("%d", &x)
    read_x:
        push x
        push int_format
        call [scanf]
        add ESP, 4 * 2
        ret
