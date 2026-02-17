--This code here is used to rearrange and segregate the received samples from RF ADC.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.STD_LOGIC_VECTOR.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Data_Ordering is
    Port (
        Clk     : in STD_LOGIC;
        WE_In   : in STD_LOGIC;
        
        
        Data_In : in STD_LOGIC_VECTOR (63 downto 0);
        
        
        WE_Out   : out STD_LOGIC;
        Data_Out : out STD_LOGIC_VECTOR (67 downto 0));
end Data_Ordering;

architecture Behavioral of Data_Ordering is


signal WE_S   : STD_LOGIC;
signal WE_S1   : STD_LOGIC;
signal WE_S2   : STD_LOGIC;
signal WE_Strobe_S   : STD_LOGIC;



begin

   WE_Latch : process(clk)
   
   begin
        if(rising_edge(Clk)) then
          WE_S        <= WE_In;
          WE_S1       <= WE_S;
          WE_S2       <= WE_S1;
          
       end if;
   end process;
   
WE_Strobe_S  <= WE_S1 and (not WE_S2);  

-- Adding Strobe signal as MSB to 2 samples, where it is high at the MSB for 
-- every 1k samples based on WE signal 

Data_Out(67 downto 0) <=   WE_Strobe_S & Data_In(15 downto 0)  & 
                            '0'         & Data_In(31 downto 16)  & 
                            '0'         & Data_In(47 downto 32)  & 
                            '0'         & Data_In(63 downto 48) ; 
                           
--Data_Out(135 downto 0) <=   WE_Strobe_S & Data_In(127 downto 112)   & 
--                            '0'         & Data_In(111 downto 96)  & 
--                            '0'         & Data_In(95 downto 80)  & 
--                            '0'         & Data_In(79 downto 64)  & 
--                            '0'         & Data_In(63 downto 48)  & 
--                            '0'         & Data_In(47 downto 32)  & 
--                            '0'         & Data_In(31 downto 16) & 
--                            '0'         & Data_In(15 downto 0);

WE_Out  <= WE_S1;

end Behavioral;
