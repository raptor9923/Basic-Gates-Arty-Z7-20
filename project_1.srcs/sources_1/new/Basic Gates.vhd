
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Basic_Gates is
Port 
( 
    a : in std_logic;
    b : in std_logic;
    or_o : out std_logic;
    and_o : out std_logic;
    xor_o : out std_logic;
    not_o : out std_logic);
end Basic_Gates;

architecture RTL of Basic_Gates is

begin
    or_o <= a or b;
    and_o <= a and b;
    xor_o <= a xor b;
    not_o <= not a;
end RTL;
