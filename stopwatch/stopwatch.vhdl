library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity stopwatch is
  port(clk, reset : in std_logic; -- clk is "fast enough". reset is active high.
       hundradelspuls : in std_logic;
       muxfrekvens   : in std_logic; -- tic for multiplexing the display.
       start_stopp : in std_logic;
       nollstallning : in std_logic; -- restart from 00:00:00
       visningslage : in std_logic; -- 1:show min/sec. 0: show sec/centisec
       display : out unsigned(1 downto 0); -- 0=rightmost
       digit : out std_logic_vector(0 to 7); -- 0=A, 1=B, ..., 6=G, 7=DP
       raknar : out std_logic); -- Connected to a LED
end entity;

architecture rtl of stopwatch is
  signal visningslage_sync : std_logic := '0';
  signal start_stopp_old, hundradelspuls_old, muxfrekvens_old, nollstallning_old : std_logic := '0';
  signal is_running : std_logic := '0';
  signal dispselect : unsigned(1 downto 0) := "00";
  signal minut_10, minut_1, sekund_10, sekund_1, hundradel_10, hundradel_1 : unsigned(3 downto 0) := "0000";
  signal leftmost, leftmid, rightmid, rightmost : unsigned(3 downto 0); -- Each element of the display.
  signal current : unsigned(3 downto 0); -- Currently updated digit.
begin

  display <= dispselect;
  raknar <= is_running;
  -- Counters



  -- Display mode selection.
  leftmost  <= sekund_10    when visningslage_sync = '0' else minut_10;
  leftmid   <= sekund_1     when visningslage_sync = '0' else minut_1;
  rightmid  <= hundradel_10 when visningslage_sync = '0' else sekund_10;
  rightmost <= hundradel_1  when visningslage_sync = '0' else sekund_1;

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
             "11110011" when "0011", -- 3
             "01100111" when "0100", -- 4
             "10110111" when "0101", -- 5
             "10111111" when "0110", -- 6
             "11100001" when "0111", -- 7
             "11111111" when "1000", -- 8
             "11110111" when "1001", -- 9
             "00000000" when others; -- Off for others.

  process(clk, reset) begin
    if reset = '1' then
      is_running <= '0';
      minut_10 <= "0000";
      minut_1 <= "0000";
      sekund_10 <= "0000";
      sekund_1 <= "0000";
      hundradel_10 <= "0000";
      hundradel_1 <= "0000";
    elsif rising_edge(clk) then
      if (nollstallning and (not nollstallning_old)) = '1' then
        minut_10 <= "0000";
        minut_1 <= "0000";
        sekund_10 <= "0000";
        sekund_1 <= "0000";
        hundradel_10 <= "0000";
        hundradel_1 <= "0000";
      elsif (is_running and hundradelspuls and (not hundradelspuls_old)) = '1' then
        
        if hundradel_1 = "1001" then
          hundradel_1 <= "0000";
          
          if hundradel_10 = "1001" then
            hundradel_10 <= "0000";
            
            if sekund_1 = "1001" then
              sekund_1 <= "0000";
              
              if sekund_10 = "0101" then
                sekund_10 <= "0000";
                
                if minut_1 = "1001" then
                  minut_1 <= "0000";
                  
                  if minut_10 = "0101" then
                    minut_10 <= "0000";
                  
                  else
                    minut_10 <= minut_10 + 1;
                  end if;
                  
                else
                  minut_1 <= minut_1 + 1;
                end if;
                
              else
                sekund_10 <= sekund_10 + 1;
              end if;

            else
              sekund_1 <= sekund_1 + 1;
            end if;

          else
            hundradel_10 <= hundradel_10 + 1;
          end if;

        else
          hundradel_1 <= hundradel_1 + 1;
        end if;


      end if;

      -- Sync inputs.
      visningslage_sync <= visningslage;

      -- Remember old start/stop value.
      start_stopp_old <= start_stopp;
      hundradelspuls_old <= hundradelspuls;
      muxfrekvens_old <= muxfrekvens;
      nollstallning_old <= nollstallning;

      -- Start or stop counting if necessary.
      if (start_stopp and (not start_stopp_old)) = '1' then
        is_running <= not is_running;
      end if;
      
      if (muxfrekvens and (not muxfrekvens_old)) = '1' then
        dispselect <= dispselect + 1;
      end if;

    end if;
  end process;
end architecture;