;------------------------------------------------------------------------------------
; tm.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: tm.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; task management setup
;
; task management setup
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
; $Log: tm.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "tm/include/tm.h"

setup_tm:
	; Setup task management process table for kernel on first boot
	; Stack contents
	; ebp +0
	; return address +4
	; kernel pdbr +8
	
	push ebp							; Save ebp
	mov ebp, esp
	
	push eax							; Save registers
	
	lea eax, [TempProcessTable]					; Find process table address
	mov dword [ProcessTableAddress], eax				; Save inside process table address variable
	
	mov dword [eax], KERNELTASKID					; Save kernel taskID number
	mov ebx, dword [ebp+8]						; Get kernel pdbr
	mov dword [eax+4], ebx						; Save kernel pdbr
	
	pop eax								; Restore registers
	
	pop ebp								; Restore ebp
	
	retn 4								; Return to caller, remove 4 bytes
	

[SECTION .data]
ProcessTableLength		db	PROCESSTABLEENTRYLENGTH * 1

[SECTION .bss]
ProcessTableAddress		RESB	4
TempProcessTable		RESB	9

;------------------------------------------------------------------------------------
; Version: $Revision: 1.3 $
; ID: $Id: tm.asm,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: tm.asm,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

