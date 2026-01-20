;------------------------------------------------------------------------------------
; pdbr_pg.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.4 $
; ID: $Id: pdbr_pg.asm,v 1.4 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; page directory base register support
;
; page directory base register support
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
; $Log: pdbr_pg.asm,v $
; Revision 1.4  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/paging/include/pdbr_pg.h"

new_PG_PDBR:
	; Function to setup pdbr and return it.
	; stack contents
	; ebp +0
	; return address +4
	; page directory base address +8 low word
	; page directory base address +12 high word
	; bdpr options +16
	
	; returns pdbr generated
		
	push ebp							; Save ebp
	mov ebp, esp
	
	push eax							; Restore registers
	push ebx
	push ecx
	push edx
	
	xor edx, edx
	mov eax, dword [ebp+8]						; Get page directory table base address
	mov ecx, 0x1000							; 4096 bytes (4kB) alignment check
	div ecx								; Get 20byte 4kB address
	
	cmp edx, 0x00							; Check for remainder, 4kb aligned
	jne .address_not_sizealigned
	
	shl eax, 12							; Move 20bits to high order dword
	
	mov bx, word [ebp+16]						; Get pdbr options
	shl ebx, 3							; Shift options 3 bits left
	and ebx, 0x18							; Zero all reserved bits
	or eax, ebx							; Combine page directory base address with options
	
	mov dword [ebp+14], eax						; Save back to stack
	
	mov ax, 0x01							; Successful pdbr generation
	mov word [ebp+12], ax
	             
	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax
	
	pop ebp								; Restore ebp
	
	retn 4								; Return to caller

.address_not_sizealigned:
	; Address provided is not page size aligned
	mov ax, 0x00							; Failed
	mov word [ebp+16], ax
	
	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax
	
	pop ebp								; Restore ebp
	
	retn 8								; Return to caller


;------------------------------------------------------------------------------------
; Version: $Revision: 1.4 $
; ID: $Id: pdbr_pg.asm,v 1.4 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: pdbr_pg.asm,v $
; Revision 1.4  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

