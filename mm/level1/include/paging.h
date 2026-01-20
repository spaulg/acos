;------------------------------------------------------------------------------------
; paging.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.4 $
; ID: $Id: paging.h,v 1.4 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Paging setup header file
;
; Paging setup header file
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
; $Log: paging.h,v $
; Revision 1.4  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL setup_paging]
[GLOBAL setup_pse]
[GLOBAL setup_pae]

; Externs
[EXTERN mmap_read]
[EXTERN print]

[EXTERN mmap_addr]
[EXTERN mmap_length]
[EXTERN Kernel_Base]
[EXTERN Kernel_End]
[EXTERN mods_addr]
[EXTERN mods_count]

; Defines
 

;------------------------------------------------------------------------------------
; Version: $Revision: 1.4 $
; ID: $Id: paging.h,v 1.4 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: paging.h,v $
; Revision 1.4  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

