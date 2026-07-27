#!/devl/perl/5.6.1/bin/perl
###############################################################################
#       $Author: cborrelli $
#         $Date: 2003/12/02 23:21:34 $
#     $Revision: 1.1 $
#
###############################################################################
use strict;
use Getopt::Long;

my $inputfile = "";

# name of this script
my $pl_name = $0;

my @fields;
if ($pl_name =~ /\Q\//) {
   @fields = split(/\Q\//, $pl_name);
   $pl_name = $fields[$#fields];
}

# Define the uage message displayed as help message
my $usage = "\nUsage: perl $pl_name input_file\n\n";

###############################################################################
# Command-line Parsing
###############################################################################
my $help;

if ( @ARGV > 0) {
   GetOptions('help' => \$help)
      or die $usage;
}

if ($help > 0) {die $usage;}

if (@ARGV == 1) {
   $inputfile = $ARGV[0];
} else { die "\nError: Please specify an input file.\n" . $usage; }

my $current_line;
my $raw_line;
my $frame_count=0;
my $first_byte=1;

open (INFILE, "$inputfile") or
   die "Couldn't open file " . "$inputfile: $!\n\n";

while ($current_line=<INFILE>) {
  $raw_line = $current_line;

  chomp($current_line);         #Trim trailing newline
  $current_line =~ s/\t+/ /g;   #Convert all tabs to single space
  $current_line =~ s/\s+/ /g;   #Convert duplicate spaces to 1 space
  $current_line =~ s/^\s+//;    #Trim whitespace from beginning of line
  $current_line =~ s/\s+$//;    #Trim whitespace from end of line

  if (length($current_line) > 0) {
    if ($first_byte) {
      $first_byte = 0;
      $frame_count++;
      open (OUTFILE, "> $inputfile." . sprintf("%03d", $frame_count) ) or
        die "Couldn't open file $inputfile.$frame_count: $!\n\n";
    }
    print OUTFILE "$current_line\n";
  }
  else {
    close(OUTFILE);

    #next byte will be first in new frame, unless end of file is reached
    $first_byte = 1;
  }
}

