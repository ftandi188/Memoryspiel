library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity toptop is
    port ( 
        clk         : in std_logic;
        
        sig_begin   : in std_logic;
        
        seg :   out std_logic_vector (6 downto 0);
        an  :   out std_logic_vector (7 downto 0);
        
        ledspalte3: out std_logic;
        ledspalte2: out std_logic;
        ledspalte1: out std_logic;
        ledspalte0: out std_logic;
 
        ledzeile3: out std_logic;
        ledzeile2: out std_logic;
        ledzeile1: out std_logic;
        ledzeile0: out std_logic;
        
        spalten_out     :   out std_logic_vector (3 downto 0);
        zeilen_in       :   in std_logic_vector (3 downto 0)
    );
end toptop;


architecture Behavioral of toptop is
    signal en_random        : std_logic;
    signal store_random     : std_logic;
    signal reset_cntrS      : std_logic;
    signal en_LED           : std_logic;
    signal inc2_readS       : std_logic;
    signal sequenz_comp     : std_logic_vector(3 downto 0);
    signal intern_read_addressS : std_logic_vector(5 downto 0);
    signal intern_write_addressS: std_logic_vector(5 downto 0);
    signal intern_read_addressE : std_logic_vector(5 downto 0);
    signal intern_write_addressE: std_logic_vector(5 downto 0);
    
    signal intern_change_pl : std_logic;
    
    signal en_komp          : std_logic;
    signal equal            : std_logic;
    signal inc_cntr         : std_logic;
    signal en_player1       : std_logic;
    signal en_player2       : std_logic;
    signal reset_cntrE      : std_logic;
    signal en_scan          : std_logic;
    signal en_7seg          : std_logic;
    signal reset_cntrR      : std_logic;
    
    signal inc_readE        : std_logic;
    signal eingabe_comp     : std_logic_vector (3 downto 0);
    
begin

u_topZufallsg : entity work.topZufallsg
port map(
    clk             => clk,

    en_random       => en_random,
    store_random    => store_random,
    reset_cntrS     => reset_cntrS,
    en_LED          => en_LED,
    
    inc2_readS      => inc2_readS,
    
    sequenz_comp    => sequenz_comp,
    read_addressS   => intern_read_addressS,
    write_addressS  => intern_write_addressS,
    
    change_pl       => intern_change_pl,
    
    ledspalte3  => ledspalte3,
    ledspalte2  => ledspalte2,
    ledspalte1  => ledspalte1,
    ledspalte0  => ledspalte0,
 
    ledzeile3   => ledzeile3,
    ledzeile2   => ledzeile2,
    ledzeile1   => ledzeile1,
    ledzeile0   => ledzeile0
);

u_Zustandsautomat : entity work.Zustandsautomat
port map(
    clk             => clk,
    sig_begin       => sig_begin,
    en_random       => en_random,
    store_random    => store_random,
    reset_cntrS     => reset_cntrS,
        
    read_addressS   => intern_read_addressS,
    write_addressS  => intern_write_addressS,
    
    change_pl       => intern_change_pl,
        
    en_LED          => en_LED,
    en_komp         => en_komp,
    equal           => equal,
        
    inc_cntr        => inc_cntr,
    en_player1      => en_player1,
    en_player2      => en_player2,
    
    read_addressE   => intern_read_addressE,
    write_addressE  => intern_write_addressE,
    reset_cntrE     => reset_cntrE,
        
    en_scan         => en_scan,
    en_7seg         => en_7seg,
    reset_cntrR     => reset_cntrR
);

u_topEingabe : entity work.topEingabe
port map(
    clk             => clk,
        
    en_scan         => en_scan,
    reset_cntrE     => reset_cntrE,
        
    read_addressE   => intern_read_addressE,
    write_addressE  => intern_write_addressE,
        
    inc_readE       => inc_readE,
    eingabe_comp    => eingabe_comp,
        
    spalten_out     => spalten_out,
    zeilen_in       => zeilen_in
);


u_Komparator : entity work.Komparator
port map(
    clk             => clk,
    en_komp         => en_komp,
    sequenz_comp    => sequenz_comp,
    eingabe_comp    => eingabe_comp,
    
    equal       => equal,
    inc2_readS  => inc2_readS,
    inc_readE   => inc_readE
);


u_topsegment : entity work.topsegment
port map(
    clk         => clk,
        
    inc_cntr    => inc_cntr,
    en_player1  => en_player1,
    en_player2  => en_player2,
    reset_cntrR => reset_cntrR,
        
    en_7seg     => en_7seg,
        
    seg     => seg,
    an      => an
);


end Behavioral;