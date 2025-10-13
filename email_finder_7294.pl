#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given string using a regular expression.

my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @.com or valid.person@domain.co.uk';

# Regular expression to match email addresses
# It looks for:
# - One or more word characters, dots, or hyphens before the @
# - The @ symbol
# - One or more word characters or hyphens for the domain name
# - A dot
# - A top-level domain of 2 or more letters
my @emails = $text =~ /[\w\.\-]+@[\w\-]+\.[\w\-]+/g;

print "Found the following email addresses:\n";
foreach my $email (@emails) {
    print " - $email\n";
}