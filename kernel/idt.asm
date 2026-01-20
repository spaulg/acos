;------------------------------------------------------------------------------------
; idt.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: idt.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Interupt descriptor table setup
;
; IDT setup and initialisation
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
; $Log: idt.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "include/idt.h"
%include "include/gdt.h"

setup_IDT:
	xor eax, eax						; Zero eax
	mov dx, LEVEL0_CODE_SELECT				; Fetch data selector
	shl edx, 16						; Move data selector into high word edx

	; Setup int_00
	lea ebx, [int_00]					; Find int_00 base address
	mov dx, bx						; Move low word base into dx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_01
	lea ebx, [int_01]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_02
	lea ebx, [int_02]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_03
	lea ebx, [int_03]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_04
	lea ebx, [int_04]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_05
	lea ebx, [int_05]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_06
	lea ebx, [int_06]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_07
	lea ebx, [int_07]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_08
	lea ebx, [int_08]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_09
	lea ebx, [int_09]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_10
	lea ebx, [int_10]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_11
	lea ebx, [int_11]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_12
	lea ebx, [int_12]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_13
	lea ebx, [int_13]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_14
	lea ebx, [int_14]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_15
	lea ebx, [int_15]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_16
	lea ebx, [int_16]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_17
	lea ebx, [int_17]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_18
	lea ebx, [int_18]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_19
	lea ebx, [int_19]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_20
	lea ebx, [int_20]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_21
	lea ebx, [int_21]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_22
	lea ebx, [int_22]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_23
	lea ebx, [int_23]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_24
	lea ebx, [int_24]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_25
	lea ebx, [int_25]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_26
	lea ebx, [int_26]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_27
	lea ebx, [int_27]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_28
	lea ebx, [int_28]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_29
	lea ebx, [int_29]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_30
	lea ebx, [int_30]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup int_31
	lea ebx, [int_31]
	mov dx, bx
	mov dword [idt+eax], edx

	shr ebx, 16
	mov cx, bx
	shl ecx, 16
	mov cx, INTGATE
	mov dword [idt+eax+4], ecx
	add eax, 8

	; Setup IDTR
	sub ax, 1
	mov word [idt_limit], ax
	lea ebx, [idt]
	mov dword [idt_base], ebx
	lidt [idt_pntr]

	retn
	

[SECTION .data]
align 4, db 0
idt_pntr:
	idt_limit	dw	0x0000
	idt_base	dd	0x00000000

int_label		db	'Interrupt: ',0

int_00_label	db	'00',0
int_01_label	db	'01',0
int_02_label	db	'02',0
int_03_label	db	'03',0
int_04_label	db	'04',0
int_05_label	db	'05',0
int_06_label	db	'06',0
int_07_label	db	'07',0
int_08_label	db	'08',0
int_09_label	db	'09',0
int_10_label	db	'10',0
int_11_label	db	'11',0
int_12_label	db	'12',0
int_13_label	db	'13',0
int_14_label	db	'14',0
int_15_label	db	'15',0
int_16_label	db	'16',0
int_17_label	db	'17',0
int_18_label	db	'18',0
int_19_label	db	'19',0
int_20_label	db	'20',0
int_21_label	db	'21',0
int_22_label	db	'22',0
int_23_label	db	'23',0
int_24_label	db	'24',0
int_25_label	db	'25',0
int_26_label	db	'26',0
int_27_label	db	'27',0
int_28_label	db	'28',0
int_29_label	db	'29',0
int_30_label	db	'30',0
int_31_label	db	'31',0

int_name_00	db	'Divide Error Exception',0
int_name_01	db	'Debug Exception',0
int_name_02	db	'NMI Interrupt',0
int_name_03	db	'Breakpoint Exception',0
int_name_04	db	'Overflow Exception',0
int_name_05	db	'BOUND Range Exceeded Exception',0
int_name_06	db	'Invalid Opcode Exception',0
int_name_07	db	'Device Not Available Exception',0
int_name_08	db	'Double Fault Exception',0
int_name_09	db	'Coprocessor Segment Overrun',0
int_name_10	db	'Invalid TSS Exception',0
int_name_11	db	'Segment Not Present',0
int_name_12	db	'Stack Fault Exception',0
int_name_13	db	'General Protection Exception',0
int_name_14	db	'Page Fault Exception',0
int_name_15	db	'Reserved Intel Exception',0
int_name_16	db	'x87 FPU Floating-Point Error',0
int_name_17	db	'Alignment Check Exception',0
int_name_18	db	'Machine-Check Exception',0
int_name_19	db	'SIMD Floating-Point Exception',0
int_name_20	db	'Reserved Intel Exception',0
int_name_21	db	'Reserved Intel Exception',0
int_name_22	db	'Reserved Intel Exception',0
int_name_23	db	'Reserved Intel Exception',0
int_name_24	db	'Reserved Intel Exception',0
int_name_25	db	'Reserved Intel Exception',0
int_name_26	db	'Reserved Intel Exception',0
int_name_27	db	'Reserved Intel Exception',0
int_name_28	db	'Reserved Intel Exception',0
int_name_29	db	'Reserved Intel Exception',0
int_name_30	db	'Reserved Intel Exception',0
int_name_31	db	'Reserved Intel Exception',0

lf			db	0x0A,0

[SECTION .bss]
align 4, 		RESB	1
idt			RESB	IDT_SIZE


;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: idt.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: idt.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

