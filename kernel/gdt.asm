;------------------------------------------------------------------------------------
; gdt.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: gdt.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; global descriptor setup
;
; GDT setup code and initialisation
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
; $Log: gdt.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "include/gdt.h"

setup_GDT:
	; Load dummy descriptor into gdt
	mov eax, 8						; gdt offset counter

	; Load level 0 code segment into gdt
	mov dword [gdt+eax], LEVEL0_CODE_DWORD1
	mov dword [gdt+eax+4], LEVEL0_CODE_DWORD2
	add eax, 8

	; Load level 0 data segment into gdt
	mov dword [gdt+eax], LEVEL0_DATA_DWORD1
	mov dword [gdt+eax+4], LEVEL0_DATA_DWORD2
	add eax, 8

	; Load level 1 code segment into gdt
	mov dword [gdt+eax], LEVEL1_CODE_DWORD1
	mov dword [gdt+eax+4], LEVEL1_CODE_DWORD2
	add eax, 8

	; Load level 1 data segment into gdt
	mov dword [gdt+eax], LEVEL1_DATA_DWORD1
	mov dword [gdt+eax+4], LEVEL1_DATA_DWORD2
	add eax, 8

	; Load level 2 code segment into gdt
	mov dword [gdt+eax], LEVEL2_CODE_DWORD1
	mov dword [gdt+eax+4], LEVEL2_CODE_DWORD2
	add eax, 8

	; Load level 2 data segment into gdt
	mov dword [gdt+eax], LEVEL2_DATA_DWORD1
	mov dword [gdt+eax+4], LEVEL2_DATA_DWORD2
	add eax, 8

	; Load level 3 code segment into gdt
	mov dword [gdt+eax], LEVEL3_CODE_DWORD1
	mov dword [gdt+eax+4], LEVEL3_CODE_DWORD2
	add eax, 8

	; Load level 3 data segment into gdt
	mov dword [gdt+eax], LEVEL3_DATA_DWORD1
	mov dword [gdt+eax+4], LEVEL3_DATA_DWORD2
	add eax, 8
	
	; Stack 1
	; doubleword 1
	mov word [kernel_stack_ss], ax
	lea ebx, [kernel_stack]
	mov dx, bx
	shl edx, 16
	mov ecx, K_STACK_LIMIT_G
	mov dx, cx
	mov dword [gdt+eax], edx

	; doubleword 2
	shr ebx, 16
	mov dh, bh
	shr ecx, 16
	and cl, 0x0F
	or cl, K_STACK_ACCESS
	mov dl, cl
	shl edx, 16
	mov dh, K_STACK_TYPE
	mov dl, bl
	mov dword [gdt+eax+4], edx
	add eax, 8

	; Setup GDTR
	lea ebx, [gdt]
	mov dword [gdtr_base], ebx
	lgdt [gdt_pntr]

	mov bx, LEVEL0_DATA_SELECT
	mov ds, bx
	mov es, bx
	mov fs, bx
	mov gs, bx

	mov bx, word [kernel_stack_ss]
	mov ss, bx
	mov esp, K_STACK_LIMIT

	jmp LEVEL0_CODE_SELECT:set_cs

	set_cs:
		; Setup index store with all gdt indexs' available from gdt
		; ax contains gdt limit
		xor ebx, ebx					; Index offset, zero

		index_store_loop:
			mov word [index_store+ebx], ax		; Save index to index store
			add eax, 8				; Update gdt limit
			add bx, 2				; Update index limit
			cmp eax, GDT_SIZE			; Limit same as gdt size
			jne index_store_loop			; Loop over

			mov word [index_limit], bx

		jmp gdt_setup_complete				; Jump back to start.asm

[SECTION .data]
align 4, db 0
gdt_pntr:
	gdtr_limit	dw	GDTR_LIMIT
	gdtr_base	dd	0x00000000

[SECTION .bss]
align 4,			RESB	1
gdt				RESB	GDT_SIZE

align 4,			RESB	1
kernel_stack			RESB	K_STACK_LIMIT
kernel_stack_ss			RESB	2

index_store			RESB	INDEX_STORE
index_limit			RESB	2

;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: gdt.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: gdt.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

