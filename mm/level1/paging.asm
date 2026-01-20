;------------------------------------------------------------------------------------
; paging.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.8 $
; ID: $Id: paging.asm,v 1.8 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Paging setup
;
; Paging setup and initialisation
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
; $Log: paging.asm,v $
; Revision 1.8  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/include/paging.h"
%include "lib/string/include/string_codes.h"

setup_paging:
	; Handles setting up of standard paging mechanisms and calling paging libraries
	; Standard paging uses basic 4kB pages. We must use a page directory, page table and a pdbr.
	push eax
	push ebx
	push ecx
	push edx
	
	; First, find some free memory for both the page tables and page directories.
	mov eax, 0x2000							; 4kB of page space is needed.
	push eax
	call paging_mem_alloc
	
	pop bx
	
	cmp bx, 0x00
	jne .page_space_available
	
	lea eax, [page_space_unavail_msg]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print
	hlt
	
.page_space_available:
	; Page space can be allocated.
	; setup the variables
	pop edx
	pop ecx
	pop ebx
	pop eax
	
	retn

setup_pse:
	retn
	; Handles setting up of pse mechanisms and calling paging libraries

setup_pae:
	retn
	; Handles setting up of pae mechanisms and calling paging libraries


paging_mem_alloc:
	; Function to check spanning of multiple objects.
	; Function makes use of recursive calling of block_span
	; Stack contents
	; ebp +0
	; return address +4
	; memory length requirements +8
	
	push ebp							; Save ebp register
	mov ebp, esp
		
	push eax							; Save registers
	push ebx
	push ecx
	push edx
	
.paging_mem_alloc_loop:
	lea eax, [MmapBlockStruct]
	push eax

	call mmap_read
	pop bx
	
	cmp bx, 0x01
	je .block_span_check
	jmp .paging_mem_alloc_failed
	
	.block_span_check:
		; load first mmap block details into registers
		mov eax, dword [MmapBlockStruct+4]			; mmap block base
		mov ebx, eax
		add ebx, dword [MmapBlockStruct+12]			; mmap block end
	
	.mmap_block_span_check:
		; free block found. Check object overlap
		push ebx						; block end
		push eax						; block base

		mov eax, dword [mmap_addr]
		mov ebx, eax
		add ebx, dword [mmap_length]
		push ebx						; object end
		push eax						; object base

		call block_span
		
		; check range is available				; Check range 1 is available
		cmp dword [RangeStruct+4], 0x00
		jne .mmap_block_span_check_check_range2
		
		cmp byte [RangeStackCount], 0x00
		jne .mmap_block_span_check_get_range2offstack
		
		jmp .paging_mem_alloc_loop				; Get new mmap block from mmap
		
	.mmap_block_span_check_get_range2offstack
		pop eax							; Get range 2 details to use from stack
		pop ebx

		sub byte [RangeStackCount], 0x01			; Decrement range stack count
		
		jmp .mmap_block_span_check

	.mmap_block_span_check_check_range2:
		cmp dword [RangeStruct+12], 0x00
		je .kernel_block_span_check				; Check availability of range 2
		
		mov eax, dword [RangeStruct+12]				; Save range 2 details
		push eax
		mov eax, dword [RangeStruct+8]
		push eax
		
		add byte [RangeStackCount], 0x01			; Increment range stack counter
		
	.kernel_block_span_check:
		; Check spanning of kernel
  		mov eax, dword [RangeStruct+4]				; block details
		push eax
		mov eax, dword [RangeStruct]
		push eax
		
		mov eax, dword [Kernel_End]				; kernel details
		push eax
		mov eax, dword [Kernel_Base]
		push eax
		
		call block_span						; Check spanning
		
		cmp dword [RangeStruct+4], 0x00         		; Check range exists
		jne .kernel_block_span_check_check_range2
		
		cmp byte [RangeStackCount], 0x00
		jne .kernel_span_check_get_range2offstack
		
		jmp .paging_mem_alloc_loop				; Get new mmap block from mmap
		
	.kernel_span_check_get_range2offstack:
		pop eax							; Get range 2 details from stack and loop over
		pop ebx
		
		sub byte [RangeStackCount], 0x01			; Reduce range stack count

		jmp .mmap_block_span_check				; Go back to check mmap of range 2 details
				
	.kernel_block_span_check_check_range2:
		cmp dword [RangeStruct+12], 0x00			; Check range 2 in blockstruct exists.
		je .modtable_block_span_check
		
		mov eax, dword [RangeStruct+12]				; Save range 2 details to stack
		push eax
		mov eax, dword [RangeStruct+8]
		push eax
		
		add byte [RangeStackCount], 0x01			; Increment range stack counter
		
	.modtable_block_span_check:
		cmp dword [mods_count], 0x00				; Test if any modules loaded
		jne .modtable_block_span_check_continue
		jmp .paging_mem_alloc_checkblocksize		
		
	.modtable_block_span_check_continue:
		; Check spanning of modules table
		mov eax, dword [RangeStruct+4]				; Save block details to stack
		push eax
		mov eax, dword [RangeStruct]
		push eax
		
		mov eax, dword [mods_count]				; mods table end address
		mov ecx, 16
		mul ecx
		add eax, dword [mods_addr]
		push eax
		
		mov eax, dword [mods_addr]				; mods table base address
		push eax
		
		call block_span						; Check block spanning
		
		cmp dword [RangeStruct+4], 0x00
		jne .modtable_block_span_check_check_range2
		
		cmp byte [RangeStackCount], 0x00
		jne .modtable_block_span_check_get_range2offstack
		
		jmp .paging_mem_alloc_loop				; Get new mmap block from mmap
		
	.modtable_block_span_check_get_range2offstack:
		pop eax							; Get range 2 details
		pop ebx
		
		sub byte [RangeStackCount], 0x01			; Reduce range stack count
		
		jmp .mmap_block_span_check
		
	.modtable_block_span_check_check_range2:
		cmp dword [RangeStruct+12], 0x00			; Check range 2 in blockstruct exists.
		je .module_block_span_check
		
		mov eax, dword [RangeStruct+12]				; Save range 2 details to stack
		push eax
		mov eax, dword [RangeStruct+8]
		push eax
		
		add byte [RangeStackCount], 0x01			; Increment range stack counter
		
	.module_block_span_check:
		mov eax, dword [mods_count]
		cmp eax, dword [ModsCheckedCounter]
		jg .module_block_span_check_docheck
		
		mov dword [ModsCheckedCounter], 0x00			; Reset module counter
		jmp .paging_mem_alloc_checkblocksize
		
		.module_block_span_check_docheck:
			; Check module
			mov eax, dword [RangeStruct+4]			; block details
			push eax
			mov eax, dword [RangeStruct]
			push eax
			
			mov eax, dword [ModsCheckedCounter]		; Module end address
			mov ecx, 16
			mul ecx
			add eax, dword [mods_addr]			; Module base address
			
			mov ebx, dword [eax+4]
			push ebx
			mov ebx, dword [eax]
			push ebx
			
			call block_span					; Check block span
			
			cmp dword [RangeStruct+4], 0x00
			jne .module_block_span_check_docheck_checkrange2
			
			cmp byte [RangeStackCount], 0x00
			jne .module_block_span_check_docheck_get_range2offstack
			
			mov dword [ModsCheckedCounter], 0x00		; Reset module counter
			jmp .paging_mem_alloc_loop			; Get new mmap block from mmap
			
		.module_block_span_check_docheck_get_range2offstack:
			pop eax						; Get range 2 off stack
			pop ebx
			
			sub byte [RangeStackCount], 0x01		; Decrement range stack counter
			mov dword [ModsCheckedCounter], 0x00		; Reset module counter
			
			jmp .mmap_block_span_check
			
		.module_block_span_check_docheck_checkrange2:
			cmp dword [RangeStruct+12], 0x00
			je .module_block_span_check_docheck_finished
			
			mov eax, dword [RangeStruct+12]			; Save range 2 details
			push eax
			mov eax, dword [RangeStruct+8]
			push eax
			
			add byte [RangeStackCount], 0x01		; Increment range stack counter
			
		.module_block_span_check_docheck_finished:
			add dword [ModsCheckedCounter], 0x01		; Increment counter
			jmp .module_block_span_check			; Restart modules check loop
			
.paging_mem_alloc_checkblocksize:
	; Check if range left from spanning checks and reductions is big enough to meet
	; space requirements.
	mov eax, dword [RangeStruct]					; Get range length
	cmp eax, 0x00
	jne .paging_mem_alloc_checkblocksize_nonzero
	
	add eax, 0x1000							; Add 4096 bytes to base address if 0.
	
	cmp eax, dword [RangeStruct+4]					; Check base is not >= end
	jge .paging_mem_alloc_checkblocksize_failed
	
.paging_mem_alloc_checkblocksize_nonzero:	
	mov ebx, dword [RangeStruct+4]
	sub ebx, eax
	
	mov eax, dword [ebp+8]
	
	cmp ebx, eax							; Compare to memory requirements
	jl .paging_mem_alloc_checkblocksize_failed
	jmp .paging_mem_alloc_checkblocksize_success
	
.paging_mem_alloc_checkblocksize_failed:
	; Block is not big enough.
	xor ax, ax
	mov al, byte [RangeStackCount]
	cmp ax, 0x00
	jne .paging_mem_alloc_get_range2offstack
	
	jmp .paging_mem_alloc_loop					; Get new mmap block
		
.paging_mem_alloc_get_range2offstack:
	pop eax								; Get range 2 details from stack
	pop ebx
	
	sub byte [RangeStackCount], 0x01				; Decrement range stack counter
	jmp .mmap_block_span_check
		
.paging_mem_alloc_checkblocksize_success:
	mov eax, dword [RangeStruct]					; Get range base address
	cmp eax, 0x00
	jne .paging_mem_alloc_checkblocksize_success_nonzero
	
	add eax, 0x1000							; Add 4096 bytes to zero offset
	
.paging_mem_alloc_checkblocksize_success_nonzero:
	mov dword [PagingMemAllocMemory], eax				; Save range base address
	
	add eax, dword [ebp+8]						; Add requested memory to base address
	mov dword [PagingMemAllocMemory+4], eax				; Save range end address
	
	xor eax, eax							; Zero eax
	mov al, byte [RangeStackCount]					; Get range stack counter
	mov ecx, 0x02							; 8 bytes per range details on stack.
									; Use 2 to take off 4 bytes per pop
	mul ecx								; bytes of data on stack
			
.paging_mem_alloc_stackcleanup_loop:
	cmp eax, 0x00
	je .paging_mem_alloc_stackcleanup_complete			; Loop over to remove more content
	
	pop edx								; Remove 4 bytes from stack
	sub eax, 0x01							; Decrement stack junk counter by 1
	jmp .paging_mem_alloc_stackcleanup_loop
		
.paging_mem_alloc_stackcleanup_complete:		
	mov byte [RangeStackCount], 0x00
	mov word [ebp+10], 0x01						; Return 1. block found
	
	jmp .paging_mem_alloc_finished

.paging_mem_alloc_failed:
	; failed to find a free block
	mov word [ebp+10], 0x00	
	
.paging_mem_alloc_finished:
	pop edx								; Restore registers
	pop ecx
	pop ebx
	pop eax
	
	pop ebp								; Restore ebp
	
	ret 2								; Remove half of memory requirements from stack
	
	
	
block_span:
	; Function to check the actual spanning of blocks and objects and split if necessary
	; Stack contents
	; ebp +0
	; return address +4
	; object base +8
	; object end +12
	; block base +16
	; block end +20

	push ebp						; Save ebp
	mov ebp, esp

	push eax						; Save registers
	push ebx
	push ecx
	push edx

	mov eax, dword [ebp+8]					; object base
	mov ebx, dword [ebp+12]                                 ; object end
	mov ecx, dword [ebp+16]					; block base
	mov edx, dword [ebp+20]					; block end
	
	; if (blockend >= objectbase + ...)
	cmp edx, eax						; block end >= object base
	jge .blockend_ge_objbase				; block end greater than or equal object base
	jmp .blockend_nge_objbase				; block end not greater than or equal object base

.blockend_ge_objbase:
	; if (...blockbase < object end)
	cmp ecx, ebx						; block base <= object end
	jl .blockbase_l_objend					; block end less than object end
	jmp .blockend_nge_objbase				; block end not less than object end

	.blockbase_l_objend:
		; if (blockbase < objectbase)
		cmp ecx, eax					; block base < object base
		jl .blockbase_l_objbase				; block base less than object base
		jmp .blockbase_nl_objbase


		.blockbase_l_objbase:
			; if (blockend > objectend)
			cmp edx, ebx
			jg .blockend_g_objend

				mov dword [RangeStruct], ecx	; Save range 1 details
				sub eax, 0x01
				mov dword [RangeStruct+4], eax

				mov dword [RangeStruct+8], 0x00	; Blank range 2 details
				mov dword [RangeStruct+12], 0x00

				jmp .block_span_finished	; Jump to finish

			.blockend_g_objend:
				mov dword [RangeStruct], ecx	; Save range 1 details
				sub eax, 0x01
				mov dword [RangeStruct+4], eax
				add ebx, 0x01			; Save range 2 details
				mov dword [RangeStruct+8], ebx
				mov dword [RangeStruct+12], edx

				jmp .block_span_finished	; Jump to finish

	.blockbase_nl_objbase:
		; else
			; if (objectend > block end)
			cmp ebx, edx
			jge .objectend_ge_blockend

				add ebx, 0x01			; Save range 1 details
				mov dword [RangeStruct], ebx
				mov dword [RangeStruct+4], edx
				mov dword [RangeStruct+8], 0x00
				mov dword [RangeStruct+12], 0x00
				
				jmp .block_span_finished

			.objectend_ge_blockend:
				mov dword [RangeStruct], 0x00	; No range available
				mov dword [RangeStruct+4], 0x00
				mov dword [RangeStruct+8], 0x00
				mov dword [RangeStruct+12], 0x00

				jmp .block_span_finished	; Jump to finish

.blockend_nge_objbase:
	; Block does not span object
	mov dword [RangeStruct], ecx				; Save range 1 details
	mov dword [RangeStruct+4], edx
	mov dword [RangeStruct+8], 0x00				; Blank range 2 details
	mov dword [RangeStruct+12], 0x00


.block_span_finished:
        ; Check if the ranges have identical base and end addresses. If so, force them null.
	; Check range 1
	mov eax, dword [RangeStruct]
	mov ebx, dword [RangeStruct+4]
	cmp eax, ebx
	jne .block_span_r1_notidentical
	
	; Clear range 1
	xor eax, eax
	mov dword [RangeStruct], eax
	mov dword [RangeStruct+4], eax
	
	.block_span_r1_notidentical:
	; Check range 2
	mov eax, dword [RangeStruct+8]
	mov ebx, dword [RangeStruct+12]
	cmp eax, ebx
	jne .block_span_r2_notidentical
	
	; Clear range 2
	xor eax, eax
	mov dword [RangeStruct+8], eax
	mov dword [RangeStruct+12], eax
	
	.block_span_r2_notidentical:
	; Finished
	pop edx							; Restore registers
	pop ecx
	pop ebx
	pop eax

	pop ebp							; Restore ebp

	retn 16							; Remove all stack contents added
		
[SECTION .data]
page_space_unavail_msg	db		'Insufficient space is available for page tables',0
page_space_avail_msg	db		'Page space allocated successfully',0
			
[SECTION .bss]
MmapBlockStruct		RESB		20				; Stores memory range details from mmap_read
RangeStackCount		RESB		1				; Counts how many range 2 details are push to stack
ModsCheckedCounter	RESB		4				; Counter for checked module objects

PagingMemAllocMemory	RESB		8				; Stores found memory range for paging memory

RangeStruct		RESB		4				; Range 1 base
			RESB		4				; Range 1 end
			RESB		4				; Range 2 base
			RESB		4				; Range 2 end


;------------------------------------------------------------------------------------
; Version: $Revision: 1.8 $
; ID: $Id: paging.asm,v 1.8 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: paging.asm,v $
; Revision 1.8  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

