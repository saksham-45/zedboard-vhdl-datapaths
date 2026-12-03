Illegal BCD inputs

bcd0 and bcd1 are only valid for 0 through 9.
If either nibble is 1010-1111 (A-F), bin_out is set to 11111111.
Otherwise bin_out is the binary value of 10*bcd1 + bcd0
(example: 01000011 -> 00101011).
