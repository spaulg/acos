#!/usr/bin/perl

#------------------------------------------------------------------------------------
# install.pl
#------------------------------------------------------------------------------------
# (C) Copyright Simon Paulger 2005
# Version: $Revision: 1.4 $
# ID: $Id: install.pl,v 1.4 2005/08/14 11:17:11 spaulger Exp $
#------------------------------------------------------------------------------------
# Kernel assembler and linker script
#
# Recursive find through source directories searching for .asm files, assembles
# and then links to final kernel binary.
#
# AcOS is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# AcOS is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with AcOS; if not, write to the Free Software
# Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
#
# Copyright 2005 Simon Paulger
# 
#------------------------------------------------------------------------------------
# Revision History
# $Log: install.pl,v $
# Revision 1.4  2005/08/14 11:17:11  spaulger
# Cleanup and code improvements.
# Using strict.
#
# Switched to use yasm assembler
#
#------------------------------------------------------------------------------------



use strict;

#--------------------------------------------------------------------------------------
# Formatting Variables Sets
my $assemble_format = "elf";
my $link_format = "elf32-i386";

# File Variable Sets
my $source_dir = "./";
my $kernel_name = "kernel.bin";
my $start_file = $source_dir . "kernel/start.o";

# Log File Names
my $assembler_log = "asmout";
my $link_log = "linkout";
my $mtool_log = "mtoolout";

# Assembler Options
my $assembler_cmd = "yasm";
my $assembler_options = "-f $assemble_format -a x86 -m x86 -p nasm -r nasm";

# Linker Options
my $linker_cmd = "ld";
my $link_script = "script.ld";
my $linker_options = "--oformat=$link_format -T $link_script -o $kernel_name";

# MTools Options
my $use_mtools = 0;
my $mtool_cmd = "mcopy";
my $mtool_drv = "m";

# Misc
my $author = "Simon James Paulger";
my $copyright = "Copyright 2005";
my $version = "1";
my $program_name = "install.pl";
my $footermsg_1 = "Thanks for trying AcOS";
my $footermsg_2 = "Please report all bugs to bugs\@coderesult.com";
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Parse Input
# Options
# c - Kernel Config file name
# k - Kernel Exe Name - Ignored if Linker options specified

# a - Assembler Exe Path/Name
# l - Linker Exe Path/Name

# m - MtoolCmd
# d - MTools Drive

# v - Version Information
# h - Help Information

my $input_option_kernelname = "";
my $input_option_assemblercmd = "";
my $input_option_linkercmd = "";
my $input_option_usemtools = "";
my $input_option_mtooldrv = "";
my $input_option_version = "";
my $input_option_help = "";

use Getopt::Long;

# set input parameters and target variables to fill if found
GetOptions("k=s"=>\$input_option_kernelname,
	   
	   "a=s"=>\$input_option_assemblercmd,
	   "l=s"=>\$input_option_linkercmd,
	   
	   "m"=>\$input_option_usemtools,
	   "d=s"=>\$input_option_mtooldrv,
	   
	   "v"=>\$input_option_version,
	   "h"=>\$input_option_help);

# Check if version information was requested.
if ($input_option_version) {
	# print version information
	&PrintHeader();
	&PrintFooter();
	exit;
}

# Check if help inforation was requested.
if ($input_option_help) {
	# print help information
	print "Usage: perl install.pl [options] or ./install.pl [options] (must be executable, chmod a+x install.pl)\n";
	print "Options:\n";
	
	print "  -k FILE\t\tKernel binary name. Defaults to kernel.bin\n";

	print "  -a PATH\t\tAssembler path including program name. Default is nasm\n";
	print "  -l PATH\t\tLinker path including program name. Default is ld\n";
    
	print "  -m\t\t\tEnable Mtools use. \'mcopy\' will be used to copy the kernel binary \n";
	print "\t\t\tfile to a disk image specified by the default mtools drive\n";
	print "\t\t\tletter, \'$mtool_drv\:\'\n";
	print "  -d PATH\t\tMTools drive letter to copy kernel binary file to\n";
   
	print "  -v\t\t\t$program_name version and copyright details\n";
	print "  -h\t\t\t$program_name help information (this help screen)\n";
    
	&PrintFooter();
	exit;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Print header details
&PrintHeader();
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Check input for assembler name
if ($input_option_assemblercmd) {
    $assembler_cmd = $input_option_assemblercmd;
}

# check input for linker name
if ($input_option_linkercmd) {
    $linker_cmd = $input_option_linkercmd;
}

# alternative kernel file name given
if ($input_option_kernelname) {
	$kernel_name = $input_option_kernelname;
}

# set mtools up for use
if ($input_option_usemtools) {
    $use_mtools = 1;
}

if ($input_option_mtooldrv) {
	if ($use_mtools == 1) {
	    # remove any colons possibly included in the string
	    $input_option_mtooldrv =~ s/\://g;
	    
	    # if mtools set for use, then accept new drive letter
	    $mtool_drv = $input_option_mtooldrv;
	    
	} else {
	    # can not use alternative drive letter if mtools is not set for use
        print "$program_name: error: \n";
        print "Mtools use must be enabled with switch -M before requesting the Mtools";
        print "drive letter\n";
        exit;
    }
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Check Assembler availability
my $AssemblerAvailability = `$assembler_cmd --help 2>&1 | tee $source_dir$assembler_log`;

# open command output attempt
open(ASSEMBLERCHECK, $source_dir . $assembler_log) || &ErrorOccured(001);

my $assembler_check = "";
while (<ASSEMBLERCHECK>) {
	$assembler_check = $_;
}

close(ASSEMBLERCHECK);
unlink ($source_dir . $assembler_log);

# check if command not found error was returned in assembler run attempt
if ($assembler_check =~ m/command not found/i || $assembler_check =~ m/no such file or directory/i) {
	print "$program_name: error: Assembler unavailable\n";
	print "Use the -h switch for help.\n";
	exit;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Check linker availability
my $LinkerAvailability = `$linker_cmd --help 2>&1 | tee $source_dir$link_log`;

# open command output attempt
open(LINKERCHECK, $source_dir . $link_log) || &ErrorOccured(002);

my $linker_check = "";
while (<LINKERCHECK>) {
	$linker_check .= $_;
}

close(LINKERCHECK);
unlink ($source_dir . $link_log);

# check if command not found error was returned in linker run attempt
if ($linker_check =~ m/command not found/i  || $linker_check =~ m/no such file or directory/i) {
	print "$program_name: error: Linker unavailable\n";
	print "Use the -h switch for help.\n";
	exit;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Find all .asm files in source directory tree
print "Looking up assembler files in directory: \'$source_dir\'.\n";
my @asmfile_lookup = `find . -name "*.asm"`;

for (my $x = 0; $x <= $#asmfile_lookup; $x++) {
	$asmfile_lookup[$x] =~ s/\n//;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Assemble each .asm file
my @objectfile_list = ();

foreach my $asmfile (@asmfile_lookup) {
	# Check entry is a file, not a directory  
	if (-f $asmfile) {
		# .asm file found. Assemble it.
		print "\tAssembly file found, $asmfile. Assembling...";
                    
		`$assembler_cmd $assembler_options $asmfile 2>&1 | tee $source_dir$assembler_log`;
                    
		open (ASMOUT, "$assembler_log");
		my @asm_output = <ASMOUT>;
		close (ASMOUT);
                    
		if (@asm_output != "") {
			# Problems assembling file. Report errors
                        print " failed.\n\n";
                           
                        print "\t\tAn error occured whilst assembling file \'$asmfile\'.\n";
                        print "\t\tAssembler output follows\n\n";
                        
                        foreach my $asmlog_line (@asm_output) {
				$asmlog_line =~ s/\n//;
				my @asmlog_split = split(/\:/, $asmlog_line);
				$asmlog_split[2] =~ s/^ //;

				my @asmlogerror_filedir_split = split(/\//, $asmlog_split[0]);
				my $asmlogerror_file = pop(@asmlogerror_filedir_split);

				my $asmlogerror_dir = "";
				foreach my $AsmLogErrorFileDirEntry (@asmlogerror_filedir_split) {
					$asmlogerror_dir .= $AsmLogErrorFileDirEntry . "/";
				}                            
                            
				print "\t\tFile Name: $asmlogerror_file\n";
				print "\t\tFile Dir: $asmlogerror_dir\n";
				print "\t\tLine: $asmlog_split[1]\n";
				print "\t\tMessage: \"$asmlog_split[2]\"\n\n";
			}
			&PrintFooter();
			exit;
                        
		} else {
			print " done.\n";
		}
		my $assembled_file = $asmfile;
		$assembled_file =~ s/\.asm$/.o/i;
                    
		if ($assembled_file eq "$start_file") {
			# Test for start file. If found, then put at beginning of linker list of objects
			unshift(@objectfile_list, $assembled_file);
                        
		} else {
			# Not the start file, so put at the end of the linker list of objects
			push (@objectfile_list, $assembled_file);
		}
	}
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Delete any old kernel (this is to protect user if kernel is not made properly but previous
# copy of kernel exists)
unlink ($source_dir . $kernel_name);
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Link objectives into executable and check log
# Print file for linking
print "\nFiles for linking...\n";
foreach my $object_file (@objectfile_list) {
    print "$object_file\n";
}

for (my $x = 0; $x == $#objectfile_list; $x++) {
    $objectfile_list[$x] =~ s/\n//ig;
}

print "\nLinking...";
`$linker_cmd $linker_options @objectfile_list 2>&1 | tee $source_dir$link_log`;

open(LINKERLOG, "$source_dir" . "$link_log");
my @linker_output = <LINKERLOG>;
close(LINKERLOG);

if (@linker_output != "") {
    # Print linker error log info
    print " failed.\n\n";
    print "\t\tAn error occured whilst linking.\n";
    print "\t\tThe linker output follows\n\n";
    
    for (my $x = 0; $x <= $#linker_output; $x = $x + 2) {
        print "\t\t@linker_output[$x]";
        print "\t\t@linker_output[$x+1]";
    }
    
    &PrintFooter();
    exit;
}
print " done.\n";
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Check binary file was produced and saved
if (-f $source_dir . $kernel_name) {
    print "$kernel_name successfully created.\n";
    print "The executable can be found in the directory \'$source_dir\'.\n\n";
} else {
    print "$kernel_name could not be found on disk even though no errors were\n";
    print "returned in assembly and linking of the file.\n";
    print "Check the directory manually.\n";
    
    &PrintFooter();
    exit;
}

#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# MTools support
if ($use_mtools == 1) {
    print "Using MTools to copy file(s) \'$kernel_name\'.\n";
    `$mtool_cmd -o $kernel_name $mtool_drv\: 2>&1 | tee $source_dir$mtool_log`;
    
    open(MTOOLOUT, "$source_dir" . "$mtool_log");
    my @mtool_output = <MTOOLOUT>;
    close(MTOOLOUT);
    
    if (@mtool_output != "") {
        print "An error occured whilst using MTools.\n";
        print "The program output follows\n\n";
        print "@mtool_output\n";
        &PrintFooter();
        exit;
    }
    
} else {
    print "Not using MTools to copy files.\n";
    print "To use MTools run $program_name with the -h switch for help on available options.\n";
}

#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Print footer details
&PrintFooter();
exit;
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Error handler
sub ErrorOccured {
	my ($errorcode) = @_;
	my %error_codes = (001,"Unable to correctly check assembler availability. This could be a file permissions problem?",
        	           002,"Unable to correctly check linker availablility. This could be a file permissions problem?",
                	   003,"Unable to correctly check linker log file. This could be a file permissions problem?");
    
	print "$error_codes{$errorcode}\n";
	exit;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Subroutine: Prints header information
sub PrintHeader() {
    print "AcOS: $program_name v$version\n\n";
    return 1;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Subroutine: Prints footer information
sub PrintFooter() {
    print "\n\n\t\t\t\t$footermsg_1\n";
    print "\t\t\t$copyright $author\n\n";
    print "$footermsg_2\n";
    return 1;
}
#--------------------------------------------------------------------------------------

#------------------------------------------------------------------------------------
# Version: $Revision: 1.4 $
# ID: $Id: install.pl,v 1.4 2005/08/14 11:17:11 spaulger Exp $
#------------------------------------------------------------------------------------
# Revision History:
# $Log: install.pl,v $
# Revision 1.4  2005/08/14 11:17:11  spaulger
# Cleanup and code improvements.
# Using strict.
#
# Switched to use yasm assembler
#
#------------------------------------------------------------------------------------
