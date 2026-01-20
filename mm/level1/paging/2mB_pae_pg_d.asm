;------------------------------------------------------------------------------------
; 2mB_pae_pg_d.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: 2mB_pae_pg_d.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; 2Mb PAE Page directory support
;
; 2Mb PAE Page directory support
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
; $Log: 2mB_pae_pg_d.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/paging/include/2mB_pae_pg_td.h"

new_2mB_PAE_directory:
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
	
	; Test page alignment
	mov eax, dword [ebp+8]						; Get page directory address
	mov edx, dword [ebp+12]
	mov ecx, 0x200000						; Divide by 2mB
	div ecx
	
	cmp ecx, 0x00							; Check alignment of page is to 2mb boundary
	je .address_not_sizealigned

	; Split page base address
	mov edx, eax							; Copy page address
	shr edx, 11							; Shift register 11 bits right to get top 4 address
									; bits
	; Setup options flag and setup address
	mov cx, word [ebp+20]						; Get page directory options
	and ecx, DIRECTORY_OPTIONS					; Zero non appropriate options
	shl eax, 21							; Shift all low base address left
	or eax, ecx							; Mix options with low base address
	
	mov ecx, dword [ebp+16]						; Get page directory setup address
	mov dword [ecx], eax						; Install page directory entry
	mov dword [ecx+8], edx
	
	mov word [ebp+20], 0x01						; Return successful
	
	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax
	
	pop ebp								; Restore ebp
	
	retn 12								; Return and remove 12 bytes from stack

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
; Version: $Revision: 1.2 $
; ID: $Id: 2mB_pae_pg_d.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: 2mB_pae_pg_d.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

