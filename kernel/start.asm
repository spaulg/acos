;------------------------------------------------------------------------------------
; start.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: start.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; start code
;
; Handlers absolute start code for kernel. and calls other functions to setup
; base environment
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
; $Log: start.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "include/start.h"
%include "include/multiboot.h"

multiboot_header:
align 4, db 0							; Align to dword boundary
	dd	MBOOT_MAGIC1					; Multiboot magic header
	dd	MBOOT_FLAGS					; Flags information
	dd	0 - (MBOOT_MAGIC1 + MBOOT_FLAGS)

_start:
start:
	; First blank screen from bootloader printing...
	mov edx, eax						; Save eax
	mov edi, 0xB8000					; Destination base video memory
	mov ah, CHAR_ATTRIB					; Black bg, White fg, no blink
	mov al, 0x00						; Null character
	mov ecx, (80 * 25)					; Size in characters of video memory
	rep stosw						; Blank it screen

	; Test multiboot loaded?
	cmp edx, MBOOT_MAGIC2					; Test multi-boot loaded, now in edx
	je start.mboot_loaded						; Jump if equal

	mov esi, badboot_msg					; Load badboot string loc into esi
	mov ah, CHAR_ATTRIB					; Load ah with ascii char code
	jmp error_print						; jump to error message printer

	.mboot_loaded:
		; Test for memory map...
		mov eax, dword [ebx]				; Load flags stored in memory
		mov ecx, eax					; Keep original copy flags in eax for later
		and ecx, FLAG_MMAP_BITS				; Zero all bits but bit 6

		cmp ecx, FLAG_MMAP_BITS				; If equal mem map has been included in boot info
		je start.mboot_mmap_found

		mov esi, badmmap_msg				; Load bad mmap string loc into esi
		mov ah, CHAR_ATTRIB				; Load ah with char attribute
		jmp error_print					; jump to error message printer

		.mboot_mmap_found:
			; Save mmap
			mov ecx, dword [ebx+44]			; Fetch mmap_length
			mov dword [mmap_length], ecx		; Save mmap_length

			mov ecx, dword [ebx+48]			; Fetch mmap_addr
			mov dword [mmap_addr], ecx		; Save mmap_addr
		
		; Test for memory information
		mov ecx, eax					; Get mboot flags
		and ecx, FLAG_MEMINFO_BITS			; Zero all but meminfo flags
		cmp ecx, FLAG_MEMINFO_BITS			; Test if meminfo bit set
		je start.mboot_meminfo_found			; Jump if set.

		mov esi, badmeminfo_msg			; mboot bad meminfo string
		mov ah, CHAR_ATTRIB				; Character attribute
		jmp error_print					; jump to error message printer

		.mboot_meminfo_found:
			mov ecx, dword [ebx+8]			; Get memory upper
  			add ecx, dword [ebx+4]			; Add memory lower

			mov ebx, eax				; Save mboot pointer
			mov eax, ecx				; setup multiply
			mov ecx, 0x400				; Multiply by 1024,000 to get
			mul ecx					; memory sizes in bytes.

			mov dword [mem_lower], eax		; Move memory upper
			mov dword [mem_upper], edx		; Move memory lower
		
			mov eax, ebx				; Restore mboot pointer

		; Test for boot modules...
		mov ecx, eax					; Copy flags
		and ecx, FLAG_MODULEINFO_BITS
		
		cmp ecx, FLAG_MODULEINFO_BITS			; Test if module information available
		jne start.mboot_module_not_found
		
		mov ecx, [ebx+20]				; Get mods count
		mov dword [mods_count], ecx			; Save mods count
		mov ecx, [ebx+24]				; Get mods address
		mov dword [mods_addr], ecx			; Save mods address
		
		.mboot_module_not_found:
		
		; Test for bootloader name...
		mov ecx, eax					; Copy flags
		and ecx, FLAG_BLNAME_BITS

		cmp ecx, FLAG_BLNAME_BITS
		jne start.mboot_blname_not_found

		mov ecx, dword [ebx+64]				; Move bootloader name into ecx
		mov dword [boot_loader_name], ecx		; Save bootloader name
		jmp start.mboot_kernel_details			; Jump to skip next section

		.mboot_blname_not_found:
			; Save 'UNKN' label into bootloader name var
			mov dword [boot_loader_name], UNKNOWN_BLNAME
		
		.mboot_kernel_details:
			; Find out kernel size
			lea edx, [Kernel_Base]
			mov dword [Kernel_Base], edx		; Save Kernel Base location

			lea eax, [Kernel_End]
			mov dword [Kernel_End], eax		; Save Kernel End location

			sub eax, edx				; Find kernel size and save
			mov dword [Kernel_Size], eax

		jmp setup_GDT					; Setup the gdt table

	gdt_setup_complete:
		call setup_IDT					; Setup the initial 32 intel reserved interrupts

		jmp kernel_main					; Jump to the kernel main function
		
		
	error_print:
		; Basic print function for use before jump to kernel_main for error messages
		; input
		; esi - pointer to ascii string
		; ah - character byte
		mov edi, 0xB8000				; Load colour print memory address into edi
		
		.error_print_printerror:
			lodsb					; Load al with first byte
			cmp al, 0x00				; Compare character to null, end of string
			je error_print.error_print_complete	; Jump if equal, finish printing

			stosw					; Copy letter + char attribute to print memory

			jmp error_print.error_print_printerror	; Loop over
	
		.error_print_complete:
			cli
			hlt					; Halt the machine


[SECTION .data]
badboot_msg		db	'AcOS: NOT MULTIBOOT BOOTED. CAN NOT CONTINUE WITHOUT MULTIBOOT BOOTLOADER.',0
badmmap_msg		db	'AcOS: MEMORY MAP NOT FOUND. CAN NOT CONTINUE WITHOUT MEMORY MAP.',0
badmeminfo_msg		db	'AcOS: MEMORY INFO NOT FOUND. CAN NOT CONTINUE WITHOUT MEMORY INFORMATION.',0

[SECTION .bss]
boot_loader_name	RESB	4

mmap_length		RESB	4
mmap_addr		RESB	4

mem_lower		RESB	4
mem_upper		RESB	4

Kernel_Size		RESB	4

mods_count		RESB	4
mods_addr		RESB	4
