;------------------------------------------------------------------------------------
; kernel.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.3 $
; ID: $Id: kernel.h,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; kernel header
;
; main kernel.asm file header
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
; $Log: kernel.h,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL kernel_main]
[GLOBAL denary_number]

; Externs
[EXTERN print]
[EXTERN cpu_detection]
[EXTERN memory]
[EXTERN kernel_stack]
[EXTERN cpuid_vendor_string]

; Defines


;------------------------------------------------------------------------------------
; Version: $Revision: 1.3 $
; ID: $Id: kernel.h,v 1.3 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: kernel.h,v $
; Revision 1.3  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

