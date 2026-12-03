-- testbench for fa4b structural architecture
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fa4b_structural_testbench is
end fa4b_structural_testbench;

architecture tb_arch of fa4b_structural_testbench is
   signal a, b: std_logic_vector(3 downto 0);
   signal cin:  std_logic;
   signal s:    std_logic_vector(3 downto 0);
   signal cout: std_logic;

   function sl2i(x: std_logic) return integer is
   begin
      if x='1' then
         return 1;
      else
         return 0;
      end if;
   end function;
begin
   -- instantiate the circuit under test
   uut: entity work.fa4b(structural)
      port map(a=>a, b=>b, cin=>cin, s=>s, cout=>cout);

   -- test vector generator
   process
      variable exp: integer;
   begin
      -- test vector 1  0+0+0
      a <= "0000"; b <= "0000"; cin <= '0';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 1 failed" severity error;

      -- test vector 2  1+1+0
      a <= "0001"; b <= "0001"; cin <= '0';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 2 failed" severity error;

      -- test vector 3  1+1+1
      a <= "0001"; b <= "0001"; cin <= '1';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 3 failed" severity error;

      -- test vector 4  5+3+0
      a <= "0101"; b <= "0011"; cin <= '0';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 4 failed" severity error;

      -- test vector 5  5+3+1
      a <= "0101"; b <= "0011"; cin <= '1';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 5 failed" severity error;

      -- test vector 6  7+8+1
      a <= "0111"; b <= "1000"; cin <= '1';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 6 failed" severity error;

      -- test vector 7  10+5+1
      a <= "1010"; b <= "0101"; cin <= '1';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 7 failed" severity error;

      -- test vector 8  15+0+0
      a <= "1111"; b <= "0000"; cin <= '0';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 8 failed" severity error;

      -- test vector 9  0+15+1
      a <= "0000"; b <= "1111"; cin <= '1';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 9 failed" severity error;

      -- test vector 10  15+15+0
      a <= "1111"; b <= "1111"; cin <= '0';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 10 failed" severity error;

      -- test vector 11  15+15+1
      a <= "1111"; b <= "1111"; cin <= '1';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 11 failed" severity error;

      -- test vector 12  9+6+0
      a <= "1001"; b <= "0110"; cin <= '0';
      wait for 200 ns;
      exp := to_integer(unsigned(a))+to_integer(unsigned(b))+sl2i(cin);
      assert to_integer(unsigned(cout & s))=exp
         report "fa4b structural vector 12 failed" severity error;

      -- terminate simulation
      assert false
         report "Simulation Completed"
         severity failure;
   end process;
end tb_arch;
