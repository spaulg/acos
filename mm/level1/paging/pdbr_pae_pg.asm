;------------------------------------------------------------------------------------
; pdbr_pae_pg.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: pdbr_pae_pg.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; pae page directory base register support
;
; pae page directory base register support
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
; $Log: pdbr_pae_pg.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/paging/include/pdbr_pae_pg.h"

new_PAE_PDBR:
	; Function to setup pdbr in pae mode and return it.
	; Stack contents
	; ebp +0
	; return address +4
	; page directory base address +8
	; pdbr options +12
	
	; returns pdbr generated
	
	push ebp							; Save ebp
	mov ebp, esp
	
	push eax							; Save registers
	push ebx
	
	mov eax, dword [ebp+8]						; Get page directory pointer table base address
	shl eax, 5							; Shift page directory pointer table base address 5 bits left
	
	mov bx, word [ebp+12]						; Get pdbr options
	shl bx, 3							; Shift options to correct position
	and ebx, 0x18							; Zero all reserved bits
	or eax, ebx							; Combine base address with options
	mov dword [ebp+10], eax						; Save pdbr to stack for return
	
	pop ebx								; Restore registers
	pop eax
	
	pop ebp								; Restore ebp
	
	retn 2								; Return to caller

;------------------------------------------------------------------------------------
; Version: $Revision: 1.3 $
; ID: $Id: pdbr_pae_pg.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: pdbr_pae_pg.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

