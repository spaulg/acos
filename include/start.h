;------------------------------------------------------------------------------------
; start.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: start.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; start header file
;
; start.asm's header file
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
; $Log: start.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL _start]
[GLOBAL start]

[GLOBAL gdt_setup_complete]

[GLOBAL mmap_length]
[GLOBAL mmap_addr]

[GLOBAL mem_lower]
[GLOBAL mem_upper]

[GLOBAL Kernel_Size]

[GLOBAL mods_count]
[GLOBAL mods_addr]

; Externs
[EXTERN setup_GDT]
[EXTERN print]
[EXTERN setup_IDT]

[EXTERN kernel_main]

[EXTERN Kernel_Base]
[EXTERN Kernel_End]

; Defines
%define			FLAG_MMAP_BITS		0x00000040
%define			FLAG_BLNAME_BITS	0x00000200
%define			FLAG_MEMINFO_BITS 	0x00000001
%define			FLAG_MODULEINFO_BITS	0x00000008
%define			CHAR_ATTRIB		0x0F

%define			UNKNOWN_BLNAME		'UNKN'

;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: start.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: start.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------
