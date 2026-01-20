;------------------------------------------------------------------------------------
; 4mB_pg_d.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: 4mB_pg_d.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; 4mB page directory support
;
; 4mB page directory support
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
; $Log: 4mB_pg_d.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/paging/include/4mB_pg_d.h"

new_4mB_PG_directory:
	; create new page directory for 4mB pages based on input
	; Stack contents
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

	xor edx, edx
	mov eax, dword [ebp+8]						; Get page base address
	mov ecx, 0x400000						; 4mB
	div ecx								; Get 20byte page address
	
	cmp edx, 0x00							; Test if page is page size aligned
	je .address_not_sizealigned
	
	shl eax, 22							; Shift 10bit address furthest left
	mov bx, word [ebp+20]						; Get page option bits
	and ebx, 0x109F							; Zero all reserved bits
	or eax, ebx							; Join page address with options bits

	mov ecx, dword [ebp+16]						; Get page directory setup address
	mov dword [ecx], eax						; Move new page into base directory
	
	mov ax, 0x01							; Return successful
	mov word [ebp+20], ax

	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax

	pop ebp								; Restore ebp

	retn 12								; Return to caller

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
; Version: $Revision: 1.3 $
; ID: $Id: 4mB_pg_d.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: 4mB_pg_d.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

