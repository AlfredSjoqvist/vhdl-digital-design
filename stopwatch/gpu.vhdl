library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity gpu is
  port(visningslage : in std_logic;
       minut_10, minut_1, sekund_10, sekund_1, hundradel_10, hundradel_1 : in unsigned(3 downto 0);
       dispselect : in unsigned(1 downto 0);
       digit : out std_logic_vector(0 to 7));
end entity;

architecture disp of gpu is
  signal leftmost, leftmid, rightmid, rightmost : unsigned(3 downto 0); -- Each element of the display.
  signal current : unsigned(3 downto 0); -- Currently updated digit.

begin
  -- Display mode selection.
  leftmost  <= sekund_10    when visningslage = '0' else minut_10;
  leftmid   <= sekund_1     when visningslage = '0' else minut_1;
  rightmid  <= hundradel_10 when visningslage = '0' else sekund_10;
  rightmost <= hundradel_1  when visningslage = '0' else sekund_1;

  -- Display multiplexing.
  with dispselect select
    current <= rightmost when "00",
               rightmid  when "01",
               leftmid   when "10",
               leftmost  when "11",
               "1111"    when others; -- Causes digit to be off, see below.

  -- Conversion from binary to 7-segment.
  with current select
    digit <= "11111101" when "0000", -- 0
             "01100001" when "0001", -- 1
             "11011011" when "0010", -- 2
             "11110011" when "0100", -- 3
             "01100111" when "0011", -- 4
             "10110111" when "0101", -- 5
             "10111111" when "0110", -- 6
             "11100001" when "0111", -- 7
             "11111111" when "1000", -- 8
             "11110111" when "1001", -- 9
             "00000000" when others; -- Off for others.
end architecture;
