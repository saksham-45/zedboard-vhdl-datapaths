-- testbench for fa1b
library ieee;
use ieee.std_logic_1164.all;

entity fa1b_testbench is
end fa1b_testbench;

architecture tb_arch of fa1b_testbench is
   signal a, b, cin: std_logic;
   signal s, cout:   std_logic;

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
   uut: entity work.fa1b(dataflow)
      port map(a=>a, b=>b, cin=>cin, s=>s, cout=>cout);

   -- test vector generator
   process
      variable t: integer;
   begin
      -- test vector 1
      a <= '0'; b <= '0'; cin <= '0';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 1 failed" severity error;

      -- test vector 2
      a <= '0'; b <= '0'; cin <= '1';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 2 failed" severity error;

      -- test vector 3
      a <= '0'; b <= '1'; cin <= '0';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 3 failed" severity error;

      -- test vector 4
      a <= '0'; b <= '1'; cin <= '1';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 4 failed" severity error;

      -- test vector 5
      a <= '1'; b <= '0'; cin <= '0';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 5 failed" severity error;

      -- test vector 6
      a <= '1'; b <= '0'; cin <= '1';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 6 failed" severity error;

      -- test vector 7
      a <= '1'; b <= '1'; cin <= '0';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 7 failed" severity error;

      -- test vector 8
      a <= '1'; b <= '1'; cin <= '1';
      wait for 200 ns;
      t := sl2i(a)+sl2i(b)+sl2i(cin);
      assert sl2i(s)=t mod 2 and sl2i(cout)=t/2
         report "fa1b vector 8 failed" severity error;

      -- terminate simulation
      assert false
         report "Simulation Completed"
         severity failure;
   end process;
end tb_arch;
