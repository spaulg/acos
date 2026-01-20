;------------------------------------------------------------------------------------
; kernel.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.5 $
; ID: $Id: kernel.asm,v 1.5 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Kernel entry point
;
; Kernel's main function call for kernel entry. Calls other functions for setup
; and initialisation.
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
; $Log: kernel.asm,v $
; Revision 1.5  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]

%include "include/kernel.h"
%include "lib/string/include/string_codes.h"

kernel_main:
	lea eax, [welcome_msg]					; Display welcome message
	push eax
	mov ax, 0x000F
	push ax
	mov ax, ASCII_TYPE_CODE
	push ax
	call print
	
	call cpu_detection					; Detect cpu
	
	call memory						; Setup memory
	
	hlt

[SECTION .data]
welcome_msg		db	'Welcome to AcOS. (C) Simon James Paulger 2004',0x0A,'AcOS will now boot...',0x0A,0x0A,0


;------------------------------------------------------------------------------------
; Version: $Revision: 1.5 $
; ID: $Id: kernel.asm,v 1.5 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: kernel.asm,v $
; Revision 1.5  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------
