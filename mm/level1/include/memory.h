;------------------------------------------------------------------------------------
; memory.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: memory.h,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Memory setup header file
;
; Memory setup header file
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
; $Log: memory.h,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL memory]							; Main memory setup function

; Externs
[extern cpuid_std_feat_03]					; pse availability bit
[extern cpuid_std_feat_06]					; pae availability bit

[extern mmap_read]						; Mmap read function. Reads blocks from the memory map.
[extern bit64_add]

[EXTERN setup_paging]
[EXTERN setup_pse]
[EXTERN setup_pae]

; Defines
%define		LOW_MEM_LIMIT		0x1000000		; 16mb mark. used in detecting small/large page sizes
%define		HIGH_PAGE_SIZE	        0x4000			; 4kb low page size

%define         PAE_HIGHPAGESIZE        0x200000                ; 2mB pae high page size
%define         PSE_HIGHPAGESIZE        0x400000                ; 4mB pse high page size

;------------------------------------------------------------------------------------
; Version: $Revision: 1.3 $
; ID: $Id: memory.h,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: memory.h,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

