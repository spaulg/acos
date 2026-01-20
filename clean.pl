#!/usr/bin/perl

#------------------------------------------------------------------------------------
# clean.pl
#------------------------------------------------------------------------------------
# (C) Copyright Simon Paulger 2005
# Version: $Revision: 1.6 $
# ID: $Id: clean.pl,v 1.6 2005/08/14 11:17:46 spaulger Exp $
#------------------------------------------------------------------------------------
# Kernel cleanup script. 
#
# Deletes old object files, kernels and log files.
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
# $Log: clean.pl,v $
# Revision 1.6  2005/08/14 11:17:46  spaulger
# Code cleanup and improvements to follow install.pl
# Using strict.
#
#------------------------------------------------------------------------------------

use strict;


#--------------------------------------------------------------------------------------
# File Variable Sets
my $source_dir = "./";
my $kernel_name = "kernel.bin";

# Log File Names
my $assembler_log = "asmout";
my $link_log = "linkout";
my $mtool_log = "mtoolout";

# Misc
my $author = "Simon James Paulger";
my $copyright = "Copyright 2005";
my $version = "1";
my $program_name = "clean.pl";
my $footermsg_1 = "Thanks for trying AcOS";
my $footermsg_2 = "Please report all bugs to bugs\@coderesult.com";
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Parse Input
# Options
# v - Version Information
# h - Help Information

my $input_option_version = "";
my $input_option_help = "";

use Getopt::Long;

# set input parameters and target variables to fill if found
GetOptions("v"=>\$input_option_version,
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
	print "Usage: perl clean.pl [options] or ./clean.pl [options] (must be executable, chmod a+x clean.pl)\n";
	print "Options:\n";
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
# Find all .o files in source directory tree
print "Looking up object files in directory: \'$source_dir\'\n";
my @objfile_lookup = `find . -name "*.o"`;

for (my $x = 0; $x <= $#objfile_lookup; $x++) {
	$objfile_lookup[$x] =~ s/\n//;
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Delete all .o files
foreach my $obj_file (@objfile_lookup) {
	if (-f $obj_file) {
		# .object file found. delete it
		print "\tObject file found, $obj_file. Deleting.\n";
		unlink ($obj_file);
	}
}
print "\n";
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Delete old log files and kernel
if (-f $source_dir . $kernel_name) {
	print "Deleting file " . $source_dir . $kernel_name . "\n";
	unlink ($source_dir . $kernel_name);
}

if (-f $source_dir . $assembler_log) {
	print "Deleting file " . $source_dir . $assembler_log . "\n";
	unlink($source_dir . $assembler_log);
}

if (-f $source_dir . $link_log) {
	print "Deleting file " . $source_dir . $link_log . "\n";
	unlink($source_dir . $link_log);
}

if (-f $source_dir . $mtool_log) {
	print "Deleting file " . $source_dir . $mtool_log . "\n";
	unlink($source_dir . $mtool_log);
}
#--------------------------------------------------------------------------------------


#--------------------------------------------------------------------------------------
# Print footer details
&PrintFooter();
exit;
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
# Version: $Revision: 1.6 $
# ID: $Id: clean.pl,v 1.6 2005/08/14 11:17:46 spaulger Exp $
#------------------------------------------------------------------------------------
# Revision History:
# $Log: clean.pl,v $
# Revision 1.6  2005/08/14 11:17:46  spaulger
# Code cleanup and improvements to follow install.pl
# Using strict.
#
#------------------------------------------------------------------------------------

