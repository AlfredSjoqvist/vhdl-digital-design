library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity timer is
	port(clk, reset : in std_logic; -- clk is 1 Hz. Reset is active high.
	     startknapp : in std_logic; -- Active high.
	     alarm : out std_logic;
	     tidkvar : out unsigned(3 downto 0));
end entity;

architecture behav of timer is

component sensor is
  port(clk, input : in std_logic;
       output : out std_logic);
end component;

signal start_pulse, start_old : std_logic := '0';
signal cntr : unsigned(3 downto 0) := "0000";

begin
  input_sensor : sensor port map(clk, startknapp, start_pulse);

  process(clk, reset) begin
    if reset = '1' then
      cntr <= "0000";
    elsif rising_edge(clk) then
      if (start_pulse = '1') and (cntr = "0000") then
        cntr <= "1000";
      elsif cntr /= "0000" then
        cntr <= cntr - 1;
      end if;
    end if;
  end process;
  
  alarm <= '1' when cntr = "0000" else '0';
  tidkvar <= cntr;
end architecture;
