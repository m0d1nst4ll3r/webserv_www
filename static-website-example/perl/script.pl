#!/usr/bin/perl

use strict;
use warnings;

my $length = $ENV{'CONTENT_LENGTH'} || 0;
my $body = '';

while ($length > 0) {
    my $read = read(STDIN, my $buffer, $length);
    last unless $read;
    $body .= $buffer;
    $length -= $read;
}

open(my $file, '>', 'test.txt') or die "Cannot open test.txt: $!";
print $file $body;
close($file) or die "Cannot close test.txt: $!";

print "Content-Type: text/plain\r\n\r\n";
print "Request body saved.\n";

