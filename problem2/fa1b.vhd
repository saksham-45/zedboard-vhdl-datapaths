library ieee;
use ieee.std_logic_1164.all;

entity fa1b is
   port(
      a:    in  std_logic;
      b:    in  std_logic;
      cin:  in  std_logic;
      s:    out std_logic;
      cout: out std_logic
   );
end fa1b;

architecture dataflow of fa1b is
begin
   s    <= a xor b xor cin;
   cout <= (a and b) or (cin and a) or (cin and b);
end dataflow;
