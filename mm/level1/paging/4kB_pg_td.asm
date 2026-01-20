;------------------------------------------------------------------------------------
; 4kB_pg_td.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.5 $
; ID: $Id: 4kB_pg_td.asm,v 1.5 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; 4Kb page table/directory support
;
; 4Kb page table/directory support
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
; $Log: 4kB_pg_td.asm,v $
; Revision 1.5  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/paging/include/4kB_pg_td.h"

new_4kB_PG_directory:
	; Create new page directory based on input
	; stack contents
	; ebp +0
	; return address +4
 	; page table physical (linear) address +8 low word
	; page table physical (linear) address +12 high word
	; page directory setup address +16
	; page directory options +20

	push ebp							; Save ebp
	mov ebp, esp

	push eax							; Save registers
	push ebx
	push ecx
	push edx
	
	mov bx, word [ebp+20]						; Get page table options
	and ebx, PG_DIRECTORY_OPTIONS					; Zero non appropriate options bits
	
	jmp new_4kB_PG_table.new_4kB_PG_continue			; Jump to continue point

new_4kB_PG_table:
	; Create new page table based on input
	; stack contents
	; ebp +0
	; return address +4
 	; page physical (linear) address +8 low word
	; page physical (linear) address +12 high word
	; page directory setup address +16
	; page directory options +20

	push ebp							; Save ebp
	mov ebp, esp

	push eax							; Save registers
	push ebx
	push ecx
	push edx
	
	mov bx, word [ebp+20]						; Get page table options
	and ebx, PG_TABLE_OPTIONS					; Zero non appropriate options bits
	
.new_4kB_PG_continue:
	xor edx, edx							; Zero edx
	mov eax, dword [ebp+8]						; Get address
	mov ecx, 0x1000							; 4096 bytes (4kB page size)
	div ecx								; Get 20byte 4kB aligned address
	
	cmp edx, 0x00							; Check address is page size aligned
	je .address_not_sizealigned
	
	shl eax, 12							; Shift address to furthest right
	or eax, ebx							; Mix the options with the address
	mov ecx, dword [ebp+16]						; Get storage address
	mov dword [ecx], eax						; Save new entry to memory
	
	mov ax, 0x01							; Return successful
	mov word [ebp+20], ax
	
	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax

	pop ebp								; Restore ebp

	retn 12

.address_not_sizealigned:
	; Address provided is not page size aligned
	mov ax, 0x00							; Failed
	mov word [ebp+20], ax
	
	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax
	
	pop ebp								; Restore ebp
	
	retn 12								; Return to caller


;------------------------------------------------------------------------------------
; Version: $Revision: 1.5 $
; ID: $Id: 4kB_pg_td.asm,v 1.5 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: 4kB_pg_td.asm,v $
; Revision 1.5  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

