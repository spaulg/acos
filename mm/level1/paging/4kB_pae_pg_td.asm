;------------------------------------------------------------------------------------
; 4kB_pae_pg_td.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: 4kB_pae_pg_td.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; 4Kb pae page table/directory support
;
; 4Kb pae page table/directory support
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
; $Log: 4kB_pae_pg_td.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/paging/include/4kB_pae_pg_td.h"

new_pae_PG_table:
	; Create new page directory/table based on input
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
	
	jmp new_pae_PG_continue

new_pae_PG_directory:
	; Create new page directory/table based on input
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

new_pae_PG_continue:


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
; ID: $Id: 4kB_pae_pg_td.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: 4kB_pae_pg_td.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------
