;------------------------------------------------------------------------------------
; mmap_read.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.5 $
; ID: $Id: mmap_read.asm,v 1.5 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; memory map reader
;
; Handlers interpretation of the memory map provided by multiboot bootloader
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
; $Log: mmap_read.asm,v $
; Revision 1.5  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
 
%include "lib/mmap/include/mmap_read.h"

mmap_read:
	; Stack Contents
	; Old ebp ebp+0
	; Return Address ebp+4
	; Pointer to Structure ebp+8

	push ebp							; Save ebp
	mov ebp, esp

	push eax							; Save registers
	push ebx
	push ecx
	push edx

	mov ecx, dword [ebp+8]						; pointer to structure

	mov eax, dword [mmap_addr]					; mmap address
	mov ebx, dword [mmap_length]					; mmap length
	add ebx, eax							; mmap end address
	add eax, dword [ecx]						; Add offset to mmap base
		
	mmap_lookup:
		cmp ebx, eax						; Compare to end of mmap
		jg mmap_lookup.mmap_continue				; Error, not found kernel before
		jmp mmap_lookup.mmap_noavail_block			; mmap end.			
			
	.mmap_continue:
		mov edx, [eax+20]					; Get block type
		cmp edx, 0x01						; Compare to 1, available block
		je mmap_lookup.mmap_avail_block				; If 1, continue to test block

		mov edx, [eax]						; Get block length
		add eax, edx						; Add to block pointer
		add eax, 0x04
		jmp mmap_lookup						; Start loop over...
			
	.mmap_avail_block:
		mov edx, [eax+16]					; length high
		mov dword [ecx+16], edx
		
		mov edx, [eax+12]					; length low
		mov dword [ecx+12], edx
				
		mov edx, [eax+8]					; base high
		mov dword [ecx+8], edx
		
		mov edx, [eax+4]					; base low
		mov dword [ecx+4], edx
					
		mov edx, [eax]						; Get this block size
		add eax, edx						; Add to block pointer
		add eax, 0x04
		
		sub eax, dword [mmap_addr]				; Remove mmap base to get offset
		mov dword [ecx], eax
	
		mov word [ebp+10], 0x01					; Return successful
		
		jmp mmap_lookup.mmap_finished				; Jump to finish for return
		
	.mmap_noavail_block:
		mov word [ebp+10], 0x00					; Return false, no mmap block found
		
	.mmap_finished:
		pop edx							; Restore registers.
		pop ecx
		pop ebx
		pop eax

		pop ebp							; Restore ebp

		ret 2


;------------------------------------------------------------------------------------
; Version: $Revision: 1.5 $
; ID: $Id: mmap_read.asm,v 1.5 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: mmap_read.asm,v $
; Revision 1.5  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

