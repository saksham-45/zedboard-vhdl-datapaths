library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd_2_bin is
   port(
      bcd0:    in  std_logic_vector(3 downto 0);
      bcd1:    in  std_logic_vector(3 downto 0);
      bin_out: out std_logic_vector(7 downto 0)
   );
end bcd_2_bin;

architecture dataflow of bcd_2_bin is
   signal d0, d1: integer range 0 to 15;
begin
   d0 <= to_integer(unsigned(bcd0));
   d1 <= to_integer(unsigned(bcd1));

   -- legal BCD digits are 0-9; if either digit is A-F, drive all 1s
   bin_out <= std_logic_vector(to_unsigned(10*d1 + d0, 8))
              when (d0 <= 9 and d1 <= 9) else
              (others => '1');
end dataflow;
