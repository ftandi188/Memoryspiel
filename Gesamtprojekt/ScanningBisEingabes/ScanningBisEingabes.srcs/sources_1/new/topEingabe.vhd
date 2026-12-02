library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity topEingabe is
    port ( 
        clk             :   in std_logic;
        
        en_scan         :   in std_logic;
        reset_cntrE     :   in std_logic;
        
        read_addressE   :   out std_logic_vector (5 downto 0);
        write_addressE  :   out std_logic_vector (5 downto 0);
        
        inc_readE       :   in std_logic;
        eingabe_comp    :   out std_logic_vector (3 downto 0);
        
        spalten_out     :   out std_logic_vector (3 downto 0);
        zeilen_in       :   in std_logic_vector (3 downto 0)
    );
end topEingabe;


architecture Behavioral of topEingabe is
    signal intern_spalten   : std_logic_vector(3 downto 0);

    signal key_valid  : std_logic;
    signal key_code   : std_logic_vector(3 downto 0);
    signal en_store   : std_logic;
    
    signal inc_writeE : std_logic;
    signal intern_read_address  : std_logic_vector(5 downto 0);
    signal intern_write_address : std_logic_vector(5 downto 0);
begin

u_scanning : entity work.Scanning
port map(
    clk         => clk,
    en_scan     => en_scan,
    spalten     => intern_spalten
);

u_auswertung : entity work.Auswertung
port map(
    clk         => clk,
    spalten     => intern_spalten,
    zeilen      => zeilen_in,
    key_code    => key_code,
    key_valid   => key_valid
);

u_entprellung : entity work.Entprellung
port map(
    clk         => clk,
    key_valid   => key_valid,
    key_code    => key_code,
    en_store    => en_store
);

u_eingabespeicher : entity work.Eingabespeicher
port map(
    clk             => clk,
    en_store        => en_store,
    key_code        => key_code,
    write_addressE  => intern_write_address,
    read_addressE   => intern_read_address,
    inc_writeE      => inc_writeE,
    data_outE       => eingabe_comp
);

u_eingabeadressierung : entity work.eingabe_adressierung
port map(
    clk             => clk,
    reset_cntrE     => reset_cntrE,
    inc_writeE      => inc_writeE,
    inc_readE       => inc_readE,
    read_addressE   => intern_read_address,
    write_addressE  => intern_write_address
);

read_addressE  <= intern_read_address;  --Output beschreiben
write_addressE <= intern_write_address; --Output beschreiben

spalten_out <= intern_spalten;      --Output beschreiben (zum Tastenfeld)

end Behavioral;