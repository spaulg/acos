;------------------------------------------------------------------------------------
; multiboot.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: multiboot.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Multiboot compliance header file
;
; Declares multiboot defines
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
; $Log: multiboot.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals

; Externs

; Defines
%define		MBOOT_MAGIC1	0x1BADB002				; 'Magic' multi-boot header
%define		MBOOT_MAGIC2	0x2BADB002				; 'Magic' multi-boot botted success response
%define		MBOOT_FLAGS	0x00000002				; Flags for multi-booting

;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: multiboot.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: multiboot.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

