;------------------------------------------------------------------------------------
; l1malloc.asm
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: l1malloc.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Level 1 memory allocator
;
; Level 1 memory allocator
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
; $Log: l1malloc.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

[BITS 32]
[SECTION .text]
%include "mm/level1/include/l1malloc.h"

l1malloc:
    ; Function to allocate a memory block to a process pdbr. level 1 only.

[SECTION .data]

[SECTION .bss]

;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: l1malloc.asm,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: l1malloc.asm,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------
