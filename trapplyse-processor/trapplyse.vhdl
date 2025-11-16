library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity trapplyse is
	port(clk, reset : in std_logic; -- clk is 1 Hz. reset is active high.
	     x0 : in std_logic;
		 x1 : in std_logic;
	     u : out std_logic;
	     tidkvar : out unsigned(3 downto 0));
end entity;

architecture behav of trapplyse is
	signal x0_sync, x0_old, x1_sync, x1_old, chg : std_logic := '0';
	signal cntr : unsigned(3 downto 0) := "0000";
begin
	process(clk) begin

		if reset = '1' then
			cntr <= "0000";

		elsif rising_edge(clk) then
			x0_sync <= x0;
			x1_sync <= x1;
			x0_old <= x0_sync;
			x1_old <= x1_sync;

			if chg = '1' then
				if cntr = "0000" then
					cntr <= "1111";
				else
					cntr <= "0000";
				end if;
			elsif cntr /= "0000" then
				cntr <= cntr - 1;
			end if;

		end if;

	end process;

	u <= '0' when cntr = "0000" else '1';
	tidkvar <= cntr;
	chg <= (x0_sync xor x0_old) or (x1_sync xor x1_old);
end architecture;
