library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sensor is
  port(clk, input : in std_logic;
       output : out std_logic);
end entity;

architecture func of sensor is
signal input_old : std_logic;
begin
  process(clk) begin
    if rising_edge(clk) then
      input_old <= input;
      output <= input and not input_old;
    end if;
  end process;

end architecture;
