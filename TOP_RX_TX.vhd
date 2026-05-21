 --------------------------------------------------------------------------------
-- InstituciÃ³n : Instituto PolitÃ©cnico Nacional (IPN) - UPIITA
-- Proyecto    : PRACTICA_05_PTO_05_INCISO_01
-- Archivo     : TOP_RX.vhd
-- DescripciÃ³n : COMUNICACION RX & TX MEDIANTE EL PROTOCOLO RS32 EM 2 FPGAS
-- PENDIENTE
--
--
-- Autor       : ARREGUÃN HERNÃNDEZ JULIO DAVID
-- Fecha       : 17/05/2026
--------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



--********************************************************
--      Descripcion de la entidad (Entradas y salidas) 
--********************************************************

entity TOP_RX_TX is
    Port (
        CLK    : in  STD_LOGIC;
        RX_IN : in STD_LOGIC;
        TX_OUT : out STD_LOGIC;
        LEDS : out STD_LOGIC_VECTOR(7 DOWNTO 0);
        SWITCHES : in STD_LOGIC_VECTOR(7 DOWNTO 0);
        DEBUGEO : OUT STD_LOGIC
    );
end TOP_RX_TX;



--*********************************************************
--                      Estructura 
--********************************************************
architecture Structural of TOP_RX_TX is

---------------------------------------
--	   DECLARACIÃ“N DE COMPONENTES
---------------------------------------

    component RX_RECEIVER
        Port (
            CLK : in STD_LOGIC;
			RX_IN : in STD_LOGIC;-- ENTRADA (BUS DE DATOS)
			E : out STD_LOGIC_VECTOR(7 DOWNTO 0)); -- REGISTRO PARA MOSTRAR LOS DATOS
    end component;

    component TX_TRASMITTER is
    Port (  CLK : in STD_LOGIC;
		    RESET : in STD_LOGIC;
		    D : in STD_LOGIC_VECTOR(7 DOWNTO 0); -- REGISTRO PARA ENVIAR DATOS
		    SEND : in STD_LOGIC;	-- BIT PARA INICIAR EL ENVÃO DE DATOS
            TX_OUT : out STD_LOGIC);-- SALIDA (BUS DE DATOS)
    end component;

    
    component CLK_SEND
        Port (
            CLK : in STD_LOGIC;
		    OUT_CLK : out STD_LOGIC);	-- BIT PARA INICIAR EL ENVÃO DE DATOS
    end component;
    
----------------------------------------------------------
--          Constantes y SeÃ±ales por Proceso
----------------------------------------------------------

SIGNAL CLK_SIGNAL : STD_LOGIC;


begin

----------------------------------------------------------
--               CONEXION DE COMPONENTES
----------------------------------------------------------

    RX_UART : RX_RECEIVER
    port map (
        CLK => CLK,
		RX_IN => RX_IN, 
		E => LEDS	
        );



    TX_UART : TX_TRASMITTER
    port map (
        CLK => CLK,
		RESET => '0',
		D => SWITCHES, --Conectamos entrada de datos a la salida del JOYSTICK_DRIVER
		SEND => CLK_SIGNAL,	--Conectamos a SEND un Reloj para comandar en envio de datos constante
        TX_OUT => TX_OUT
        );


    CLOCK_SEND : CLK_SEND
    port map (
        CLK => CLK,
		OUT_CLK => CLK_SIGNAL	-- BIT PARA INICIAR EL ENVÃO DE DATOS
        );
----------------------------------------------------------
--                       PPROCESOS
----------------------------------------------------------   
--
DEBUGEO <= CLK_SIGNAL;
end Structural;