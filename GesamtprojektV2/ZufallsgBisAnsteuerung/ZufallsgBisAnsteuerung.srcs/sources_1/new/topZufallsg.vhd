library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity topZufallsg is
Port ( 
    clk             : in std_logic;

    en_random       : in std_logic;     --von FSM
    store_random    : in std_logic;     --von FSM
    reset_cntrS     : in std_logic;     --von FSM
    en_LED          : in std_logic;     --von FSM
    
    change_pl       : in std_logic;     --von FSM
    
    inc2_readS      : in std_logic;     --von Komparator
    
    sequenz_comp    : out std_logic_vector (3 downto 0);    --zu Komparator
    read_addressS   : out std_logic_vector (5 downto 0);    --zu FSM
    write_addressS  : out std_logic_vector (5 downto 0);    --zu FSM
    
    ledspalte3: out std_logic;
    ledspalte2: out std_logic;
    ledspalte1: out std_logic;
    ledspalte0: out std_logic;
 
    ledzeile3: out std_logic;
    ledzeile2: out std_logic;
    ledzeile1: out std_logic;
    ledzeile0: out std_logic
    );
end topZufallsg;

architecture Behavioral of topZufallsg is
    signal LEDout       : std_logic_vector(3 downto 0);
    signal inc_writeS   : std_logic;
    signal inc1_readS   : std_logic;
    
    signal sequenz_matrix   : std_logic_vector(3 downto 0);
    
    signal read_addressS_int    : std_logic_vector(5 downto 0);
    signal write_addressS_int   : std_logic_vector(5 downto 0);
begin

u_zufallsg : entity work.Zufallsgenerator
port map(
    clk         => clk,
    en_random   => en_random,
    LEDout      => LEDout
);

u_Sequenzadressierung   : entity work.Sequenzadressierung
port map(
    clk             => clk,
    read_addressS   => read_addressS_int,
    write_addressS  => write_addressS_int,
    reset_cntrS     => reset_cntrS,
    inc_writeS      => inc_writeS,
    inc1_readS      => inc1_readS,
    inc2_readS      => inc2_readS
);

u_Sequenzspeicher   : entity work.Sequenzspeicher
port map(
    clk             => clk,
    LEDout          => LEDout,
    store_random    => store_random,
    read_addressS   => read_addressS_int,
    write_addressS  => write_addressS_int,
    inc_writeS      => inc_writeS,
    sequenz_comp    => sequenz_comp,
    matrix_ans      => sequenz_matrix
);

u_AnsteuerungMatrix : entity work.AnsteuerungLEDMatrix
port map(
    clk             => clk,
    en_LED          => en_LED,
    change_pl       => change_pl,
    matrix_ans      => sequenz_matrix,
    inc1_readS      => inc1_readS,
    
    ledspalte3      => ledspalte3,
    ledspalte2      => ledspalte2,
    ledspalte1      => ledspalte1,
    ledspalte0      => ledspalte0,
 
    ledzeile3       => ledzeile3,
    ledzeile2       => ledzeile2,
    ledzeile1       => ledzeile1,
    ledzeile0       => ledzeile0
);

read_addressS <= read_addressS_int;
write_addressS <= write_addressS_int;

end Behavioral;
