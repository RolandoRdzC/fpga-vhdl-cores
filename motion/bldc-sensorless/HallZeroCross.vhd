library IEEE;
use IEEE.std_logic_1164.all;

entity HallZeroCross is		 
	port (
	RST : in std_logic;
	CLK : in std_logic;
	PHA : in std_logic; 
	PHB : in std_logic; 
	PHC : in std_logic;
	ZCR : out std_logic
	);
end HallZeroCross;

architecture Behavioral of HallZeroCross is	  
signal Ap, An : std_logic_vector(2 downto 0);	   
signal Bp, Bn : std_logic_vector(2 downto 0);
signal Cp, Cn : std_logic_vector(2 downto 0);
begin
	Combinational : process (Ap, Bp, Cp, PHA, PHB, PHC)
	begin
		An <= Ap(1 downto 0) & PHA;
		Bn <= Bp(1 downto 0) & PHB;
		Cn <= Cp(1 downto 0) & PHC;	
		ZCR <= (Ap(2) XOR Ap(1)) XOR (Bp(2) XOR Bp(1)) XOR (Cp(2) XOR Cp(1));  
	end process Combinational;
	
	Sequential : process(RST , CLK)
	begin 	  
		if RST <= '0' then 
			Ap <= "000";   
			Bp <= "000";
			Cp <= "000"; 
		elsif CLK'event and CLK = '1' then 
			Ap <= An;
			Bp <= Bn;
			Cp <= Cn;
		end if;
	end process Sequential;
end Behavioral;
