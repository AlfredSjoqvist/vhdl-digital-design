library ieee;
use ieee.std_logic_1164.all;

entity comb_lock is
	port(clk, reset : in std_logic; -- clk is "fast enough". reset is active high.
	     x1 : in std_logic; -- x1 is left
	     x0 : in std_logic; -- x0 is right
	     u : out std_logic);
end entity;

architecture behav of comb_lock is
	signal q1, q0, x1s, x0s : std_logic;
begin

	process(clk) begin
		if rising_edge(clk) then
			x1s <= x1;
			x0s <= x0;
		end if;
	end process;

	process(clk) begin
		if reset = '1' then
			q1 <= '0';
                        q0 <= '0';
		elsif rising_edge(clk) then
			q1 <= (x0s and q1) or (not x1s and x0s and q0) or (x1s and q1 and q0);
			q0 <= (not x1s and not x0s) or (q1 and q0) or (x1s and x0s and q1);
		end if;
	end process;

	u <= (x0s and q1 and q0) or (x1s and q1 and q0) or (x1s and x0s and q1);
end architecture;

