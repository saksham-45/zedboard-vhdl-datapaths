-- testbench for bcd_2_bin
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd_2_bin_testbench is
end bcd_2_bin_testbench;

architecture tb_arch of bcd_2_bin_testbench is
   signal bcd0:    std_logic_vector(3 downto 0) := "0000";
   signal bcd1:    std_logic_vector(3 downto 0) := "0000";
   signal bin_out: std_logic_vector(7 downto 0);
begin
   -- instantiate the circuit under test
   uut: entity work.bcd_2_bin(dataflow)
      port map(bcd0=>bcd0, bcd1=>bcd1, bin_out=>bin_out);

   -- test vector generator
   process
      variable d0, d1, exp: integer;
   begin
      -- test vector 1  example from the assignment: 43
      bcd1 <= "0100"; bcd0 <= "0011";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 1 failed" severity error;

      -- test vector 2  00
      bcd1 <= "0000"; bcd0 <= "0000";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 2 failed" severity error;

      -- test vector 3  99
      bcd1 <= "1001"; bcd0 <= "1001";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 3 failed" severity error;

      -- test vector 4  25
      bcd1 <= "0010"; bcd0 <= "0101";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 4 failed" severity error;

      -- test vector 5  10
      bcd1 <= "0001"; bcd0 <= "0000";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 5 failed" severity error;

      -- test vector 6  09
      bcd1 <= "0000"; bcd0 <= "1001";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 6 failed" severity error;

      -- test vector 7  90
      bcd1 <= "1001"; bcd0 <= "0000";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 7 failed" severity error;

      -- test vector 8  78
      bcd1 <= "0111"; bcd0 <= "1000";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 8 failed" severity error;

      -- test vector 9  illegal bcd0 = A
      bcd1 <= "0000"; bcd0 <= "1010";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 9 failed" severity error;

      -- test vector 10  illegal bcd1 = F
      bcd1 <= "1111"; bcd0 <= "0000";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 10 failed" severity error;

      -- test vector 11  both illegal
      bcd1 <= "1100"; bcd0 <= "1011";
      wait for 200 ns;
      d0 := to_integer(unsigned(bcd0));
      d1 := to_integer(unsigned(bcd1));
      if d0<=9 and d1<=9 then
         exp := 10*d1 + d0;
      else
         exp := 255;
      end if;
      assert to_integer(unsigned(bin_out))=exp
         report "bcd_2_bin vector 11 failed" severity error;

      -- terminate simulation
      assert false
         report "Simulation Completed"
         severity failure;
   end process;
end tb_arch;
