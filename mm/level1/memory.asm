;------------------------------------------------------------------------------------
; memory.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.4 $
; ID: $Id: memory.asm,v 1.4 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Memory manager setup
;
; Memory manager setup and initialisation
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
; $Log: memory.asm,v $
; Revision 1.4  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "mm/level1/include/memory.h"
%include "lib/string/include/string_codes.h"

memory:
	push eax
	push ebx
	push ecx
	push edx
	
	; Enable paging
	lea eax, [MmapBlockStruct] 					; Get Mmap block struct pointer for mmap_read

	.GetLastMmapBlock:
		push eax						; Push mmap block struct pointer to stack
		call mmap_read                                          ; Call mmap_read to get mmap block
	
		pop bx							; Get mmap_read result
		cmp bx, 0x00						; Test result for 0
		jne memory.GetLastMmapBlock				; If not 0, then loop over to get next block
	
	.SetPagingOptions2:
		; Mmap block struct now contains last mmap block
		mov eax, dword [MmapBlockStruct+12]			; Get length low
		push eax						; Push to stack
		mov eax, dword [MmapBlockStruct+16]			; Get length high
		push eax						; Push to stack
		mov eax, dword [MmapBlockStruct+4]			; Get base low
		push eax						; Push to stack
		mov eax, dword [MmapBlockStruct+8]			; Get base high
		push eax						; Push to stack

		call bit64_add						; Add two 64bit numbers
		pop eax							; Get high order 64bit end address
		pop edx							; Remove low order 64bit end address

		cmp eax, 0x00						; Check high order dword for content
		je .SetPagingOptions3					; No extended ram greater than 4gb found
		
		cmp byte [cpuid_std_feat_06], 0x01			; Test for pae support
		jne .SetPagingOptions3
		
		; Use pae with 4kB/2mB pages for page sized buddy system
		mov dword [HighPageSize], PAE_HIGHPAGESIZE		; 2mB high large pages size
		mov byte [PagingMode], 0x02				; Set use for pae
		
		call setup_pae						; Setup pae paging                             
		jmp .SetPagingOptionsFinished				; Jump to finished
		
	.SetPagingOptions3:
		cmp byte [cpuid_std_feat_03], 0x01			; Test for pse support
		jne .SetPagingOptions4
		
		; Use pse with 4kB/4mB pages for page sized buddy system
		mov dword [HighPageSize], PSE_HIGHPAGESIZE		; 4mB high large pages size
		mov byte [PagingMode], 0x03				; Set use for pse
		
		call setup_pse						; Setup pse paging
		jmp .SetPagingOptionsFinished				; Jump to finished
	
	.SetPagingOptions4:
		; using standard paging mechanisms
		mov byte [PagingMode], 0x04				; Set use for standard paging

		call setup_paging					; Setup standard paging
		
	.SetPagingOptionsFinished:
		; paging is setup
		
		pop edx
		pop ecx
		pop ebx
		pop eax
		retn

[SECTION .data]
LowPageSize		dw		HIGH_PAGE_SIZE			; 16+ small page sizes

[SECTION .bss]
MmapBlockStruct		RESB		20
HighPageSize		RESB		4                               ; 16+ large page sizes
PagingMode		RESB		1				; Control of paging mode.
									; See documentation...

;------------------------------------------------------------------------------------
; Version: $Revision: 1.4 $
; ID: $Id: memory.asm,v 1.4 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: memory.asm,v $
; Revision 1.4  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

