#!/devl/perl/5.6.1/bin/perl
###############################################################################
#       $Author: cborrelli $
#         $Date: 2003/12/02 23:22:41 $
#     $Revision: 1.1 $
#
###############################################################################
use strict;
use Getopt::Long;

my $inputfile1 = "";
my $inputfile2 = "";

# name of this script
my $pl_name = $0;

my @fields;
if ($pl_name =~ /\Q\//) {
   @fields = split(/\Q\//, $pl_name);
   $pl_name = $fields[$#fields];
}

# Define the uage message displayed as help message
my $usage = "\nUsage: perl $pl_name [-l log_name] [-w] file1 file2\n\n";

###############################################################################
# Command-line Parsing
###############################################################################
my $help;
my $logfile="diff.log";
my $overwrite;

if ( @ARGV > 0) {
   GetOptions('help'  => \$help,
              'log:s' => \$logfile,
              'w'     => \$overwrite
             ) or die $usage;
}

if ($help > 0) {die $usage;}

if (@ARGV == 2) {
  $inputfile1 = $ARGV[0];
  $inputfile2 = $ARGV[1];
} else { die "\nError: Please specify 2 input files to diff.\n" . $usage; }

my @data1;
my @data2;

my $openflag = ">>";
$openflag = ">" if ($overwrite);

open (OUTFILE, "${openflag} ll_diff.log") or
  die "Couldn't open file ll_diff.log: $!\n\n";

@data1 = parse_lldata($inputfile1);
@data2 = parse_lldata($inputfile2);

#if (@data1 != @data2) {
#  print OUTFILE "FAIL : $inputfile1<=>$inputfile2 : length mismatch, ".scalar(@data1)."!=".scalar(@data2)."\n";
#  die           "FAIL : $inputfile1<=>$inputfile2 : length mismatch, ".scalar(@data1)."!=".scalar(@data2)."\n";
#}

my $i;
for ($i=0 ; $i<scalar(@data1) ; $i++) {
  if (hex($data1[$i]) != hex($data2[$i])) {
    print OUTFILE "FAIL : $inputfile1<=>$inputfile2 : data mismatch, ".$data1[$i]."!=".$data2[$i]."\n";
    die           "FAIL : $inputfile1<=>$inputfile2 : data mismatch, ".$data1[$i]."!=".$data2[$i]."\n";
  }
}

print OUTFILE "PASS : $inputfile1===$inputfile2\n";
print         "PASS : $inputfile1===$inputfile2\n";

close(OUTFILE);

###############################################################################
# parse_lldata : Parse Local Link Data File
###############################################################################
sub parse_lldata {

  my $filename = shift;

  my $current_line;
  my $raw_line;
  my $line_num=1;
  my $frame_valid=0;

  my @fields;
  my @data;
  my $dwidth;
  my $remwidth;

  my $d;
  my $sof_n;
  my $eof_n;
  my $src_rdy_n;
  my $rem_enc;

  open (INFILE, "$filename") or
    die "Couldn't open file " . "$filename: $!\n\n";

  while ($current_line=<INFILE>) {
    my $i;
    $raw_line = $current_line;

    chomp($current_line);         #Trim trailing newline
    $current_line =~ s/\t+/ /g;   #Convert all tabs to single space
    $current_line =~ s/\s+/ /g;   #Convert duplicate spaces to 1 space
    $current_line =~ s/^\s+//;    #Trim whitespace from beginning of line
    $current_line =~ s/\s+$//;    #Trim whitespace from end of line

    if ( length($current_line) > 0 && !($current_line =~ /^\/\//) ) {
      @fields = split(" ", $current_line);

      if (@fields==7) {
        $d          = $fields[0];
        $sof_n      = $fields[1];
        $eof_n      = $fields[2];
        $src_rdy_n  = $fields[5];
        $rem_enc    = oct("0b" . $fields[6]);

        if ($frame_valid == 0) {  # if not inside a frame...

          # check to see if this line contains sof_n==0 and src_rdy_n==0
          if ($sof_n==0 && $src_rdy_n==0) {
            $frame_valid = 1;
            $dwidth   = (length($d))/2 * 8;
            $remwidth = log($dwidth/8)/log(2);  # assume binary encoded REM

            #print OUTFILE "$inputfile1:\n".
            #              "  Found sof_n==0 :\n".
            #              "    dwidth = ".$dwidth."-bit\n".
            #              "    rwidth = ".$remwidth."-bit\n";
          }
        }

        if ($frame_valid) {
          # check that REM is valid - TODO: not sure if this should be here???
          #if ($eof_n==1 && !($rem_enc == (2**$remwidth-1)) ) {
          #  print OUTFILE "FAIL:$filename:$line_num: Invalid REM value, $rem_enc.\n";
          #  die "ERROR:$filename:$line_num: Invalid REM value, $rem_enc.\n";
          #}

          # now we know that the REM will always be 2^$remwidth-1 unless we are
          # are at the last data cycle
          my $term_count = ($eof_n==0) ? $rem_enc : 2**$remwidth-1;
          for ($i=0 ; $i <= $term_count ; $i++) {
            push @data, substr($d, $i*2, 2);
          }

          if ($eof_n==0) {
            $frame_valid = 0;
          }
        }
      }
    }
    $line_num++;
  }
  close(INFILE);
  return @data;
}
