#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. Invalid: @.com";

# Regular expression to find email addresses
# It looks for:
# - One or more word characters, dots, or hyphens (\w, \., \-)
# - Followed by an @ symbol
# - Followed by one or more word characters or hyphens
# - Followed by a dot
# - Followed by one or more word characters or hyphens
# The outer parentheses make it capture the whole match defined by the preceding part
my @emails = $text =~ /([\w\.\-]+@[\w\-]+\.[\w\-]+)/g;

print "Found emails: @emails\n";

# You can also print them individually
foreach my $email (@emails) {
    print "Email: $email\n";
}
