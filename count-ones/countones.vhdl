library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity countones is
  port(clk : in std_logic;
       reset : in std_logic;     -- active high
       startknapp : in std_logic;    -- active high
       cs1,cs2 : out std_logic; -- active low
       addr : out unsigned(3 downto 0); -- this is a number, and should be unsigned
       data : in std_logic_vector(3 downto 0); -- this is just a vector of bits
       LED : out std_logic;
       BCD2,BCD1,BCD0 : out unsigned(3 downto 0)); -- these are also numbers, BCD0 is least significant digit.
end entity;

architecture behav of countones is
  signal cntr : unsigned(7 downto 0) := to_unsigned(128, 8);
  signal startknapp_old : std_logic := '0';
  signal current : std_logic;
  signal num1, num10, num100 : unsigned(3 downto 0) := (others => '0');
  signal carry1, carry10 : std_logic;
begin

  LED <= not cntr(7);
  cs1 <= cntr(6);
  cs2 <= not cntr(6);
  addr <= cntr(5 downto 2);
  BCD2 <= num100;
  BCD1 <= num10;
  BCD0 <= num1;
  
  with cntr(1 downto 0) select
    current <= data(0) when "00",
               data(1) when "01",
               data(2) when "10",
               data(3) when others;

  process(clk, reset)
  begin
    if reset = '1' then
      cntr <= to_unsigned(128, 8);
    elsif rising_edge(clk) then
      startknapp_old <= startknapp;
      if (startknapp and (not startknapp_old)) = '1' then
        cntr  <= (others => '0');
      elsif (not cntr(7)) = '1' then
        cntr <= cntr + 1;
      end if;
    end if;  
  end process;

  carry1 <= '1' when num1 = "1001" and ((not cntr(7)) and current) = '1' else '0';
  carry10 <= '1' when num10 = "1001" and carry1 = '1' else '0';

  process(clk, reset)
  begin
    if reset = '1' then
      num1  <= (others => '0');
      elsif rising_edge(clk) then
        startknapp_old <= startknapp;
        if (startknapp and (not startknapp_old)) = '1' then
          num1 <= (others => '0');
        elsif (not cntr(7) and current) = '1' then
          if num1 = "1001" then
            num1 <= (others => '0');
          else
            num1 <= num1 + 1;
          end if;
      end if;
    end if;
  end process;

  process(clk, reset)
  begin
    if reset = '1' then
      num10 <= (others => '0');
      elsif rising_edge(clk) then
        startknapp_old <= startknapp;
        if (startknapp and (not startknapp_old)) = '1' then
          num10 <= (others => '0');
        elsif carry1 = '1' then
          if num10 = "1001" then
            num10 <= (others => '0');
          else
            num10 <= num10 + 1;
          end if;
      end if;
    end if;
  end process;

  process(clk, reset)
  begin
    if reset = '1' then
      num100  <= (others => '0');
      elsif rising_edge(clk) then
        startknapp_old <= startknapp;
        if (startknapp and (not startknapp_old)) = '1' then
          num100 <= (others => '0');
        elsif carry10 = '1' then
          if num100 = "1001" then
            num100 <= (others => '0');
          else
            num100 <= num100 + 1;
          end if;
      end if;
    end if;
  end process;

end architecture;

