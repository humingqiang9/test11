#!/usr/bin/perl
use strict;
use warnings;

# Define the log file path
my $log_file = '/workspace/sample.log';

# Initialize counter
my $error_count = 0;

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

# Read the file line by line
while (my $line = <$fh>) {
    # Check if the line contains the word 'ERROR'
    if ($line =~ /ERROR/) {
        $error_count++;
    }
}

# Close the file handle
close($fh);

# Print the total count of errors
print "Total number of errors found: $error_count\n";

# Optionally, write the result to another file
my $output_file = '/workspace/error_count_result.txt';
open(my $out_fh, '>', $output_file) or die "Could not open output file '$output_file': $!";
print $out_fh "Log File: $log_file\n";
print $out_fh "Total Errors: $error_count\n";
close($out_fh);

print "Result also saved to $output_file\n";