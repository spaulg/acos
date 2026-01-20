;------------------------------------------------------------------------------------
; cpu_det.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: cpu_det.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; CPU Detection
;
; basic cpuid/noncpuid processor detection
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
; $Log: cpu_det.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------


[BITS 32]
[SECTION .text]

%include "include/cpu_det.h"
%include "lib/string/include/string_codes.h"

cpu_detection:
	push eax					; Save register contents to stack
	push ebx
	push ecx
	push edx
	
	lea eax, [cpu_detecting_msg]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print

	; Check whether cpuid is supported on the processor.
	; If cpuid is not supported, we must be running on either a 386/486
	; and thus advanced paging mechanisms are not available so memory management
	; can assume basic 4kb pages.
	pushfd					; Save flags to stack
	pop eax					; Return flags to eax
	xor eax, 0x200000			; Set bit 21
	mov ebx, eax				; Copy flags for comparison later
	and ebx, 0x200000			; Zero all bits but bit 21
	push eax				; Push flags on stack
	popfd					; Save flags back to flags register
	pushfd					; Save flags to stack
	pop eax					; Return flags to eax
	and eax, 0x200000			; Zero all but bit 21
	cmp eax, ebx				; Test cpuid bit
	je cpuid_supported			; Jump to cpuid if available
	jmp cpuid_notsupported			; Cpuid is not supported

	cpuid_supported:
		; First save cpu_found as 3, cpuid enabled processor found.
		mov byte [cpu_found], 0x03		; Store 3 in cpu_found var

		; Get largest standard cpuid function and vendor string from cpuid
		xor eax, eax				; cpuid 0
		cpuid					; Call cpuid

		mov dword [cpuid_lrgst_std_func_num], eax

		mov dword [cpuid_vendor_string], ebx	; Save first dword of vendor string
		mov dword [cpuid_vendor_string+4], edx	; Save second dword of vendor string
		mov dword [cpuid_vendor_string+8], ecx	; Save third dword of vendor string


		; Get cpu signature, APIC ID, Brand ID, CLFlush Size and standard feature list
		mov eax, 0x01				; cpuid 1
		cpuid					; Call cpuid

		shl eax, 4				; Move cpu Signature 4 bits left
		shr al, 4				; Mov stepping into al
		mov byte [cpuid_stepping], al		; Save Stepping information
		shr eax, 4				; Move cpu Signature 4 bits right
		shr al, 4				; Move Model into low nibble al
		mov byte [cpuid_model], al		; Save Model information
		mov byte [cpuid_family], ah		; Save Family information
		shr eax, 12				; Move cpu Signature 12 bits right
		shr al, 4				; Move Extended Model into low nibble al
		mov byte [cpuid_extended_model], al	; Save Extended Model
		mov byte [cpuid_extended_family], ah	; Save Extended Family

		mov byte [cpuid_brandid], al		; Save Brand ID
		mov byte [cpuid_clflush_size], ah	; Save CLFlush Size
		shr eax, 16				; Shift info 16 bits right
		mov byte [cpuid_apicid], ah		; Save APIC ID

	; Start testing feature flags
	cpuid_00_feat_test:
		mov ecx, edx				; Copy feature flags
		and ecx, CPUID_STD_FEAT_00		; Zero all other flags
		cmp ecx, CPUID_STD_FEAT_00		; Test for flag
		jne cpuid_01_feat_test

		mov byte [cpuid_std_feat_00], 0x01	; Set feature byte to 1
		
	cpuid_01_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_01
		cmp ecx, CPUID_STD_FEAT_01
		jne cpuid_02_feat_test
		
		mov byte [cpuid_std_feat_01], 0x01
		
	cpuid_02_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_02
		cmp ecx, CPUID_STD_FEAT_02
		jne cpuid_03_feat_test
		
		mov byte [cpuid_std_feat_02], 0x01

	cpuid_03_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_03
		cmp ecx, CPUID_STD_FEAT_03
		jne cpuid_04_feat_test
		
		mov byte [cpuid_std_feat_03], 0x01
		
	cpuid_04_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_04
		cmp ecx, CPUID_STD_FEAT_04
		jne cpuid_05_feat_test
		
		mov byte [cpuid_std_feat_04], 0x01

	cpuid_05_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_05
		cmp ecx, CPUID_STD_FEAT_05
		jne cpuid_06_feat_test
		
		mov byte [cpuid_std_feat_05], 0x01
		
	cpuid_06_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_06
		cmp ecx, CPUID_STD_FEAT_06
		jne cpuid_07_feat_test

		mov byte [cpuid_std_feat_06], 0x01
		
	cpuid_07_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_07
		cmp ecx, CPUID_STD_FEAT_07
		jne cpuid_08_feat_test
		
		mov byte [cpuid_std_feat_07], 0x01

	cpuid_08_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_08
		cmp ecx, CPUID_STD_FEAT_08
		jne cpuid_09_feat_test
		
		mov byte [cpuid_std_feat_08], 0x01
		
	cpuid_09_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_09
		cmp ecx, CPUID_STD_FEAT_09
		jne cpuid_10_feat_test

		mov byte [cpuid_std_feat_09], 0x01

	cpuid_10_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_10
		cmp ecx, CPUID_STD_FEAT_10
		jne cpuid_11_feat_test

		mov byte [cpuid_std_feat_10], 0x01

	cpuid_11_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_11
		cmp ecx, CPUID_STD_FEAT_11
		jne cpuid_12_feat_test
		
		mov byte [cpuid_std_feat_11], 0x01

	cpuid_12_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_12
		cmp ecx, CPUID_STD_FEAT_12
		jne cpuid_13_feat_test
		
		mov byte [cpuid_std_feat_12], 0x01
		
	cpuid_13_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_13
		cmp ecx, CPUID_STD_FEAT_13
		jne cpuid_14_feat_test
		
		mov byte [cpuid_std_feat_13], 0x01

	cpuid_14_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_14
		cmp ecx, CPUID_STD_FEAT_14
		jne cpuid_15_feat_test
		
		mov byte [cpuid_std_feat_14], 0x01
		
	cpuid_15_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_15
		cmp ecx, CPUID_STD_FEAT_15
		jne cpuid_16_feat_test
		
		mov byte [cpuid_std_feat_15], 0x01
		
	cpuid_16_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_16
		cmp ecx, CPUID_STD_FEAT_16
		jne cpuid_17_feat_test
		
		mov byte [cpuid_std_feat_16], 0x01

	cpuid_17_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_17
		cmp ecx, CPUID_STD_FEAT_17
		jne cpuid_18_feat_test
		
		mov byte [cpuid_std_feat_17], 0x01
		
	cpuid_18_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_18
		cmp ecx, CPUID_STD_FEAT_18
		jne cpuid_19_feat_test
		
		mov byte [cpuid_std_feat_18], 0x01
		
	cpuid_19_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_19
		cmp ecx, CPUID_STD_FEAT_19
		jne cpuid_20_feat_test
		
		mov byte [cpuid_std_feat_19], 0x01

	cpuid_20_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_20
		cmp ecx, CPUID_STD_FEAT_20
		jne cpuid_21_feat_test

		mov byte [cpuid_std_feat_20], 0x01

	cpuid_21_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_21
		cmp ecx, CPUID_STD_FEAT_21
		jne cpuid_22_feat_test
		
		mov byte [cpuid_std_feat_21], 0x01
		
	cpuid_22_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_22
		cmp ecx, CPUID_STD_FEAT_22
		jne cpuid_23_feat_test
		
		mov byte [cpuid_std_feat_22], 0x01
		
	cpuid_23_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_23
		cmp ecx, CPUID_STD_FEAT_23
		jne cpuid_24_feat_test
		
		mov byte [cpuid_std_feat_23], 0x01
		
	cpuid_24_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_24
		cmp ecx, CPUID_STD_FEAT_24
		jne cpuid_25_feat_test
		
		mov byte [cpuid_std_feat_24], 0x01

	cpuid_25_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_25
		cmp ecx, CPUID_STD_FEAT_25
		jne cpuid_26_feat_test
		
		mov byte [cpuid_std_feat_25], 0x01
		
	cpuid_26_feat_test
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_26
		cmp ecx, CPUID_STD_FEAT_26
		jne cpuid_27_feat_test
		
		mov byte [cpuid_std_feat_26], 0x01

	cpuid_27_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_27
		cmp ecx, CPUID_STD_FEAT_27
		jne cpuid_28_feat_test
		
		mov byte [cpuid_std_feat_27], 0x01
		
	cpuid_28_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_28
		cmp ecx, CPUID_STD_FEAT_28
		jne cpuid_29_feat_test

		mov byte [cpuid_std_feat_28], 0x01

	cpuid_29_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_29
		cmp ecx, CPUID_STD_FEAT_29
		jne cpuid_30_feat_test

		mov byte [cpuid_std_feat_29], 0x01

	cpuid_30_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_30
		cmp ecx, CPUID_STD_FEAT_30
		jne cpuid_31_feat_test

		mov byte [cpuid_std_feat_30], 0x01

	cpuid_31_feat_test:
		mov ecx, edx
		and ecx, CPUID_STD_FEAT_31
		cmp ecx, CPUID_STD_FEAT_31
		jne cpuid_detection_finished

		mov byte [cpuid_std_feat_31], 0x01

		jmp cpuid_detection_finished

	cpuid_notsupported:
		; If cpuid is not available, then we are not greater than a 486,
		; some 486's do support cpuid, but we are still not greater than a
		; pentium and thus have no 'real/advanced' features.
		
		; Bootloader puts us in 32bit protected mode meaning it won't boot
		; lower than a 32bit 386.
		
		; First determine if we are a 386/486 by attempting to set the AC
		; alignment bit in eflags. If set/resetable then cpu is a 486.

		; If cpuid cpu is found, cpu_found variable will be set to 3.
		; If a 386 is found, cpu_found variable will be set to 1.
		; If a 486 is found, cpu_found variable will be set to 2.
		; If cpu_found remains 0, then assume cpu detection has not been run

		pushfd				; Push eflags to stack
		pop eax				; Return to eax
		or eax, 0x40000			; Set AC bit
		mov ecx, eax			; Copy for comparison
		mov edx, eax			; Make original to restore eflags
		and ecx, 0x40000		; Zero all but AC bit
		push eax			; Save back to stack
		popfd				; Return to eflags
		
		pushfd				; Push eflags to stack
		pop eax				; Return to eax
		and eax, 0x40000		; Zero all but AC bit
		push edx			; Send original eflags to stack
		popfd				; Restore to eflags
		cmp ecx, eax			; Compare to see if AC bit was set
		je detected_486			; If equal, cpu is a 486

		detected_386:
			mov byte [cpu_found], 0x01
			jmp cpuid_detection_finished

		detected_486:
			mov byte [cpu_found], 0x02

cpuid_detection_finished:
	lea eax, [done_msg]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print

	pop edx
	pop ecx
	pop ebx
	pop eax
	ret

[SECTION .data]
cpu_detecting_msg		db	'Detecting processor...',0
done_msg			db	'done',0x0A,0

[SECTION .bss]
cpuid_lrgst_std_func_num	RESB	4
cpuid_vendor_string		RESB	13
cpuid_stepping			RESB	1
cpuid_model			RESB	1
cpuid_family			RESB	1
cpuid_extended_model		RESB	1
cpuid_extended_family		RESB	1
cpuid_brandid			RESB	1
cpuid_clflush_size		RESB	1
cpuid_apicid			RESB	1

cpuid_std_feat_00		RESB	1
cpuid_std_feat_01		RESB	1
cpuid_std_feat_02		RESB	1
cpuid_std_feat_03		RESB	1
cpuid_std_feat_04		RESB	1
cpuid_std_feat_05		RESB	1
cpuid_std_feat_06		RESB	1
cpuid_std_feat_07		RESB	1
cpuid_std_feat_08		RESB	1
cpuid_std_feat_09		RESB	1
cpuid_std_feat_10		RESB	1
cpuid_std_feat_11		RESB	1
cpuid_std_feat_12		RESB	1
cpuid_std_feat_13		RESB	1
cpuid_std_feat_14		RESB	1
cpuid_std_feat_15		RESB	1
cpuid_std_feat_16		RESB	1
cpuid_std_feat_17		RESB	1
cpuid_std_feat_18		RESB	1
cpuid_std_feat_19		RESB	1
cpuid_std_feat_20		RESB	1
cpuid_std_feat_21		RESB	1
cpuid_std_feat_22		RESB	1
cpuid_std_feat_23		RESB	1
cpuid_std_feat_24		RESB	1
cpuid_std_feat_25		RESB	1
cpuid_std_feat_26		RESB	1
cpuid_std_feat_27		RESB	1
cpuid_std_feat_28		RESB	1
cpuid_std_feat_29		RESB	1
cpuid_std_feat_30		RESB	1
cpuid_std_feat_31		RESB	1

cpu_found			RESB	1

;------------------------------------------------------------------------------------
; Version: $Revision: 1.3 $
; ID: $Id: cpu_det.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: cpu_det.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

