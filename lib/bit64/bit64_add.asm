;------------------------------------------------------------------------------------
; bit64_add.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: bit64_add.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; 64bit addition
;
; 64bit software driven addition for 32bit processors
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
; $Log: bit64_add.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "lib/bit64/include/bit64_add.h"

bit64_add:
	; Stack contents - Input
	; Old ebp ebp+0
	; Return Address ebp+4
	; dw2 low ebp+8
	; dw2 high ebp+12
	; dw1 low ebp+16
	; dw1 high ebp+20
	
	; Stack Contents - Output
	; dw1 low
	; dw1 high
	
	push ebp						; Save bp register
	mov ebp, esp						; Current stack pointer value

	push eax						; Save registers
	push ebx
	push ecx
	push edx

	mov eax, dword [ebp+8]					; Get dw2 low
	mov dword [bit64_add_dw_low], eax
	
	mov eax, dword [ebp+12]					; Get dw2 high
	mov dword [bit64_add_dw_high], eax
	
	mov ecx, dword [ebp+16]					; Get dw1 low
	mov edx, dword [ebp+20]					; Get dw1 high
	
	mov eax, 0xFFFFFFFF					; Maxiumum value for 4 byte register
	sub eax, ecx						; Find out base address low left overs

	cmp eax, dword [bit64_add_dw_low]			; Compare to high page size, if smaller, fiddle it
	jl bit64_add.addpage_greater

	.addpage_smaller:
		; 64bit low values are smaller enough to be added together
		add ecx, dword [bit64_add_dw_low]		; Add low dword to ecx
		add edx, dword [bit64_add_dw_high]		; Add high dword to edx
		jmp bit64_add.finished

	.addpage_greater:
		; 64bit low values are too big, if they are added together they will overflow
		mov ebx, dword [bit64_add_dw_low]		; low dword variable
		sub ebx, eax
		mov ecx, ebx					; Update base address low
		
		add edx, 0x01					; Update base address high
		add edx, dword [bit64_add_dw_high]		; Add high dword variable to high register

	.finished:
		mov dword [ebp+20], edx				; Save new values to stack
		mov dword [ebp+16], ecx
		
		pop edx						; Restore registers
		pop ecx
		pop ebx
		pop eax

		pop ebp
		
		ret 8						; Return to caller... 

[SECTION .bss]
bit64_add_dw_low		RESB	4
bit64_add_dw_high		RESB	4


;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: bit64_add.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: bit64_add.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------
