;------------------------------------------------------------------------------------
; string.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: string.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Basic text based screen display
;
; Basic text based screen display
;
; AcOS is free software; you can redistribute it and/or modify
; it under the terms of the GNU General Public License as published by
; the Free Software Foundation; either version 2 of the License, or
; (at your option) any later version.
;
; AcOS is distributed in the hope that it will be useful,
; but WITHOUT ANY WARRANTY; without even the implied warranty of
; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
; GNU General Public License for more details.
;
; You should have received a copy of the GNU General Public License
; along with AcOS; if not, write to the Free Software
; Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
;
; Copyright 2005 Simon Paulger
; 
;------------------------------------------------------------------------------------
; Revision History
; $Log: string.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "lib/string/include/string.h"

print:
	; Stack Contents
	; Old ebp - 4bytes long, offset - 0b
	; Return Address - 4bytes long, offset - 4b
	; Print Code - %x - where x = print code. - 2bytes long, offset - 8b
	; VGA Attribute Byte - In the form of 00xx - Where xx is the attribute byte - 2bytes long, offset - 10b
	;		     - 00's are ignored
	; Pointer to printing string - Denary loads 4 bytes only. - 4bytes long, offset -12b
	; String Length in bytes - Applies to Binary/Hex only - 4bytes long, offset - 16b
	;			 - ASCII printing is ended with null (0) character
	;			   This stops ASCII printing, thus no need for a
	;			   length. If a length is supplied for ASCII
	;			   printing it will not be removed!

	push ebp
	mov ebp, esp

	push eax
	push ebx
	push ecx
	push edx
	
ascii_code_check:
	mov ax, word [ebp+8]					; Get Print type from stack
	cmp ax, ASCII_TYPE_CODE					; Check for ascii type code
	jne binary_code_check					; Next code check
	jmp ascii_code_print					; Jump to ascii code print

binary_code_check:
	cmp ax, BINARY_TYPE_CODE				; Check for binary type code
	jne denary_code_check					; Next code check
	jmp binary_code_print					; Jump to binary code print

denary_code_check:
	cmp ax, DENARY_TYPE_CODE				; Check for decimal type code
	jne hex_code_check					; Next code check
	jmp denary_code_print					; Jump to decimal code print

hex_code_check:
	cmp ax, HEX_TYPE_CODE					; Check for decimal type code
	jne unknown_code					; Next code check
	jmp hex_code_print					; Jump to hex code print

unknown_code:
	pop edx							; Restore registers
	pop ecx
	pop ebx
	pop eax

	pop ebp							; Restore ebp

	ret 2

ascii_code_print:
	mov ax, word [ebp+10]					; VGA Attribute Byte
	mov ah, al						; Move VGA Attribute Byte to ah
	
	mov ebx, dword [ebp+12]					; Remove string pointer
	mov esi, ebx						; Move to esi
	call print_doprint					; Print string
	
	pop edx							; Restore registers
	pop ecx
	pop ebx
	pop eax

	pop ebp							; Restore ebp

	ret 8

binary_code_print:
	mov bx, word [ebp+10]					; VGA Attribute Byte

	mov esi, dword [ebp+12]					; String pointer
	mov ecx, esi						; Copy of string pointer
	sub ecx, 0x01						; Subtract 1 from string length

	mov eax, dword [ebp+16]					; String length
	add esi, eax
	sub esi, 0x01						; Subtract 1 from pointer

	binary_code_print_stringloop:
		cmp esi, ecx					; If equal, finished printing.
		je binary_code_print_finished			; Jump to finshed function if equal

		lodsb						; Fetch first byte from string
		sub esi, 0x02					; Subtract 2 from pointer

		mov ah, al					; Copy byte

		mov dl, 0x80					; last bit set, other bits 0
		binary_code_print_bitloop:
			mov al, ah				; Copy byte
			and al, dl				; Zero all but bits but current bit
			cmp al, dl				; Test if equal
			je binary_code_print_one		; If equal, bit is one.

		binary_code_print_zero:
			mov byte [binary_code_print_string], 0x30

			push esi				; Save registers
			push eax

			mov esi, binary_code_print_string
			mov ah, bl
			call print_doprint			; Call ascii print with string

			pop eax					; Restore registers
			pop esi

			shr dl, 1				; Shift edx 1 bit right
			cmp dl, 0x00				; Test if finished with this byte
			je binary_code_print_stringloop		; Jump if finished, get next byte

			jmp binary_code_print_bitloop		; Loop over for next bit

		binary_code_print_one:
			mov byte [binary_code_print_string], 0x31

			push esi				; Save registers
			push eax

			mov esi, binary_code_print_string
			mov ah, bl
			call print_doprint			; Call ascii print with string

			pop eax					; Store registers
			pop esi

			shr dl, 1				; Shift edx 1 bit right
			cmp dl, 0x00				; Test if finished with this byte
			je binary_code_print_stringloop	; Jump if finished, get next byte

			jmp binary_code_print_bitloop		; Loop over for next bit

	binary_code_print_finished:
		pop edx						; Restore registers
		pop ecx
		pop ebx
		pop eax

		pop ebp						; Restore ebp

		ret 12

denary_code_print:
	; Function to print denary numbers.
	; The number is tested for how big it is to a unit value (i.e. 1,10,100,1000) in a loop
	
	; It is then divided by that number unit value found. The unit value is then divided by
	; 10 to reduce it back to 1. The loop restarts and the denary number is divided again.
	; e.g.
	; 123
	; 123/100 = 1.23 = 1
	; 100/10 = 10
	; 23/10 = 2.3 = 2
	; 10/10 = 1
	; 3/1 = 3 = 3
	; = 123

	; Numbers are converted into ASCII character bytes by adding 30h to
	; each number (1h+30h=31h aka 1 in ASCII).
	mov edx, dword [ebp+12]					; String pointer
	mov ecx, dword [edx]					; Get denary number

	mov eax, 0x01						; Put 1 unit value into eax
	mov ebx, 0x0A						; Put 10 inside ebx
	
	cmp ecx, 0x00						; First check if number is zero.
	jne .unitvalue_checkunit				; If not, run normal function
	
	mov cx, word [ebp+10]					; Get VGA character byte
	mov ah, cl						; Move to correct nibble
	mov byte [print_store], 0x30				; Zero in ascii
	mov esi, print_store					; location of printing byte
	call print_doprint					; print zero
	jmp .finished						; go to end function

	; First loop to find the unit value of the denary number.
	.unitvalue_checkunit:
		cmp eax, ecx					; Test if denary number is greater
		jl denary_code_print.unit_loop			; than unit number. If so, run loop
		jmp denary_code_print.checkunit_finished	; to multiply out unit number.

	.unit_loop:
		xor edx, edx					; Zero edx
		mul ebx						; Multiply unit value by 10
		
		jmp denary_code_print.unitvalue_checkunit	; Loop over to test unit value

	.checkunit_finished:
		xor edx, edx					; Zero edx
		div ebx						; Divide unit value by 10, fix it

		mov ebx, eax					; Move unit value to ebx
		mov eax, ecx					; Move denary value to eax

	.print_numbers:
		xor edx, edx					; Zero edx
		div ebx						; Divide denary number by unit value
		add eax, 0x30					; Add 30h to eax = ASCII character

		cmp byte [unit_value_1_switch], 0x01		; Test if already peformed div by 1.
		je denary_code_print.finished

		mov byte [print_store], al			; Move character into print store
		mov cx, word [ebp+10]				; Get character byte
		mov ah, cl					; Move into ah
		mov esi, print_store
		call print_doprint				; Print ascii character

		cmp ebx, 0x01					; If we are one, set switch
		jne denary_code_print.print_cont		; If not, continue with function
		mov byte [unit_value_1_switch], 0x01		; Place 1 inside 1 switch
		mov eax, edx					; Move remainder to eax
		
		jmp denary_code_print.print_numbers		; Restart second loop...

	.print_cont:
		mov ecx, edx					; Move remainder to ecx
		xor edx, edx					; Zero edx
		mov eax, ebx					; Move unit value to eax
		mov ebx, 0x0A					; 10
		div ebx						; Divide by 10, lower unit value

		mov ebx, eax					; Move unit value back to ebx
		mov eax, ecx					; Move denary value back to eax

		jmp denary_code_print.print_numbers		; Restart second loop...

	.finished:
		mov byte [unit_value_1_switch], 0x00		; Reset unit value switch
	
		pop edx						; Restore registers
		pop ecx
		pop ebx
		pop eax

		pop ebp						; Restore ebp

		ret 8						; Return to caller.

hex_code_print:
	; Hex numbers are added to 48
	; Hex letters are added to 55

	mov bx, word [ebp+10]					; VGA attribute byte
	mov esi, dword [ebp+12]					; String pointer
	mov ecx, esi						; Copy of string pointer
	sub ecx, 1						; Subtract 1 from copy of string pointer

	mov eax, dword [ebp+16]					; String length
	add esi, eax						; End of string pointer
	sub esi, 1						; Subtract 1 from end of string pointer

	hex_code_print_stringloop:
		cmp esi, ecx					; Test if finished
		je hex_code_print_finished			; Jump if finished

		lodsb						; Get byte from string
		sub esi, 2					; Subtract 2 from end of string pointer
		
		mov ah, al					; Copy byte
		mov dl, 0xF0					; Something to and with
		hex_code_print_nibbleloop:
			mov al, ah				; Fetch current byte from copy
			and al, dl				; zero necessary bits of byte

			cmp dl, 0xF0				; Test if anded high nibble of string byte
			jne hex_code_print_nibbleloop.continue
			shr al, 4				; Shift nibble to low nibble al

			.continue:
			cmp al, 0x0A				; Compare if letter
			jge hex_code_print_letters		; Print letters

		hex_code_print_numbers:
			add al, 0x30
			mov byte [hex_code_print_string], al

			push esi
			push eax

			mov esi, hex_code_print_string
			mov ah, bl
			call print_doprint

			pop eax
			pop esi

			shr dl, 4
			cmp dl, 0x00
			je hex_code_print_stringloop
			
			jmp hex_code_print_nibbleloop

		hex_code_print_letters:
			add al, 0x37
			mov byte [hex_code_print_string], al
			
			push esi
			push eax
			
			mov esi, hex_code_print_string
			mov ah, bl
			call print_doprint
			
			pop eax
			pop esi
			
			shr dl, 4
			cmp dl, 0x00
			je hex_code_print_stringloop
			
			jmp hex_code_print_nibbleloop
	
	hex_code_print_finished:
		pop edx						; Restore registers
		pop ecx
		pop ebx
		pop eax

		pop ebp						; Restore ebp

		ret 12						; Return to caller.

print_doprint:
	; Print function.
	; AH - contains the attribute byte for VGA graphics.
	; ESI - Contains the location of the string to be printed.

	; Offset Formulae = (((R - 1) * 80) * 2) + ((C - 1) * 2)
	; C - Column Number
	; R - Row Number

	push eax						; Save register contents to stack
	push ebx
	push ecx
	push edx
	push edi
	push esi

	cld							; Clear the direction.
	jmp print_makeoffset					; Setup print offset.
	print_loop:						; Printing loop. Moves characters into video memory.
		lodsb						; Move 1 byte from esi into al and inc esi
		cmp al, 0x0A					; Compare with line feed
		je print_lf					; Jump if line feed

		cmp al, 0x00					; Compare to null (printing complete).
		je print_finished				; Jump to finished printing routine

		stosw						; Move string into offset pointed to by es:edi
		cmp byte [print_column], 0x4F			; Are we at the end of the row? If yes, then the last
		je print_lf					; char entered was the last char for this row.

		mov al, byte [print_column]			; Change print_column
		add al, 0x01
		mov byte [print_column], al			; Save print_column

		jmp print_loop					; Restart the loop for the next char.

	print_finished:
		pop esi						; Restore registers.
		pop edi
		pop edx
		pop ecx
		pop ebx
		pop eax

		retn						; Return to caller.

	print_lf:						; Function to control Line Feeds (New lines).
		cmp byte [print_row], 0x19			; Is the print row on column 25? If so, we need to scroll all
		je print_scroll					; text up 1 line.
		mov cl, byte [print_row]			; Correct row for new line...
		add cl, 0x01
		mov byte [print_row], cl

		mov byte [print_column], 0x01			; Correct column for new line...
		jmp print_makeoffset				; Jump to here to correct the offset for the next character.

		print_scroll:
			push esi				; Save esi/edi, they will contain important data.
			push edi
			push ecx				; Save ecx, we need it as a counter.

			mov byte [print_column], 0x01		; Save new column number. Beginning of the row.

			mov ecx, (80 * 25)			; Number of bytes inside a VGA 80*25 resolution.
			mov esi, (0xB8000 + (80 * 2))		; Offset location for row 2.
			mov edi, 0xB8000			; Base of Text video memory.
			rep movsw				; Repeat move esi->edi ecx/2 times. (Move video graphics
								; up 1 line).
			pop ecx					; Restore ecx
			pop edi					; Restore esi/edi
			pop esi
			jmp print_makeoffset			; Jump to here to correct the offset for the next character.

	print_makeoffset:					; Function to create offsets for text memory.
								; Find row offset...
		push eax					; Save eax on the stack, it might contain characters.
		xor eax, eax
		mov al, byte [print_row]			; Load registers with row number for printing.
		sub al, 0x01					; Subtract 1, because computers start counting from 0.
		mov bl, 0x50					; Move 80 into ebx for multiply
		mul bl						; Multiply the row by 80. 80 characters per row.
		mov bx, 0x02					; Move 2 into ebx for multiply.
		mul bx						; Multiply the row by 2. 2 bytes per characters (VGA).
		shl edx, 16
		mov dx, ax
		mov ecx, edx					; eax still contains row offset. edx should contain all 0's

		xor eax, eax					; Find column offset...
		mov al, byte [print_column]			; Load register with the column number for printing.
		sub al, 0x01					; Subtract 1, because computers start counting from 0.
		mov bl, 0x02					; Move 2 into ebx for multiply.
		mul bl						; Multiply column number by 2. 2 bytes per character.

		add eax, ecx					; Total offset.
		mov edx, 0xB8000				; Base Address of Colour Emulation Framebuffer.
		add eax, edx					; Base text colour video memory.
		mov edi, eax					; edi now contains offset for next vga framebuffer char
		pop eax
		jmp print_loop					; Jump back into print loop for printing next character.

clear_screen:
	push eax						; Save registers
	push ebx
	push ecx
	push edx
	push edi

	mov byte [print_row], 0x01				; Re-start print row.
	mov byte [print_column], 0x01				; Re-start print column.

	mov edi, 0xB8000					; Set destination as base text video memory.
	mov ah, 0x0F						; Black background, White foreground, no blinking.
	mov al, 0x00						; Null character. We're blanking the screen
	mov ecx, (80 * 25)					; Size in characters (per 2 bytes) of text video memory
	rep stosw						; Move ax into each word of video memory to blank it.

	pop edi							; Restore registers
	pop edx
	pop ecx
	pop ebx
	pop eax

	retn							; Return to caller.

[SECTION .data]
print_row			db	0x01
print_column			db	0x01

[SECTION .bss]
print_store			RESB	2
unit_value_1_switch		RESB	1
binary_code_print_string	RESB	2
hex_code_print_string		RESB	2


;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: string.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: string.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

