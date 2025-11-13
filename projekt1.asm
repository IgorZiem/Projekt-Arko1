;- Igor Ziemczyk
;- s227730
;- 25/26
;- Lab4
;- projekt 3

ORG 100h

section .text

MOV DX, welcomeMessage
MOV AH, 09H
INT 21H

main_loop:
    MOV DX, nw
    MOV AH, 09h
    INT 21h

    MOV DX, nw
    MOV AH, 09h
    INT 21h

    MOV DX, string
    MOV AH, 0Ah
    INT 21h

    MOV DX, nw
    MOV AH, 09h
    INT 21h

    MOV CL, [string+1]
    MOV CH, 0
    MOV BX, 2

security_check:
    CMP CL, 0
    JE main_loop

    MOV AL, [string+BX]
    CMP AL, '#'
    JE theEnd

    CMP AL, 0Dh
    JE sec_skip

    CALL check_if_letter

    INC BX
	
sec_skip:
    LOOP security_check

    MOV CL, [string+1]
    MOV CH, 0
    MOV BX, 2

process_chars:
    MOV AL, [string+BX]
    CMP AL, 0Dh
    JE proc_skip

    PUSH AX
    CALL operate

    MOV DL, AL
    MOV AH, 02h
    INT 21h

proc_skip:
    INC BX
    LOOP process_chars
    JMP main_loop


check_if_letter:
    CMP AL, 'a'
    JB chk_upper
    CMP AL, 'z'
    JBE chk_ok
	
chk_upper:
    CMP AL, 'A'
    JB chk_bad
    CMP AL, 'Z'
    JBE chk_ok
	
chk_bad:
    MOV DX, not_a_letter_MSG
    MOV AH, 09h
    INT 21h
    JMP main_loop
	
chk_ok:
    RET


operate:
    PUSH BP
    MOV BP, SP
    MOV AL, [BP+4]

    CMP AL, 'a'
    JB op_upper
    CMP AL, 'z'
    JBE op_to_upper
	
op_upper:
    CMP AL, 'A'
    JB op_not_letter
    CMP AL, 'Z'
    JBE op_to_lower
	
op_not_letter:
    MOV DX, not_a_letter_MSG
    MOV AH, 09h
    INT 21h
    POP BP
    RET 2
	
op_to_upper:
    SUB AL, 32
    JMP op_done
	
op_to_lower:
    ADD AL, 32
	JMP op_done
	
op_done:
    POP BP
    RET 2


theEnd:
    MOV AH, 4Ch
    INT 21h


section .data
nw db 10,13,'$'
string db 20,0,20 dup(0)
not_a_letter_MSG db 10,13,'Only letters!$'

welcomeMessage db "Type character string (it should be letters only) about max length 20 characters. Each small letter will be change into the uppercase and back again. If u want to exit the program u need to type '#' symbol$" 

