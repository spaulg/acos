;------------------------------------------------------------------------------------
; gdt.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: gdt.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; global descriptor table header
;
; gdt header declarations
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
; $Log: gdt.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL setup_GDT]
[GLOBAL kernel_stack_ss]
[GLOBAL kernel_stack]

; Externs
[EXTERN gdt_setup_complete]

; Defines
%define		GDT_SIZE		65536		; Reserved space the the gdt
%define		GDTR_LIMIT		(GDT_SIZE - 1)

; Define kernel stacks
%define		K_STACK_LIMIT		0x4000			; Stack limit
%define		K_STACK_LIMIT_G		0x0004			; Stack limit 4kb granularity
%define		K_STACK_TYPE		0x92			; Stack Type Flags
%define		K_STACK_ACCESS		0xC0			; Stack Access Flags

; Level 0 code/data descriptors
%define		LEVEL0_CODE_SELECT	0x08
%define		LEVEL0_CODE_DWORD2	0x00CF9A00		; G-1, B-1, Limit-4gb, Type-X/R, Accessed
%define		LEVEL0_CODE_DWORD1	0x0000FFFF		; Base-0b

%define		LEVEL0_DATA_SELECT	0x10
%define		LEVEL0_DATA_DWORD2	0x00CF9200		; G-1, B-1, Limit-4gb, Type-R/W, Accessed
%define		LEVEL0_DATA_DWORD1	0x0000FFFF		; Base-0b

; Level 1 code/data descriptors
%define		LEVEL1_CODE_SELECT	0x18
%define		LEVEL1_CODE_DWORD2	0x00CFBA00		; G-1, B-1, Limit-4gb, Type-X/R, Accessed
%define		LEVEL1_CODE_DWORD1	0x0000FFFF		; Base-0b

%define		LEVEL1_DATA_SELECT	0x20
%define		LEVEL1_DATA_DWORD2	0x00CFB200		; G-1, B-1, Limit-4gb, Type-R/W, Accessed
%define		LEVEL1_DATA_DWORD1	0x0000FFFF		; Base-0b

; Level 2 code/data descriptors
%define		LEVEL2_CODE_SELECT	0x28
%define		LEVEL2_CODE_DWORD2	0x00CFDA00		; G-1, B-1, Limit-4gb, Type-X/R, Accessed
%define		LEVEL2_CODE_DWORD1	0x0000FFFF		; Base-0b

%define		LEVEL2_DATA_SELECT	0x30
%define		LEVEL2_DATA_DWORD2	0x00CFD200		; G-1, B-1, Limit-4gb, Type-R/W, Accessed
%define		LEVEL2_DATA_DWORD1	0x0000FFFF		; Base-0b

; Level 3 code/data descriptors
%define		LEVEL3_CODE_SELECT	0x38
%define		LEVEL3_CODE_DWORD2	0x00CFFA00		; G-1, B-1, Limit-4gb, Type-X/R, Accessed
%define		LEVEL3_CODE_DWORD1	0x0000FFFF		; Base-0b

%define		LEVEL3_DATA_SELECT	0x40
%define		LEVEL3_DATA_DWORD2	0x00CFF200		; G-1, B-1, Limit-4gb, Type-R/W, Accessed
%define		LEVEL3_DATA_DWORD1	0x0000FFFF		; Base-0b

%define		INDEX_STORE		((GDT_SIZE / 8) * 2)	; Linear List of gdt index's storage

;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: gdt.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: gdt.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

