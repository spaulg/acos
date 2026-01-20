;------------------------------------------------------------------------------------
; cpu_det.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: cpu_det.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; cpu detection header
;
; Basic cpuid and pre 486 cpu detection code - header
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
; $Log: cpu_det.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL cpu_detection]

[GLOBAL cpuid_vendor_string]
[GLOBAL cpuid_stepping]
[GLOBAL cpuid_model]
[GLOBAL cpuid_family]
[GLOBAL cpuid_extended_model]
[GLOBAL cpuid_extended_family]
[GLOBAL cpuid_brandid]
[GLOBAL cpuid_clflush_size]
[GLOBAL cpuid_apicid]

[GLOBAL cpuid_std_feat_00]
[GLOBAL cpuid_std_feat_01]
[GLOBAL cpuid_std_feat_02]
[GLOBAL cpuid_std_feat_03]
[GLOBAL cpuid_std_feat_04]
[GLOBAL cpuid_std_feat_05]
[GLOBAL cpuid_std_feat_06]
[GLOBAL cpuid_std_feat_07]
[GLOBAL cpuid_std_feat_08]
[GLOBAL cpuid_std_feat_09]
[GLOBAL cpuid_std_feat_10]
[GLOBAL cpuid_std_feat_11]
[GLOBAL cpuid_std_feat_12]
[GLOBAL cpuid_std_feat_13]
[GLOBAL cpuid_std_feat_14]
[GLOBAL cpuid_std_feat_15]
[GLOBAL cpuid_std_feat_16]
[GLOBAL cpuid_std_feat_17]
[GLOBAL cpuid_std_feat_18]
[GLOBAL cpuid_std_feat_19]
[GLOBAL cpuid_std_feat_20]
[GLOBAL cpuid_std_feat_21]
[GLOBAL cpuid_std_feat_22]
[GLOBAL cpuid_std_feat_23]
[GLOBAL cpuid_std_feat_24]
[GLOBAL cpuid_std_feat_25]
[GLOBAL cpuid_std_feat_26]
[GLOBAL cpuid_std_feat_27]
[GLOBAL cpuid_std_feat_28]
[GLOBAL cpuid_std_feat_29]
[GLOBAL cpuid_std_feat_30]
[GLOBAL cpuid_std_feat_31]

[GLOBAL cpuid_std_feat_string]
[GLOBAL cpuid_std_feat_string_offset]

[GLOBAL cpu_found]

; Externs
[EXTERN print]

; Defines

; CPU Standard Feature Bit Code List...
; 		Define Name		Bit Code	Bit # 	Feature									Feature Code
%define		CPUID_STD_FEAT_00	0x00000001	; 0	On-Chip x87 Instruction Unit						fpu
%define		CPUID_STD_FEAT_01	0x00000002	; 1	Virtual Mode Extensions							vme
%define		CPUID_STD_FEAT_02	0x00000004	; 2	Debugging Extensions							de
%define		CPUID_STD_FEAT_03	0x00000008	; 3	PSE Page Size Extensions						pse
%define		CPUID_STD_FEAT_04	0x00000010	; 4	Time-Stamp Counter							tsc
%define		CPUID_STD_FEAT_05	0x00000020	; 5	Model Specific Register Support						msr
%define		CPUID_STD_FEAT_06	0x00000040	; 6	PAE Physical-Address Extensions						pae
%define		CPUID_STD_FEAT_07	0x00000080	; 7	Machine Check Exception							mce
%define		CPUID_STD_FEAT_08	0x00000100	; 8	CMPXCHG8B Instruction Support						cx8
%define		CPUID_STD_FEAT_09	0x00000200	; 9	Advanced Programmable Interrupt Controller				apic
%define		CPUID_STD_FEAT_10	0x00000400	; 10	Reserved
%define		CPUID_STD_FEAT_11	0x00000800	; 11	SYSENTER and SYSEXIT Instructions					sep
%define		CPUID_STD_FEAT_12	0x00001000	; 12	Memory-Type Range Registers						mtrr
%define		CPUID_STD_FEAT_13	0x00002000	; 13	Page Global Extensions							pge
%define		CPUID_STD_FEAT_14	0x00004000	; 14	Machine Check Architecture						mca
%define		CPUID_STD_FEAT_15	0x00008000	; 15	Conditional Move Instructions						cmov
%define		CPUID_STD_FEAT_16	0x00010000	; 16	Page Attribute Table							pat
%define		CPUID_STD_FEAT_17	0x00020000	; 17	Page Size Extensions							pse-36
%define		CPUID_STD_FEAT_18	0x00040000	; 18	Processor Serial Number (Intel Only)					psn
%define		CPUID_STD_FEAT_19	0x00080000	; 19	CLFlush Instruction							clfsh
%define		CPUID_STD_FEAT_20	0x00100000	; 20	Reserved
%define		CPUID_STD_FEAT_21	0x00200000	; 21	Debug Store (Intel Only)						ds
%define		CPUID_STD_FEAT_22	0x00400000	; 22	Thermal Monitor and Software Controlled Clock Facilities (Intel Only)	acpi
%define		CPUID_STD_FEAT_23	0x00800000	; 23	MMX Instructions							mmx
%define		CPUID_STD_FEAT_24	0x01000000	; 24	FXSave and FXStore Instructions						fxsr
%define		CPUID_STD_FEAT_25	0x02000000	; 25	SSE Instructions							sse
%define		CPUID_STD_FEAT_26	0x04000000	; 26	SSE2 Instructions							sse2
%define		CPUID_STD_FEAT_27	0x08000000	; 27	Self Snoop (Intel Only)							ss
%define		CPUID_STD_FEAT_28	0x10000000	; 28	Hyper Threading Technology (Intel Only)					htt
%define		CPUID_STD_FEAT_29	0x20000000	; 29	Thermal Monitor (Intel Only)						tm
%define		CPUID_STD_FEAT_30	0x40000000	; 30	Reserved
%define		CPUID_STD_FEAT_31	0x80000000	; 31	Pending Break Enable (Intel Only)					pbe


;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: cpu_det.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: cpu_det.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

