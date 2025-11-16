-- Generic counter.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
  generic(max : integer; -- Max number to count to.
          n_bits : integer); -- How many bits in counter.

  port(cin : in std_logic;
       cout : out std_logic;
       reset : in std_logic; -- reset is active high.
       u : out unsigned(n_bits - 1 downto 0));
end entity;

architecture behav of counter is
  signal cntr : unsigned(n_bits - 1 downto 0) := (others => '0');
begin
	
  -- Implement the internal counter, cntr:
  process(cin, reset) begin
    if reset = '1' then
      cntr <= (others => '0');
    elsif rising_edge(cin) then
      if cntr = to_unsigned(max, n_bits) then
        cout <= '1';
        cntr <= (others => '0');
      elsif cin = '1' then
        cout <= '0';
        cntr <= cntr + 1;
      end if;
    end if;
  end process;
	
  -- Connect the counter to the u output:
  u <= cntr;
end architecture;
