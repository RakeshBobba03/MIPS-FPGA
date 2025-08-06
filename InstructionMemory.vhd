library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
USE IEEE.numeric_std.all;  

entity Instruction_Memory is
port (
 pc: in std_logic_vector(31 downto 0);
 im_instruction: out  std_logic_vector(31 downto 0)
);
end Instruction_Memory;

architecture Behavioral of Instruction_Memory is
signal rom_addr: std_logic_vector(31 downto 0);

 type ROM_type is array (0 to 20 ) of std_logic_vector(31 downto 0);
 constant rom_data: ROM_type:=(
   0 =>  "00000000011000100000000000100000", --[add r3,r2,r0]
   1 =>  "00000000000000100000000000100000", --[add r0,r2,r0]
	2 =>  "00000000011000100000000000100000", --[add r3,r2,r0]
	3 =>  "00000000000000000000000000000000", -- nop
   4 =>  "00000000000000100000000000100000", --[add r0,r2,r0]
	5 =>  "00000000000000000000000000000000", -- nop
	6 =>  "10100000000000000000000000000100", --[sb r0,4(r0)]
	7 =>  "00000000000000000000000000000000", -- nop
	8 => "10001100000000000000000000000100", --[lw r0,4(r0)]
	9 =>  "00000000000000000000000000000000", -- nop
	10 =>  "00000000000000000000000000000000", -- nop
	11 =>  "00000000000000100000000000100000", --[add r0,r2,r0]
	12 =>  "00000000000000000000000000000000", -- nop
	13 =>  "00000000000000000000000000000000", -- nop
	14 => "10100000000000000000000000000101", --[sb r0,5(r0)]
	15 =>  "00000000000000000000000000000000", -- nop
   16 => "10001100000000000000000000000101", --[lw r0,5(r0)]
   others => x"00000000"

  );
begin


  im_instruction <= rom_data(to_integer(unsigned(pc)));

end Behavioral;