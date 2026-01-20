;------------------------------------------------------------------------------------
; int_29.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: int_29.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Interrupt 29 handler
;
; Handles interrupts for interrupts number 29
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
; $Log: int_29.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "api/reserved_ints/include/int_29.h"
%include "lib/string/include/string_codes.h"

int_29:
	lea eax, [int_label]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print
	pop ax

	lea eax, [int_29_label]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print
	pop ax

	lea eax, [lf]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print
	pop ax

	lea eax, [int_name_29]
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print
	pop ax

	cli
	hlt
	iret

;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: int_29.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: int_29.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

