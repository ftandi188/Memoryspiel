library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Sequenzadressierung is
Port 
(
       clk              : in STD_LOGIC;

       inc_writeS       : in STD_LOGIC; 
       inc1_readS       : in STD_LOGIC;
       inc2_readS       : in STD_Logic;
       reset_cntrS      : in STD_LOGIC;
       
  
       read_addressS     : out STD_LOGIC_VECTOR(5 downto 0);
       write_addressS    : out STD_LOGIC_VECTOR(5 downto 0)  
);
end Sequenzadressierung;



architecture Behavioral of Sequenzadressierung is
    signal read_cnt  : unsigned(5 downto 0) := (others => '0');
    signal write_cnt : unsigned(5 downto 0) := (others => '0');
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if reset_cntrS = '1' then            -- Reset hat Vorrang
                read_cnt  <= (others => '0');
                write_cnt <= (others => '0');
            else
                if inc_writeS = '1' then
                    write_cnt <= write_cnt + 1;  -- 63 -> 0 automatisch
                end if;
                if inc1_readS = '1' or inc2_readS = '1' then
                    read_cnt <= read_cnt + 1;
                end if;
            end if;
        end if;
    end process;

    read_addressS  <= std_logic_vector(read_cnt);
    write_addressS <= std_logic_vector(write_cnt);

end Behavioral;