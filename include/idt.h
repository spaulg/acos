;------------------------------------------------------------------------------------
; idt.h
;------------------------------------------------------------------------------------
; (C) Copyright Simon Paulger 2005
; Version: $Revision: 1.2 $
; ID: $Id: idt.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; interupt descriptor table header
;
; idt table header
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
; $Log: idt.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

; Globals
[GLOBAL setup_IDT]

[GLOBAL int_label]

[GLOBAL int_00_label]
[GLOBAL int_01_label]
[GLOBAL int_02_label]
[GLOBAL int_03_label]
[GLOBAL int_04_label]
[GLOBAL int_05_label]
[GLOBAL int_06_label]
[GLOBAL int_07_label]
[GLOBAL int_08_label]
[GLOBAL int_09_label]
[GLOBAL int_10_label]
[GLOBAL int_11_label]
[GLOBAL int_12_label]
[GLOBAL int_13_label]
[GLOBAL int_14_label]
[GLOBAL int_15_label]
[GLOBAL int_16_label]
[GLOBAL int_17_label]
[GLOBAL int_18_label]
[GLOBAL int_19_label]
[GLOBAL int_20_label]
[GLOBAL int_21_label]
[GLOBAL int_22_label]
[GLOBAL int_23_label]
[GLOBAL int_24_label]
[GLOBAL int_25_label]
[GLOBAL int_26_label]
[GLOBAL int_27_label]
[GLOBAL int_28_label]
[GLOBAL int_29_label]
[GLOBAL int_30_label]
[GLOBAL int_31_label]

[GLOBAL int_name_00]
[GLOBAL int_name_01]
[GLOBAL int_name_02]
[GLOBAL int_name_03]
[GLOBAL int_name_04]
[GLOBAL int_name_05]
[GLOBAL int_name_06]
[GLOBAL int_name_07]
[GLOBAL int_name_08]
[GLOBAL int_name_09]
[GLOBAL int_name_10]
[GLOBAL int_name_11]
[GLOBAL int_name_12]
[GLOBAL int_name_13]
[GLOBAL int_name_14]
[GLOBAL int_name_15]
[GLOBAL int_name_16]
[GLOBAL int_name_17]
[GLOBAL int_name_18]
[GLOBAL int_name_19]
[GLOBAL int_name_20]
[GLOBAL int_name_21]
[GLOBAL int_name_22]
[GLOBAL int_name_23]
[GLOBAL int_name_24]
[GLOBAL int_name_25]
[GLOBAL int_name_26]
[GLOBAL int_name_27]
[GLOBAL int_name_28]
[GLOBAL int_name_29]
[GLOBAL int_name_30]
[GLOBAL int_name_31]

[GLOBAL lf]

; Externs
[EXTERN int_00]
[EXTERN int_01]
[EXTERN int_02]
[EXTERN int_03]
[EXTERN int_04]
[EXTERN int_05]
[EXTERN int_06]
[EXTERN int_07]
[EXTERN int_08]
[EXTERN int_09]
[EXTERN int_10]
[EXTERN int_11]
[EXTERN int_12]
[EXTERN int_13]
[EXTERN int_14]
[EXTERN int_15]
[EXTERN int_16]
[EXTERN int_17]
[EXTERN int_18]
[EXTERN int_19]
[EXTERN int_20]
[EXTERN int_21]
[EXTERN int_22]
[EXTERN int_23]
[EXTERN int_24]
[EXTERN int_25]
[EXTERN int_26]
[EXTERN int_27]
[EXTERN int_28]
[EXTERN int_29]
[EXTERN int_30]
[EXTERN int_31]

; Defines
%define		IDT_SIZE		2048
%define		INTGATE			0x8E00


;------------------------------------------------------------------------------------
; Version: $Revision: 1.2 $
; ID: $Id: idt.h,v 1.2 2005/08/14 12:48:33 spaulger Exp $
;------------------------------------------------------------------------------------
; Revision History:
; $Log: idt.h,v $
; Revision 1.2  2005/08/14 12:48:33  spaulger
; cvs header/footer improvements
;
;------------------------------------------------------------------------------------

