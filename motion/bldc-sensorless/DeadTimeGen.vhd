library IEEE;
use ieee.std_logic_1164.all;

Entity DeadTimeGen is
    generic(
        DTCycles : integer := 10 -- Define el tiempo muerto (Ej: 10 ciclos a 100MHz = 100ns)
    );
    port(
        CLK  : in std_logic;
        RST  : in std_logic;
        XIN  : in std_logic;
        XOUT : out std_logic
    );
end DeadTimeGen;

architecture Behavioral of DeadTimeGen is
    signal Cn, Cp : std_logic_vector(DTCycles-1 downto 0);
    
    -- Constante de puros '1' para hacer la comparación más limpia y sin errores
    constant ALL_ONES : std_logic_vector(DTCycles-1 downto 0) := (others => '1');
begin
    combinational : process(XIN, Cp)
    begin
        -- Desplaza a la izquierda e inserta la nueva entrada
        Cn <= Cp(DTCycles-2 downto 0) & XIN;
        
        -- Si el registro está lleno de '1's, la salida se activa (Retardo al encender)
        if Cp = ALL_ONES then
            XOUT <= '1';
        else
            -- En cuanto entra un '0', la salida cae a '0' inmediatamente (Apagado rápido)
            XOUT <= '0';
        end if;
    end process combinational;

    Sequencial : process(CLK, RST)
    begin
        if RST = '0' then
            Cp <= (others => '0'); -- Sintaxis correcta para inicializar a cero
        elsif CLK'event and CLK = '1' then
            Cp <= Cn;
        end if;
    end process Sequencial;
    
end Behavioral;