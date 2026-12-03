library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fa4b is
   port(
      a:    in  std_logic_vector(3 downto 0);
      b:    in  std_logic_vector(3 downto 0);
      cin:  in  std_logic;
      s:    out std_logic_vector(3 downto 0);
      cout: out std_logic
   );
end fa4b;

-- 4-bit ripple adder using four fa1b cells
architecture structural of fa4b is
   signal c1, c2, c3: std_logic;
begin
   -- instantiate four 1-bit full adders
   bit0_unit: entity work.fa1b(dataflow)
      port map(a=>a(0), b=>b(0), cin=>cin, s=>s(0), cout=>c1);
   bit1_unit: entity work.fa1b(dataflow)
      port map(a=>a(1), b=>b(1), cin=>c1,  s=>s(1), cout=>c2);
   bit2_unit: entity work.fa1b(dataflow)
      port map(a=>a(2), b=>b(2), cin=>c2,  s=>s(2), cout=>c3);
   bit3_unit: entity work.fa1b(dataflow)
      port map(a=>a(3), b=>b(3), cin=>c3,  s=>s(3), cout=>cout);
end structural;

-- treat a and b as unsigned words
architecture dataflow of fa4b is
   signal au, bu: unsigned(3 downto 0);
   signal cinu:   unsigned(0 downto 0);
   signal su:     unsigned(4 downto 0);
begin
   au      <= unsigned(a);
   bu      <= unsigned(b);
   cinu(0) <= cin;
   su      <= ('0' & au) + bu + cinu;
   s       <= std_logic_vector(su(3 downto 0));
   cout    <= su(4);
end dataflow;
