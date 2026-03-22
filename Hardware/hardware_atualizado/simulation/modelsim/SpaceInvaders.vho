-- Copyright (C) 2019  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 19.1.0 Build 670 09/22/2019 SJ Lite Edition"

-- DATE "06/30/2024 15:03:47"

-- 
-- Device: Altera 10M50DAF484C6GES Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	spaceInvaders2 IS
    PORT (
	altera_reserved_tms : IN std_logic := '0';
	altera_reserved_tck : IN std_logic := '0';
	altera_reserved_tdi : IN std_logic := '0';
	altera_reserved_tdo : OUT std_logic;
	LIN : IN std_logic_vector(3 DOWNTO 0);
	clk : IN std_logic;
	reset : IN std_logic;
	set : IN std_logic;
	coin : IN std_logic;
	manutencao : IN std_logic;
	accept : OUT std_logic;
	COL : OUT std_logic_vector(2 DOWNTO 0);
	E : OUT std_logic;
	RS : OUT std_logic;
	D : OUT std_logic_vector(7 DOWNTO 0);
	HEX0 : OUT std_logic_vector(7 DOWNTO 0);
	HEX1 : OUT std_logic_vector(7 DOWNTO 0);
	HEX2 : OUT std_logic_vector(7 DOWNTO 0);
	HEX3 : OUT std_logic_vector(7 DOWNTO 0);
	HEX4 : OUT std_logic_vector(7 DOWNTO 0);
	HEX5 : OUT std_logic_vector(7 DOWNTO 0)
	);
END spaceInvaders2;

-- Design Ports Information
-- set	=>  Location: PIN_U3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- accept	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- COL[0]	=>  Location: PIN_AB11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- COL[1]	=>  Location: PIN_AB10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- COL[2]	=>  Location: PIN_AA9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- E	=>  Location: PIN_V5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RS	=>  Location: PIN_W8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[0]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[1]	=>  Location: PIN_W13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[2]	=>  Location: PIN_AB13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[3]	=>  Location: PIN_Y11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[4]	=>  Location: PIN_W11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[5]	=>  Location: PIN_AA10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[6]	=>  Location: PIN_Y8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D[7]	=>  Location: PIN_Y7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_C14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[7]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[7]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_A21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[7]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_F21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[7]	=>  Location: PIN_D22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[0]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[1]	=>  Location: PIN_E20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[2]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[3]	=>  Location: PIN_J18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[4]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[5]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[6]	=>  Location: PIN_F20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[7]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[0]	=>  Location: PIN_J20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[1]	=>  Location: PIN_K20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[2]	=>  Location: PIN_L18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[3]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[4]	=>  Location: PIN_M20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[5]	=>  Location: PIN_N19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[6]	=>  Location: PIN_N20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[7]	=>  Location: PIN_L19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- coin	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- manutencao	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LIN[2]	=>  Location: PIN_W12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LIN[1]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LIN[0]	=>  Location: PIN_W5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LIN[3]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_P11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- altera_reserved_tms	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- altera_reserved_tck	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- altera_reserved_tdi	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- altera_reserved_tdo	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF spaceInvaders2 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_altera_reserved_tms : std_logic;
SIGNAL ww_altera_reserved_tck : std_logic;
SIGNAL ww_altera_reserved_tdi : std_logic;
SIGNAL ww_altera_reserved_tdo : std_logic;
SIGNAL ww_LIN : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_set : std_logic;
SIGNAL ww_coin : std_logic;
SIGNAL ww_manutencao : std_logic;
SIGNAL ww_accept : std_logic;
SIGNAL ww_COL : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_E : std_logic;
SIGNAL ww_RS : std_logic;
SIGNAL ww_D : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_HEX4 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_HEX5 : std_logic_vector(7 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U4|Flip_Flop0|Q~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U3|Flip_Flop0|Q~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U4|U2|CurrentState.STATE_RECIVE~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U1|U1|U4|tmp~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~9clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~12clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~8clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \altera_internal_jtag~TCKUTAPclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~15clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~14clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~11clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~10clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rtl~13clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U3|U2|U1|tmp~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U4|U1|U1|CurrentState.STATE_Start~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U3|U1|U1|CurrentState.STATE_Start~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~3_combout\ : std_logic;
SIGNAL \auto_hub|~GND~combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~_wirecell_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[0]~_wirecell_combout\ : std_logic;
SIGNAL \set~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]~feeder_combout\ : std_logic;
SIGNAL \altera_reserved_tms~input_o\ : std_logic;
SIGNAL \altera_reserved_tck~input_o\ : std_logic;
SIGNAL \altera_reserved_tdi~input_o\ : std_logic;
SIGNAL \altera_internal_jtag~TDIUTAP\ : std_logic;
SIGNAL \altera_internal_jtag~TMSUTAP\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~8_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~9_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~10_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~11_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~12_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~13_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_dr_scan_proc~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[15]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~3_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~5_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~6_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~4_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[9]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[7]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[6]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[4]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[3]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[2]~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[1]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[0]~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal1~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg_proc~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~5_combout\ : std_logic;
SIGNAL \~QIC_CREATED_GND~I_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~3_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~4_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~5_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg_proc~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~6_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~1_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \manutencao~input_o\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~13_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\ : std_logic;
SIGNAL \U1|U3|U1|NextState.STATE_Validation~0_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \U1|U3|U1|CurrentState.STATE_Validation~q\ : std_logic;
SIGNAL \U1|U3|U1|Selector0~0_combout\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Read~q\ : std_logic;
SIGNAL \U1|U1|U4|Add0~0_combout\ : std_logic;
SIGNAL \U1|U1|U4|count[0]~5_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~1\ : std_logic;
SIGNAL \U1|U1|U4|Add0~2_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~3\ : std_logic;
SIGNAL \U1|U1|U4|Add0~4_combout\ : std_logic;
SIGNAL \U1|U1|U4|count~0_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~5\ : std_logic;
SIGNAL \U1|U1|U4|Add0~6_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~7\ : std_logic;
SIGNAL \U1|U1|U4|Add0~8_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~9\ : std_logic;
SIGNAL \U1|U1|U4|Add0~10_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~11\ : std_logic;
SIGNAL \U1|U1|U4|Add0~12_combout\ : std_logic;
SIGNAL \U1|U1|U4|count~1_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~13\ : std_logic;
SIGNAL \U1|U1|U4|Add0~14_combout\ : std_logic;
SIGNAL \U1|U1|U4|count~2_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~1_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~0_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~3_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~15\ : std_logic;
SIGNAL \U1|U1|U4|Add0~16_combout\ : std_logic;
SIGNAL \U1|U1|U4|count~3_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~17\ : std_logic;
SIGNAL \U1|U1|U4|Add0~18_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~19\ : std_logic;
SIGNAL \U1|U1|U4|Add0~20_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~2_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~4_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~21\ : std_logic;
SIGNAL \U1|U1|U4|Add0~22_combout\ : std_logic;
SIGNAL \U1|U1|U4|count~4_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~23\ : std_logic;
SIGNAL \U1|U1|U4|Add0~24_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~25\ : std_logic;
SIGNAL \U1|U1|U4|Add0~26_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~27\ : std_logic;
SIGNAL \U1|U1|U4|Add0~28_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~29\ : std_logic;
SIGNAL \U1|U1|U4|Add0~30_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~31\ : std_logic;
SIGNAL \U1|U1|U4|Add0~32_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~33\ : std_logic;
SIGNAL \U1|U1|U4|Add0~34_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~35\ : std_logic;
SIGNAL \U1|U1|U4|Add0~36_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~37\ : std_logic;
SIGNAL \U1|U1|U4|Add0~38_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~5_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~39\ : std_logic;
SIGNAL \U1|U1|U4|Add0~40_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~41\ : std_logic;
SIGNAL \U1|U1|U4|Add0~42_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~43\ : std_logic;
SIGNAL \U1|U1|U4|Add0~44_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~45\ : std_logic;
SIGNAL \U1|U1|U4|Add0~46_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~47\ : std_logic;
SIGNAL \U1|U1|U4|Add0~48_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~49\ : std_logic;
SIGNAL \U1|U1|U4|Add0~50_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~51\ : std_logic;
SIGNAL \U1|U1|U4|Add0~52_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~53\ : std_logic;
SIGNAL \U1|U1|U4|Add0~54_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~55\ : std_logic;
SIGNAL \U1|U1|U4|Add0~56_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~57\ : std_logic;
SIGNAL \U1|U1|U4|Add0~58_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~59\ : std_logic;
SIGNAL \U1|U1|U4|Add0~60_combout\ : std_logic;
SIGNAL \U1|U1|U4|Add0~61\ : std_logic;
SIGNAL \U1|U1|U4|Add0~62_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~8_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~6_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~7_combout\ : std_logic;
SIGNAL \U1|U1|U4|Equal0~9_combout\ : std_logic;
SIGNAL \U1|U1|U4|tmp~0_combout\ : std_logic;
SIGNAL \U1|U1|U4|tmp~q\ : std_logic;
SIGNAL \U1|U1|U4|tmp~clkctrl_outclk\ : std_logic;
SIGNAL \LIN[3]~input_o\ : std_logic;
SIGNAL \LIN[2]~input_o\ : std_logic;
SIGNAL \U1|U2|U1|Selector3~0_combout\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Data_Accept~q\ : std_logic;
SIGNAL \U1|U1|U1|Selector2~0_combout\ : std_logic;
SIGNAL \U1|U1|U1|CurrentState.STATE_VALIDATION~q\ : std_logic;
SIGNAL \U1|U1|U1|Selector0~0_combout\ : std_logic;
SIGNAL \U1|U1|U1|CurrentState.STATE_SCAN~q\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F0|Q~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F0|Q~q\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F1|Q~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F1|Q~q\ : std_logic;
SIGNAL \LIN[1]~input_o\ : std_logic;
SIGNAL \LIN[0]~input_o\ : std_logic;
SIGNAL \U1|U1|U2|U3|Y~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U3|Y~1_combout\ : std_logic;
SIGNAL \U1|U1|U1|Selector1~0_combout\ : std_logic;
SIGNAL \U1|U1|U1|CurrentState.STATE_WARNNING~q\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U2|F0|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U2|F0|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U1|U1|U2|Co~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U1|U1|U3|U2|S~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U2|F2|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|EQUAL_1|TC~0_combout\ : std_logic;
SIGNAL \U1|U2|U1|NextState.STATE_Select_Write~0_combout\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Select_Write~q\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Enable_Write~feeder_combout\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Enable_Write~q\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Write~q\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U1|U1|U2|U2|S~combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U2|F1|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~1_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_2|U2|F3|Q~q\ : std_logic;
SIGNAL \U1|U2|U1|NextState~7_combout\ : std_logic;
SIGNAL \U1|U2|U1|Selector0~0_combout\ : std_logic;
SIGNAL \U1|U2|U1|Selector0~1_combout\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Start~q\ : std_logic;
SIGNAL \U1|U2|U1|Selector4~0_combout\ : std_logic;
SIGNAL \U1|U2|U1|Selector4~1_combout\ : std_logic;
SIGNAL \U1|U2|U1|CurrentState.STATE_Enable_Read~q\ : std_logic;
SIGNAL \U1|U3|U1|Selector0~1_combout\ : std_logic;
SIGNAL \U1|U3|U1|CurrentState.STATE_Start~q\ : std_logic;
SIGNAL \U1|U3|U1|NextState.STATE_wreg~0_combout\ : std_logic;
SIGNAL \U1|U3|U1|CurrentState.STATE_wreg~q\ : std_logic;
SIGNAL \U1|U3|U1|Selector1~0_combout\ : std_logic;
SIGNAL \U1|U3|U1|CurrentState.STATE_Dval~q\ : std_logic;
SIGNAL \coin~input_o\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~12_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~11_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~10_combout\ : std_logic;
SIGNAL \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_1|U3|F0|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_1|U3|F0|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_1|U3|F1|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_1|U3|F1|Q~q\ : std_logic;
SIGNAL \U1|U2|U1|selPG~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_0|U3|F0|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_0|U3|F0|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_0|U3|F1|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_0|U3|F1|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|MUX_0|Y[1]~2_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_0|U3|F2|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_0|U3|F2|Q~q\ : std_logic;
SIGNAL \rtl~13_combout\ : std_logic;
SIGNAL \rtl~13clkctrl_outclk\ : std_logic;
SIGNAL \U1|U1|U2|U1|U1|U2|U2|Co~combout\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F2|Q~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F2|Q~1_combout\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F2|Q~q\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F3|Q~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U1|U3|F3|Q~q\ : std_logic;
SIGNAL \U1|U2|U3|ram~7_combout\ : std_logic;
SIGNAL \U1|U2|U2|MUX_0|Y[0]~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|MUX_0|Y[0]~1_combout\ : std_logic;
SIGNAL \rtl~14_combout\ : std_logic;
SIGNAL \rtl~14clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~3_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~49_combout\ : std_logic;
SIGNAL \rtl~12_combout\ : std_logic;
SIGNAL \rtl~12clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~11_combout\ : std_logic;
SIGNAL \rtl~15_combout\ : std_logic;
SIGNAL \rtl~15clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~15_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~50_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_1|U3|F2|Q~0_combout\ : std_logic;
SIGNAL \U1|U2|U2|COUNTER_1|U3|F2|Q~q\ : std_logic;
SIGNAL \U1|U2|U2|MUX_0|Y[2]~3_combout\ : std_logic;
SIGNAL \rtl~9_combout\ : std_logic;
SIGNAL \rtl~9clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~27_combout\ : std_logic;
SIGNAL \rtl~10_combout\ : std_logic;
SIGNAL \rtl~10clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~19_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~47_combout\ : std_logic;
SIGNAL \rtl~11_combout\ : std_logic;
SIGNAL \rtl~11clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~31_combout\ : std_logic;
SIGNAL \rtl~8_combout\ : std_logic;
SIGNAL \rtl~8clkctrl_outclk\ : std_logic;
SIGNAL \U1|U2|U3|ram~23_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~48_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~51_combout\ : std_logic;
SIGNAL \U1|U3|U2|F3|Q~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~6_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~8_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~9_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~14_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~10_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~6_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~2_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~44_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~45_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~18_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~26_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~42_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~30_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~22_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~43_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~46_combout\ : std_logic;
SIGNAL \U1|U3|U2|F2|Q~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~4_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~9_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~13_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~1_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~5_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~39_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~40_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~25_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~17_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~37_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~29_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~21_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~38_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~41_combout\ : std_logic;
SIGNAL \U1|U3|U2|F1|Q~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~3_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~12_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~8_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~0_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~4_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~34_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~35_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~20_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~16_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~24_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~32_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~28_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~33_combout\ : std_logic;
SIGNAL \U1|U2|U3|ram~36_combout\ : std_logic;
SIGNAL \U1|U3|U2|F0|Q~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~3_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~3_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~5_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~9_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~14\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~15_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~10_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~6\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~8\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~11_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~12\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~13_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~8_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~4_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~5_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~6_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[3]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[2]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[1]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~11_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~12_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[1]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[1]~1_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~13_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~14_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~15_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[2]~2_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[3]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~16_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~17_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[3]~3_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~4_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~9_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~17\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[4]~18_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~5_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~10\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~11_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~12\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~14_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~15\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~16_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~8_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~9_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~12_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~13_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~14_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~10_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~6_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~11_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~4_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~5_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~6_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~7_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo~q\ : std_logic;
SIGNAL \altera_internal_jtag~TCKUTAP\ : std_logic;
SIGNAL \altera_internal_jtag~TCKUTAPclkctrl_outclk\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~q\ : std_logic;
SIGNAL \U1|U1|U2|U2|out0~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U2|out1~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U2|out2~0_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~0_combout\ : std_logic;
SIGNAL \U3|U2|U1|count~0_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~0_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~1_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~3_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~2_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~4_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~1\ : std_logic;
SIGNAL \U3|U2|U1|Add0~2_combout\ : std_logic;
SIGNAL \U3|U2|U1|count~1_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~3\ : std_logic;
SIGNAL \U3|U2|U1|Add0~4_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~5\ : std_logic;
SIGNAL \U3|U2|U1|Add0~6_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~7\ : std_logic;
SIGNAL \U3|U2|U1|Add0~8_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~9\ : std_logic;
SIGNAL \U3|U2|U1|Add0~10_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~11\ : std_logic;
SIGNAL \U3|U2|U1|Add0~12_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~13\ : std_logic;
SIGNAL \U3|U2|U1|Add0~14_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~15\ : std_logic;
SIGNAL \U3|U2|U1|Add0~16_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~17\ : std_logic;
SIGNAL \U3|U2|U1|Add0~18_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~19\ : std_logic;
SIGNAL \U3|U2|U1|Add0~20_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~21\ : std_logic;
SIGNAL \U3|U2|U1|Add0~22_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~23\ : std_logic;
SIGNAL \U3|U2|U1|Add0~24_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~25\ : std_logic;
SIGNAL \U3|U2|U1|Add0~26_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~27\ : std_logic;
SIGNAL \U3|U2|U1|Add0~28_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~29\ : std_logic;
SIGNAL \U3|U2|U1|Add0~30_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~31\ : std_logic;
SIGNAL \U3|U2|U1|Add0~32_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~33\ : std_logic;
SIGNAL \U3|U2|U1|Add0~34_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~35\ : std_logic;
SIGNAL \U3|U2|U1|Add0~36_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~5_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~37\ : std_logic;
SIGNAL \U3|U2|U1|Add0~38_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~39\ : std_logic;
SIGNAL \U3|U2|U1|Add0~40_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~41\ : std_logic;
SIGNAL \U3|U2|U1|Add0~42_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~43\ : std_logic;
SIGNAL \U3|U2|U1|Add0~44_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~45\ : std_logic;
SIGNAL \U3|U2|U1|Add0~46_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~47\ : std_logic;
SIGNAL \U3|U2|U1|Add0~48_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~49\ : std_logic;
SIGNAL \U3|U2|U1|Add0~50_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~51\ : std_logic;
SIGNAL \U3|U2|U1|Add0~52_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~7_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~6_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~53\ : std_logic;
SIGNAL \U3|U2|U1|Add0~54_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~55\ : std_logic;
SIGNAL \U3|U2|U1|Add0~56_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~57\ : std_logic;
SIGNAL \U3|U2|U1|Add0~58_combout\ : std_logic;
SIGNAL \U3|U2|U1|Add0~59\ : std_logic;
SIGNAL \U3|U2|U1|Add0~60_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~8_combout\ : std_logic;
SIGNAL \U3|U2|U1|Equal0~9_combout\ : std_logic;
SIGNAL \U3|U2|U1|tmp~0_combout\ : std_logic;
SIGNAL \U3|U2|U1|tmp~q\ : std_logic;
SIGNAL \U3|U2|U1|tmp~clkctrl_outclk\ : std_logic;
SIGNAL \U3|U2|Selector1~0_combout\ : std_logic;
SIGNAL \U3|U2|CurrentState.STATE_NOTIFICATION~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~q\ : std_logic;
SIGNAL \U3|Flip_Flop0|Q~feeder_combout\ : std_logic;
SIGNAL \U3|Flip_Flop0|Q~q\ : std_logic;
SIGNAL \U3|Flip_Flop0|Q~clkctrl_outclk\ : std_logic;
SIGNAL \U3|U1|U4|U3|F0|Q~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|Selector0~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_Protocol~q\ : std_logic;
SIGNAL \U3|U1|U4|U3|F3|Q~0_combout\ : std_logic;
SIGNAL \U3|U1|U4|U3|F3|Q~q\ : std_logic;
SIGNAL \U3|U1|U1|GenerateNextState~0_combout\ : std_logic;
SIGNAL \U3|U1|U2|U2|F0|Q~0_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~q\ : std_logic;
SIGNAL \U3|Flip_Flop1|Q~feeder_combout\ : std_logic;
SIGNAL \U3|Flip_Flop1|Q~q\ : std_logic;
SIGNAL \U3|U1|U2|U2|F0|Q~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~q\ : std_logic;
SIGNAL \U3|Flip_Flop2|Q~feeder_combout\ : std_logic;
SIGNAL \U3|Flip_Flop2|Q~q\ : std_logic;
SIGNAL \U3|U1|U1|Selector5~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_Data~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_Data~q\ : std_logic;
SIGNAL \U3|U1|U1|Selector7~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|Selector7~1_combout\ : std_logic;
SIGNAL \U3|U1|U1|Selector7~2_combout\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_Start~q\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\ : std_logic;
SIGNAL \U3|U1|U4|U3|F0|Q~q\ : std_logic;
SIGNAL \U3|U1|U4|U3|F1|Q~0_combout\ : std_logic;
SIGNAL \U3|U1|U4|U3|F1|Q~q\ : std_logic;
SIGNAL \U3|U1|U4|U3|F2|Q~0_combout\ : std_logic;
SIGNAL \U3|U1|U4|U3|F2|Q~q\ : std_logic;
SIGNAL \U3|U1|EQUAL_9|TC~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|Selector3~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_FinalTrama~q\ : std_logic;
SIGNAL \U3|U1|U1|Selector1~0_combout\ : std_logic;
SIGNAL \U3|U1|U1|Selector1~1_combout\ : std_logic;
SIGNAL \U3|U1|U1|CurrentState.STATE_Done~q\ : std_logic;
SIGNAL \U3|U2|Selector0~0_combout\ : std_logic;
SIGNAL \U3|U2|CurrentState.STATE_START~q\ : std_logic;
SIGNAL \U3|U2|NextState.STATE_RECIVE~0_combout\ : std_logic;
SIGNAL \U3|U2|CurrentState.STATE_RECIVE~q\ : std_logic;
SIGNAL \U3|U1|U3|U0|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U0|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U1|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U1|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U2|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U2|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U3|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U3|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U4|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U4|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U5|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U5|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U6|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U6|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U7|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U7|Q~q\ : std_logic;
SIGNAL \U3|U1|U3|U8|Q~feeder_combout\ : std_logic;
SIGNAL \U3|U1|U3|U8|Q~q\ : std_logic;
SIGNAL \U4|U2|Selector1~0_combout\ : std_logic;
SIGNAL \U4|U2|CurrentState.STATE_NOTIFICATION~q\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~feeder_combout\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~q\ : std_logic;
SIGNAL \U4|Flip_Flop2|Q~feeder_combout\ : std_logic;
SIGNAL \U4|Flip_Flop2|Q~q\ : std_logic;
SIGNAL \U4|U1|U1|Selector0~0_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_Protocol~q\ : std_logic;
SIGNAL \U4|Flip_Flop0|Q~feeder_combout\ : std_logic;
SIGNAL \U4|Flip_Flop0|Q~q\ : std_logic;
SIGNAL \U4|Flip_Flop0|Q~clkctrl_outclk\ : std_logic;
SIGNAL \U4|U1|U2|U2|F0|Q~0_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\ : std_logic;
SIGNAL \U4|U1|U2|U2|F0|Q~q\ : std_logic;
SIGNAL \U4|U1|U4|U3|F0|Q~0_combout\ : std_logic;
SIGNAL \U4|U1|U4|U3|F0|Q~q\ : std_logic;
SIGNAL \U4|U1|U4|U3|F1|Q~0_combout\ : std_logic;
SIGNAL \U4|U1|U4|U3|F1|Q~q\ : std_logic;
SIGNAL \U4|U1|U4|U3|F2|Q~0_combout\ : std_logic;
SIGNAL \U4|U1|U4|U3|F2|Q~q\ : std_logic;
SIGNAL \U4|U1|U4|U3|F3|Q~0_combout\ : std_logic;
SIGNAL \U4|U1|U4|U3|F3|Q~q\ : std_logic;
SIGNAL \U4|U1|U1|GenerateNextState~0_combout\ : std_logic;
SIGNAL \U4|U1|EQUAL_7|TC~combout\ : std_logic;
SIGNAL \U4|U1|U1|Selector7~0_combout\ : std_logic;
SIGNAL \U4|U1|U1|Selector7~1_combout\ : std_logic;
SIGNAL \U4|U1|U1|Selector7~2_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_Start~q\ : std_logic;
SIGNAL \U4|U1|U1|Selector5~0_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_Data~feeder_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_Data~q\ : std_logic;
SIGNAL \U4|U1|U1|Selector3~0_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_FinalTrama~q\ : std_logic;
SIGNAL \U4|U1|U1|Selector1~0_combout\ : std_logic;
SIGNAL \U4|U1|U1|Selector1~1_combout\ : std_logic;
SIGNAL \U4|U1|U1|CurrentState.STATE_Done~q\ : std_logic;
SIGNAL \U4|U2|Selector0~0_combout\ : std_logic;
SIGNAL \U4|U2|CurrentState.STATE_START~q\ : std_logic;
SIGNAL \U4|U2|NextState.STATE_RECIVE~0_combout\ : std_logic;
SIGNAL \U4|U2|CurrentState.STATE_RECIVE~q\ : std_logic;
SIGNAL \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\ : std_logic;
SIGNAL \U4|U1|U3|U0|Q~feeder_combout\ : std_logic;
SIGNAL \U4|U1|U3|U0|Q~q\ : std_logic;
SIGNAL \U4|U1|U3|U1|Q~feeder_combout\ : std_logic;
SIGNAL \U4|U1|U3|U1|Q~q\ : std_logic;
SIGNAL \U4|U1|U3|U2|Q~feeder_combout\ : std_logic;
SIGNAL \U4|U1|U3|U2|Q~q\ : std_logic;
SIGNAL \U4|U1|U3|U3|Q~feeder_combout\ : std_logic;
SIGNAL \U4|U1|U3|U3|Q~q\ : std_logic;
SIGNAL \U4|U1|U3|U4|Q~q\ : std_logic;
SIGNAL \U4|U1|U3|U5|Q~q\ : std_logic;
SIGNAL \U4|U1|U3|U6|Q~q\ : std_logic;
SIGNAL \U5|clear_reg|Q~0_combout\ : std_logic;
SIGNAL \U5|clear_reg|Q~1_combout\ : std_logic;
SIGNAL \U5|clear_reg|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u2|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|decoder|dout[6]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:out_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u3|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:out_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u0|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:out_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u1|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:in_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:out_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[0]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[0]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[1]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[1]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[2]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[2]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[3]~6_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[3]~7_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[4]~8_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[4]~9_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[5]~10_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[5]~11_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[6]~12_combout\ : std_logic;
SIGNAL \U5|circuit_gen:0:hex_digit|Ndout[6]~13_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u2|Q~0_combout\ : std_logic;
SIGNAL \U5|decoder|dout[1]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:out_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u3|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:out_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u1|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:out_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u0|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:in_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:out_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[0]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[0]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[1]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[1]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[2]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[2]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[3]~6_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[3]~7_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[4]~8_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[4]~9_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[5]~10_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[5]~11_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[6]~12_combout\ : std_logic;
SIGNAL \U5|circuit_gen:1:hex_digit|Ndout[6]~13_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u0|Q~0_combout\ : std_logic;
SIGNAL \U5|decoder|dout[2]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:out_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u3|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:out_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u2|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:out_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u1|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:in_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:out_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[0]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[0]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[1]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[1]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[2]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[2]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[3]~6_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[3]~7_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[4]~8_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[4]~9_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[5]~10_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[5]~11_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[6]~12_combout\ : std_logic;
SIGNAL \U5|circuit_gen:2:hex_digit|Ndout[6]~13_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u0|Q~0_combout\ : std_logic;
SIGNAL \U5|decoder|dout[3]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:out_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u2|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:out_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u3|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:out_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u1|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:in_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:out_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[0]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[0]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[1]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[1]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[2]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[2]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[3]~6_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[3]~7_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[4]~8_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[4]~9_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[5]~10_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[5]~11_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[6]~12_combout\ : std_logic;
SIGNAL \U5|circuit_gen:3:hex_digit|Ndout[6]~13_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u3|Q~0_combout\ : std_logic;
SIGNAL \U5|decoder|dout[4]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:out_reg|u3|Q~feeder_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:out_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u0|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:out_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u1|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:out_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u2|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:in_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:out_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[0]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[0]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[1]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[1]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[2]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[2]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[3]~6_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[3]~7_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[4]~8_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[4]~9_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[5]~10_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[5]~11_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[6]~12_combout\ : std_logic;
SIGNAL \U5|circuit_gen:4:hex_digit|Ndout[6]~13_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u0|Q~0_combout\ : std_logic;
SIGNAL \U5|decoder|dout[5]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:out_reg|u0|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u2|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:out_reg|u2|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u3|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:out_reg|u3|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u1|Q~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:in_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:out_reg|u1|Q~q\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[0]~0_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[0]~1_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[1]~2_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[1]~3_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[2]~4_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[2]~5_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[3]~6_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[3]~7_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[4]~8_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[4]~9_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[5]~10_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[5]~11_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[6]~12_combout\ : std_logic;
SIGNAL \U5|circuit_gen:5:hex_digit|Ndout[6]~13_combout\ : std_logic;
SIGNAL \altera_internal_jtag~TDO\ : std_logic;
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \U1|U1|U4|count\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \U3|U2|U1|count\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \U5|decoder|dout\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|splitter_nodes_receive_0\ : std_logic_vector(30 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\ : std_logic;
SIGNAL \ALT_INV_altera_internal_jtag~TMSUTAP\ : std_logic;
SIGNAL \U1|U1|U2|U2|ALT_INV_out2~0_combout\ : std_logic;
SIGNAL \U1|U1|U2|U2|ALT_INV_out1~0_combout\ : std_logic;
SIGNAL \ALT_INV_altera_internal_jtag~TCKUTAPclkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_reset~input_o\ : std_logic;

BEGIN

ww_altera_reserved_tms <= altera_reserved_tms;
ww_altera_reserved_tck <= altera_reserved_tck;
ww_altera_reserved_tdi <= altera_reserved_tdi;
altera_reserved_tdo <= ww_altera_reserved_tdo;
ww_LIN <= LIN;
ww_clk <= clk;
ww_reset <= reset;
ww_set <= set;
ww_coin <= coin;
ww_manutencao <= manutencao;
accept <= ww_accept;
COL <= ww_COL;
E <= ww_E;
RS <= ww_RS;
D <= ww_D;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
HEX4 <= ww_HEX4;
HEX5 <= ww_HEX5;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\U1|U3|U1|CurrentState.STATE_wreg~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U1|U3|U1|CurrentState.STATE_wreg~q\);

\U4|Flip_Flop0|Q~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U4|Flip_Flop0|Q~q\);

\U3|Flip_Flop0|Q~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U3|Flip_Flop0|Q~q\);

\U4|U2|CurrentState.STATE_RECIVE~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U4|U2|CurrentState.STATE_RECIVE~q\);

\U1|U1|U4|tmp~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U1|U1|U4|tmp~q\);

\rtl~9clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~9_combout\);

\rtl~12clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~12_combout\);

\rtl~8clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~8_combout\);

\altera_internal_jtag~TCKUTAPclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \altera_internal_jtag~TCKUTAP\);

\rtl~15clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~15_combout\);

\rtl~14clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~14_combout\);

\rtl~11clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~11_combout\);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\rtl~10clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~10_combout\);

\rtl~13clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rtl~13_combout\);

\U3|U2|U1|tmp~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U3|U2|U1|tmp~q\);

\U4|U1|U1|CurrentState.STATE_Start~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U4|U1|U1|CurrentState.STATE_Start~q\);

\U3|U1|U1|CurrentState.STATE_Start~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U3|U1|U1|CurrentState.STATE_Start~q\);
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\ <= NOT \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~q\;
\ALT_INV_altera_internal_jtag~TMSUTAP\ <= NOT \altera_internal_jtag~TMSUTAP\;
\U1|U1|U2|U2|ALT_INV_out2~0_combout\ <= NOT \U1|U1|U2|U2|out2~0_combout\;
\U1|U1|U2|U2|ALT_INV_out1~0_combout\ <= NOT \U1|U1|U2|U2|out1~0_combout\;
\ALT_INV_altera_internal_jtag~TCKUTAPclkctrl_outclk\ <= NOT \altera_internal_jtag~TCKUTAPclkctrl_outclk\;
\ALT_INV_reset~input_o\ <= NOT \reset~input_o\;

-- Location: FF_X40_Y38_N5
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|splitter_nodes_receive_0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~3_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|splitter_nodes_receive_0\(3));

-- Location: LCCOMB_X39_Y38_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \altera_internal_jtag~TDIUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~0_combout\);

-- Location: LCCOMB_X39_Y38_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(1),
	datac => \altera_internal_jtag~TMSUTAP\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~1_combout\);

-- Location: LCCOMB_X43_Y38_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \altera_internal_jtag~TMSUTAP\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~0_combout\);

-- Location: LCCOMB_X43_Y38_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~0_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(15),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~2_combout\);

-- Location: LCCOMB_X40_Y38_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~1_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~1_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|splitter_nodes_receive_0\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~2_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena~3_combout\);

-- Location: LCCOMB_X44_Y50_N8
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: LCCOMB_X38_Y38_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]~feeder_combout\);

-- Location: LCCOMB_X38_Y38_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(5),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]~feeder_combout\);

-- Location: IOOBUF_X36_Y39_N23
\accept~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~q\,
	devoe => ww_devoe,
	o => ww_accept);

-- Location: IOOBUF_X38_Y0_N9
\COL[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|U1|U2|U2|out0~0_combout\,
	devoe => ww_devoe,
	o => ww_COL(0));

-- Location: IOOBUF_X38_Y0_N16
\COL[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|U1|U2|U2|ALT_INV_out1~0_combout\,
	devoe => ww_devoe,
	o => ww_COL(1));

-- Location: IOOBUF_X34_Y0_N23
\COL[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|U1|U2|U2|ALT_INV_out2~0_combout\,
	devoe => ww_devoe,
	o => ww_COL(2));

-- Location: IOOBUF_X14_Y0_N9
\E~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U2|CurrentState.STATE_RECIVE~q\,
	devoe => ww_devoe,
	o => ww_E);

-- Location: IOOBUF_X24_Y0_N2
\RS~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U8|Q~q\,
	devoe => ww_devoe,
	o => ww_RS);

-- Location: IOOBUF_X54_Y0_N30
\D[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U7|Q~q\,
	devoe => ww_devoe,
	o => ww_D(0));

-- Location: IOOBUF_X46_Y0_N2
\D[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U6|Q~q\,
	devoe => ww_devoe,
	o => ww_D(1));

-- Location: IOOBUF_X40_Y0_N16
\D[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U5|Q~q\,
	devoe => ww_devoe,
	o => ww_D(2));

-- Location: IOOBUF_X36_Y0_N2
\D[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U4|Q~q\,
	devoe => ww_devoe,
	o => ww_D(3));

-- Location: IOOBUF_X36_Y0_N9
\D[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U3|Q~q\,
	devoe => ww_devoe,
	o => ww_D(4));

-- Location: IOOBUF_X34_Y0_N2
\D[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U2|Q~q\,
	devoe => ww_devoe,
	o => ww_D(5));

-- Location: IOOBUF_X20_Y0_N2
\D[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U1|Q~q\,
	devoe => ww_devoe,
	o => ww_D(6));

-- Location: IOOBUF_X20_Y0_N9
\D[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|U1|U3|U0|Q~q\,
	devoe => ww_devoe,
	o => ww_D(7));

-- Location: IOOBUF_X58_Y54_N16
\HEX0[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[0]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(0));

-- Location: IOOBUF_X74_Y54_N9
\HEX0[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[1]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(1));

-- Location: IOOBUF_X60_Y54_N2
\HEX0[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[2]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(2));

-- Location: IOOBUF_X62_Y54_N30
\HEX0[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[3]~7_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(3));

-- Location: IOOBUF_X74_Y54_N2
\HEX0[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[4]~9_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(4));

-- Location: IOOBUF_X74_Y54_N16
\HEX0[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[5]~11_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(5));

-- Location: IOOBUF_X74_Y54_N23
\HEX0[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:0:hex_digit|Ndout[6]~13_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(6));

-- Location: IOOBUF_X66_Y54_N16
\HEX0[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX0(7));

-- Location: IOOBUF_X69_Y54_N23
\HEX1[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[0]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(0));

-- Location: IOOBUF_X78_Y49_N9
\HEX1[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[1]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(1));

-- Location: IOOBUF_X78_Y49_N2
\HEX1[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[2]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(2));

-- Location: IOOBUF_X60_Y54_N9
\HEX1[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[3]~7_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(3));

-- Location: IOOBUF_X64_Y54_N2
\HEX1[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[4]~9_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(4));

-- Location: IOOBUF_X66_Y54_N30
\HEX1[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[5]~11_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(5));

-- Location: IOOBUF_X69_Y54_N30
\HEX1[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:1:hex_digit|Ndout[6]~13_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(6));

-- Location: IOOBUF_X60_Y54_N16
\HEX1[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX1(7));

-- Location: IOOBUF_X78_Y44_N9
\HEX2[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[0]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(0));

-- Location: IOOBUF_X66_Y54_N2
\HEX2[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[1]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(1));

-- Location: IOOBUF_X69_Y54_N16
\HEX2[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[2]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(2));

-- Location: IOOBUF_X78_Y44_N2
\HEX2[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[3]~7_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(3));

-- Location: IOOBUF_X78_Y43_N2
\HEX2[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[4]~9_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(4));

-- Location: IOOBUF_X78_Y35_N2
\HEX2[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[5]~11_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(5));

-- Location: IOOBUF_X78_Y43_N9
\HEX2[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:2:hex_digit|Ndout[6]~13_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(6));

-- Location: IOOBUF_X66_Y54_N9
\HEX2[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX2(7));

-- Location: IOOBUF_X78_Y35_N23
\HEX3[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[0]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(0));

-- Location: IOOBUF_X78_Y33_N9
\HEX3[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[1]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(1));

-- Location: IOOBUF_X78_Y33_N2
\HEX3[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[2]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(2));

-- Location: IOOBUF_X69_Y54_N9
\HEX3[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[3]~7_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(3));

-- Location: IOOBUF_X78_Y41_N9
\HEX3[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[4]~9_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(4));

-- Location: IOOBUF_X78_Y41_N2
\HEX3[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[5]~11_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(5));

-- Location: IOOBUF_X78_Y43_N16
\HEX3[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:3:hex_digit|Ndout[6]~13_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(6));

-- Location: IOOBUF_X78_Y35_N9
\HEX3[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX3(7));

-- Location: IOOBUF_X78_Y40_N16
\HEX4[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[0]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(0));

-- Location: IOOBUF_X78_Y40_N2
\HEX4[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[1]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(1));

-- Location: IOOBUF_X78_Y40_N23
\HEX4[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[2]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(2));

-- Location: IOOBUF_X78_Y42_N16
\HEX4[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[3]~7_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(3));

-- Location: IOOBUF_X78_Y45_N23
\HEX4[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[4]~9_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(4));

-- Location: IOOBUF_X78_Y40_N9
\HEX4[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[5]~11_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(5));

-- Location: IOOBUF_X78_Y35_N16
\HEX4[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:4:hex_digit|Ndout[6]~13_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(6));

-- Location: IOOBUF_X78_Y43_N23
\HEX4[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX4(7));

-- Location: IOOBUF_X78_Y45_N9
\HEX5[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[0]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(0));

-- Location: IOOBUF_X78_Y42_N2
\HEX5[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[1]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(1));

-- Location: IOOBUF_X78_Y37_N16
\HEX5[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[2]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(2));

-- Location: IOOBUF_X78_Y34_N24
\HEX5[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[3]~7_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(3));

-- Location: IOOBUF_X78_Y34_N9
\HEX5[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[4]~9_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(4));

-- Location: IOOBUF_X78_Y34_N16
\HEX5[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[5]~11_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(5));

-- Location: IOOBUF_X78_Y34_N2
\HEX5[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|circuit_gen:5:hex_digit|Ndout[6]~13_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(6));

-- Location: IOOBUF_X78_Y37_N9
\HEX5[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX5(7));

-- Location: IOOBUF_X0_Y28_N23
\altera_reserved_tdo~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \altera_internal_jtag~TDO\,
	devoe => ww_devoe,
	o => ww_altera_reserved_tdo);

-- Location: IOIBUF_X0_Y29_N15
\altera_reserved_tms~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_altera_reserved_tms,
	o => \altera_reserved_tms~input_o\);

-- Location: IOIBUF_X0_Y29_N22
\altera_reserved_tck~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_altera_reserved_tck,
	o => \altera_reserved_tck~input_o\);

-- Location: IOIBUF_X0_Y28_N15
\altera_reserved_tdi~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_altera_reserved_tdi,
	o => \altera_reserved_tdi~input_o\);

-- Location: JTAG_X43_Y40_N0
altera_internal_jtag : fiftyfivenm_jtag
PORT MAP (
	tms => \altera_reserved_tms~input_o\,
	tck => \altera_reserved_tck~input_o\,
	tdi => \altera_reserved_tdi~input_o\,
	tdouser => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo~q\,
	tdo => \altera_internal_jtag~TDO\,
	tmsutap => \altera_internal_jtag~TMSUTAP\,
	tckutap => \altera_internal_jtag~TCKUTAP\,
	tdiutap => \altera_internal_jtag~TDIUTAP\);

-- Location: LCCOMB_X38_Y38_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~8\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(5),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(7),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~8_combout\);

-- Location: FF_X42_Y38_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~8_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8));

-- Location: LCCOMB_X40_Y38_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(2),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~1_combout\);

-- Location: FF_X40_Y38_N3
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|node_ena_proc~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(9));

-- Location: LCCOMB_X43_Y38_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~9\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(9),
	datac => \altera_internal_jtag~TMSUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~9_combout\);

-- Location: FF_X43_Y38_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(10));

-- Location: LCCOMB_X43_Y38_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~10\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(14),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(10),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~10_combout\);

-- Location: FF_X43_Y38_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~10_combout\,
	sclr => \altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11));

-- Location: LCCOMB_X43_Y38_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~11\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(10),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	datac => \altera_internal_jtag~TMSUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~11_combout\);

-- Location: FF_X43_Y38_N21
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(12));

-- Location: LCCOMB_X43_Y38_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~12\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(13),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(12),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~12_combout\);

-- Location: FF_X43_Y38_N29
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~12_combout\,
	sclr => \altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(13));

-- Location: LCCOMB_X43_Y38_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~13\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(13),
	datac => \altera_internal_jtag~TMSUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~13_combout\);

-- Location: FF_X43_Y38_N31
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(14));

-- Location: LCCOMB_X43_Y38_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_dr_scan_proc~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(14),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(12),
	datac => \altera_internal_jtag~TMSUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_dr_scan_proc~0_combout\);

-- Location: LCCOMB_X43_Y38_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[15]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_dr_scan_proc~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[15]~feeder_combout\);

-- Location: FF_X43_Y38_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[15]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(15));

-- Location: LCCOMB_X40_Y38_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~1_combout\);

-- Location: FF_X40_Y38_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(0));

-- Location: LCCOMB_X40_Y38_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~2_combout\);

-- Location: FF_X40_Y38_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~2_combout\,
	sclr => \ALT_INV_altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(1));

-- Location: LCCOMB_X40_Y38_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(1),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~0_combout\);

-- Location: FF_X40_Y38_N9
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt~0_combout\,
	sclr => \ALT_INV_altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(2));

-- Location: LCCOMB_X40_Y38_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|tms_cnt\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(9),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~0_combout\);

-- Location: FF_X40_Y38_N31
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0));

-- Location: LCCOMB_X43_Y38_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(15),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~1_combout\);

-- Location: FF_X43_Y38_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~1_combout\,
	sclr => \altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(1));

-- Location: LCCOMB_X43_Y38_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(15),
	datac => \altera_internal_jtag~TMSUTAP\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~2_combout\);

-- Location: FF_X43_Y38_N1
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(2));

-- Location: LCCOMB_X40_Y38_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(2),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~3_combout\);

-- Location: FF_X40_Y38_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3));

-- Location: LCCOMB_X38_Y38_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datac => \altera_internal_jtag~TMSUTAP\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~5_combout\);

-- Location: FF_X38_Y38_N29
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(5));

-- Location: LCCOMB_X38_Y38_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~6\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(6),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(5),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~6_combout\);

-- Location: FF_X38_Y38_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~6_combout\,
	sclr => \altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(6));

-- Location: LCCOMB_X38_Y38_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(6),
	datac => \altera_internal_jtag~TMSUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~7_combout\);

-- Location: FF_X38_Y38_N23
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(7));

-- Location: LCCOMB_X38_Y38_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~4\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(7),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~4_combout\);

-- Location: FF_X38_Y38_N1
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~4_combout\,
	sclr => \altera_internal_jtag~TMSUTAP\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4));

-- Location: LCCOMB_X42_Y38_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TDIUTAP\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~q\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~0_combout\);

-- Location: FF_X42_Y38_N23
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~q\);

-- Location: LCCOMB_X43_Y37_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[9]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \altera_internal_jtag~TDIUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[9]~feeder_combout\);

-- Location: FF_X43_Y37_N21
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[9]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(9));

-- Location: FF_X43_Y37_N15
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(9),
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	sload => VCC,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(8));

-- Location: LCCOMB_X43_Y37_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[7]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(8),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[7]~feeder_combout\);

-- Location: FF_X43_Y37_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[7]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(7));

-- Location: LCCOMB_X43_Y37_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[6]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(7),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[6]~feeder_combout\);

-- Location: FF_X43_Y37_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[6]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(6));

-- Location: FF_X43_Y37_N23
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(6),
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	sload => VCC,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(5));

-- Location: LCCOMB_X43_Y37_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[4]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(5),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[4]~feeder_combout\);

-- Location: FF_X43_Y37_N9
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[4]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(4));

-- Location: LCCOMB_X43_Y37_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[3]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(4),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[3]~feeder_combout\);

-- Location: FF_X43_Y37_N13
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[3]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(3));

-- Location: LCCOMB_X43_Y37_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[2]~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[2]~0_combout\);

-- Location: FF_X43_Y37_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[2]~0_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(2));

-- Location: LCCOMB_X43_Y37_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[1]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(2),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[1]~feeder_combout\);

-- Location: FF_X43_Y37_N29
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[1]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(1));

-- Location: LCCOMB_X43_Y37_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[0]~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[0]~1_combout\);

-- Location: FF_X43_Y37_N31
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg[0]~1_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(11),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(0));

-- Location: LCCOMB_X43_Y37_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(4),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(5),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~1_combout\);

-- Location: LCCOMB_X43_Y37_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(6),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(9),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(7),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~0_combout\);

-- Location: LCCOMB_X43_Y37_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal1~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(0),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(1),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~1_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal1~0_combout\);

-- Location: FF_X43_Y37_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal1~0_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_dr_scan_proc~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\);

-- Location: LCCOMB_X38_Y38_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg_proc~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \altera_internal_jtag~TMSUTAP\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(5),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(7),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg_proc~0_combout\);

-- Location: LCCOMB_X39_Y38_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datad => \altera_internal_jtag~TDIUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~5_combout\);

-- Location: LCCOMB_X39_Y38_N8
\~QIC_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QIC_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QIC_CREATED_GND~I_combout\);

-- Location: LCCOMB_X43_Y38_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg_proc~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~feeder_combout\);

-- Location: FF_X43_Y38_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~q\);

-- Location: LCCOMB_X42_Y38_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~2_combout\);

-- Location: LCCOMB_X42_Y38_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state~8_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~1_combout\);

-- Location: LCCOMB_X42_Y38_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~0_combout\);

-- Location: LCCOMB_X42_Y38_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~2_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~1_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~3_combout\);

-- Location: FF_X42_Y38_N9
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[1]~3_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(1));

-- Location: LCCOMB_X39_Y38_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~4\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~4_combout\);

-- Location: LCCOMB_X43_Y38_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg~q\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~4_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~5_combout\);

-- Location: FF_X43_Y38_N9
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[2]~5_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(2));

-- Location: LCCOMB_X43_Y38_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg_proc~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg_proc~0_combout\);

-- Location: FF_X43_Y38_N15
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg_proc~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~q\);

-- Location: FF_X39_Y38_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~5_combout\,
	asdata => \~QIC_CREATED_GND~I_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8));

-- Location: LCCOMB_X39_Y38_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~6\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~6_combout\);

-- Location: LCCOMB_X38_Y38_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg_proc~0_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~6_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~7_combout\);

-- Location: FF_X38_Y38_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg[0]~7_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(0));

-- Location: LCCOMB_X39_Y38_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~1_combout\);

-- Location: IOIBUF_X34_Y0_N29
\clk~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G19
\clk~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X54_Y54_N29
\manutencao~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_manutencao,
	o => \manutencao~input_o\);

-- Location: LCCOMB_X40_Y38_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~13\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datac => \manutencao~input_o\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~13_combout\);

-- Location: LCCOMB_X39_Y38_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~1_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\);

-- Location: FF_X40_Y38_N1
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~13_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(7));

-- Location: LCCOMB_X39_Y38_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(7),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~feeder_combout\);

-- Location: LCCOMB_X38_Y38_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|reset_ena_reg_proc~0_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\);

-- Location: FF_X39_Y38_N31
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\);

-- Location: LCCOMB_X45_Y35_N30
\U1|U3|U1|NextState.STATE_Validation~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U3|U1|NextState.STATE_Validation~0_combout\ = (!\U1|U3|U1|CurrentState.STATE_wreg~q\ & 
-- (\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\ & \U1|U3|U1|CurrentState.STATE_Start~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U3|U1|CurrentState.STATE_wreg~q\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\,
	datad => \U1|U3|U1|CurrentState.STATE_Start~q\,
	combout => \U1|U3|U1|NextState.STATE_Validation~0_combout\);

-- Location: IOIBUF_X51_Y54_N22
\reset~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: FF_X45_Y35_N31
\U1|U3|U1|CurrentState.STATE_Validation\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U3|U1|NextState.STATE_Validation~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U1|CurrentState.STATE_Validation~q\);

-- Location: LCCOMB_X45_Y35_N12
\U1|U3|U1|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U3|U1|Selector0~0_combout\ = (\U1|U3|U1|CurrentState.STATE_Start~q\ & \U1|U2|U1|CurrentState.STATE_Enable_Read~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U3|U1|CurrentState.STATE_Start~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Read~q\,
	combout => \U1|U3|U1|Selector0~0_combout\);

-- Location: FF_X45_Y35_N13
\U1|U2|U1|CurrentState.STATE_Read\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U3|U1|Selector0~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Read~q\);

-- Location: LCCOMB_X35_Y19_N0
\U1|U1|U4|Add0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~0_combout\ = \U1|U1|U4|count\(0) $ (GND)
-- \U1|U1|U4|Add0~1\ = CARRY(!\U1|U1|U4|count\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(0),
	datad => VCC,
	combout => \U1|U1|U4|Add0~0_combout\,
	cout => \U1|U1|U4|Add0~1\);

-- Location: LCCOMB_X36_Y19_N16
\U1|U1|U4|count[0]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|count[0]~5_combout\ = !\U1|U1|U4|Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|U1|U4|Add0~0_combout\,
	combout => \U1|U1|U4|count[0]~5_combout\);

-- Location: FF_X36_Y19_N17
\U1|U1|U4|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|count[0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(0));

-- Location: LCCOMB_X35_Y19_N2
\U1|U1|U4|Add0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~2_combout\ = (\U1|U1|U4|count\(1) & (!\U1|U1|U4|Add0~1\)) # (!\U1|U1|U4|count\(1) & ((\U1|U1|U4|Add0~1\) # (GND)))
-- \U1|U1|U4|Add0~3\ = CARRY((!\U1|U1|U4|Add0~1\) # (!\U1|U1|U4|count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(1),
	datad => VCC,
	cin => \U1|U1|U4|Add0~1\,
	combout => \U1|U1|U4|Add0~2_combout\,
	cout => \U1|U1|U4|Add0~3\);

-- Location: FF_X35_Y19_N3
\U1|U1|U4|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(1));

-- Location: LCCOMB_X35_Y19_N4
\U1|U1|U4|Add0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~4_combout\ = (\U1|U1|U4|count\(2) & (\U1|U1|U4|Add0~3\ $ (GND))) # (!\U1|U1|U4|count\(2) & (!\U1|U1|U4|Add0~3\ & VCC))
-- \U1|U1|U4|Add0~5\ = CARRY((\U1|U1|U4|count\(2) & !\U1|U1|U4|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(2),
	datad => VCC,
	cin => \U1|U1|U4|Add0~3\,
	combout => \U1|U1|U4|Add0~4_combout\,
	cout => \U1|U1|U4|Add0~5\);

-- Location: LCCOMB_X34_Y19_N2
\U1|U1|U4|count~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|count~0_combout\ = (\U1|U1|U4|Add0~4_combout\ & ((!\U1|U1|U4|Equal0~9_combout\) # (!\U1|U1|U4|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|Equal0~4_combout\,
	datac => \U1|U1|U4|Equal0~9_combout\,
	datad => \U1|U1|U4|Add0~4_combout\,
	combout => \U1|U1|U4|count~0_combout\);

-- Location: FF_X34_Y19_N3
\U1|U1|U4|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|count~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(2));

-- Location: LCCOMB_X35_Y19_N6
\U1|U1|U4|Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~6_combout\ = (\U1|U1|U4|count\(3) & (!\U1|U1|U4|Add0~5\)) # (!\U1|U1|U4|count\(3) & ((\U1|U1|U4|Add0~5\) # (GND)))
-- \U1|U1|U4|Add0~7\ = CARRY((!\U1|U1|U4|Add0~5\) # (!\U1|U1|U4|count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(3),
	datad => VCC,
	cin => \U1|U1|U4|Add0~5\,
	combout => \U1|U1|U4|Add0~6_combout\,
	cout => \U1|U1|U4|Add0~7\);

-- Location: FF_X35_Y19_N7
\U1|U1|U4|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(3));

-- Location: LCCOMB_X35_Y19_N8
\U1|U1|U4|Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~8_combout\ = (\U1|U1|U4|count\(4) & (\U1|U1|U4|Add0~7\ $ (GND))) # (!\U1|U1|U4|count\(4) & (!\U1|U1|U4|Add0~7\ & VCC))
-- \U1|U1|U4|Add0~9\ = CARRY((\U1|U1|U4|count\(4) & !\U1|U1|U4|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(4),
	datad => VCC,
	cin => \U1|U1|U4|Add0~7\,
	combout => \U1|U1|U4|Add0~8_combout\,
	cout => \U1|U1|U4|Add0~9\);

-- Location: FF_X35_Y19_N9
\U1|U1|U4|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(4));

-- Location: LCCOMB_X35_Y19_N10
\U1|U1|U4|Add0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~10_combout\ = (\U1|U1|U4|count\(5) & (!\U1|U1|U4|Add0~9\)) # (!\U1|U1|U4|count\(5) & ((\U1|U1|U4|Add0~9\) # (GND)))
-- \U1|U1|U4|Add0~11\ = CARRY((!\U1|U1|U4|Add0~9\) # (!\U1|U1|U4|count\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(5),
	datad => VCC,
	cin => \U1|U1|U4|Add0~9\,
	combout => \U1|U1|U4|Add0~10_combout\,
	cout => \U1|U1|U4|Add0~11\);

-- Location: FF_X35_Y19_N11
\U1|U1|U4|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(5));

-- Location: LCCOMB_X35_Y19_N12
\U1|U1|U4|Add0~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~12_combout\ = (\U1|U1|U4|count\(6) & (\U1|U1|U4|Add0~11\ $ (GND))) # (!\U1|U1|U4|count\(6) & (!\U1|U1|U4|Add0~11\ & VCC))
-- \U1|U1|U4|Add0~13\ = CARRY((\U1|U1|U4|count\(6) & !\U1|U1|U4|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(6),
	datad => VCC,
	cin => \U1|U1|U4|Add0~11\,
	combout => \U1|U1|U4|Add0~12_combout\,
	cout => \U1|U1|U4|Add0~13\);

-- Location: LCCOMB_X34_Y19_N14
\U1|U1|U4|count~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|count~1_combout\ = (\U1|U1|U4|Add0~12_combout\ & ((!\U1|U1|U4|Equal0~4_combout\) # (!\U1|U1|U4|Equal0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|Equal0~9_combout\,
	datab => \U1|U1|U4|Equal0~4_combout\,
	datac => \U1|U1|U4|Add0~12_combout\,
	combout => \U1|U1|U4|count~1_combout\);

-- Location: FF_X34_Y19_N15
\U1|U1|U4|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|count~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(6));

-- Location: LCCOMB_X35_Y19_N14
\U1|U1|U4|Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~14_combout\ = (\U1|U1|U4|count\(7) & (!\U1|U1|U4|Add0~13\)) # (!\U1|U1|U4|count\(7) & ((\U1|U1|U4|Add0~13\) # (GND)))
-- \U1|U1|U4|Add0~15\ = CARRY((!\U1|U1|U4|Add0~13\) # (!\U1|U1|U4|count\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(7),
	datad => VCC,
	cin => \U1|U1|U4|Add0~13\,
	combout => \U1|U1|U4|Add0~14_combout\,
	cout => \U1|U1|U4|Add0~15\);

-- Location: LCCOMB_X34_Y19_N16
\U1|U1|U4|count~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|count~2_combout\ = (\U1|U1|U4|Add0~14_combout\ & ((!\U1|U1|U4|Equal0~4_combout\) # (!\U1|U1|U4|Equal0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|Equal0~9_combout\,
	datab => \U1|U1|U4|Equal0~4_combout\,
	datac => \U1|U1|U4|Add0~14_combout\,
	combout => \U1|U1|U4|count~2_combout\);

-- Location: FF_X34_Y19_N17
\U1|U1|U4|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|count~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(7));

-- Location: LCCOMB_X34_Y19_N10
\U1|U1|U4|Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~1_combout\ = (!\U1|U1|U4|count\(5) & (\U1|U1|U4|count\(6) & (!\U1|U1|U4|count\(4) & \U1|U1|U4|count\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(5),
	datab => \U1|U1|U4|count\(6),
	datac => \U1|U1|U4|count\(4),
	datad => \U1|U1|U4|count\(7),
	combout => \U1|U1|U4|Equal0~1_combout\);

-- Location: LCCOMB_X34_Y19_N20
\U1|U1|U4|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~0_combout\ = (!\U1|U1|U4|count\(1) & (\U1|U1|U4|count\(2) & (\U1|U1|U4|count\(0) & !\U1|U1|U4|count\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(1),
	datab => \U1|U1|U4|count\(2),
	datac => \U1|U1|U4|count\(0),
	datad => \U1|U1|U4|count\(3),
	combout => \U1|U1|U4|Equal0~0_combout\);

-- Location: LCCOMB_X34_Y19_N26
\U1|U1|U4|Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~3_combout\ = (!\U1|U1|U4|count\(13) & (!\U1|U1|U4|count\(14) & (!\U1|U1|U4|count\(15) & !\U1|U1|U4|count\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(13),
	datab => \U1|U1|U4|count\(14),
	datac => \U1|U1|U4|count\(15),
	datad => \U1|U1|U4|count\(12),
	combout => \U1|U1|U4|Equal0~3_combout\);

-- Location: LCCOMB_X35_Y19_N16
\U1|U1|U4|Add0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~16_combout\ = (\U1|U1|U4|count\(8) & (\U1|U1|U4|Add0~15\ $ (GND))) # (!\U1|U1|U4|count\(8) & (!\U1|U1|U4|Add0~15\ & VCC))
-- \U1|U1|U4|Add0~17\ = CARRY((\U1|U1|U4|count\(8) & !\U1|U1|U4|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(8),
	datad => VCC,
	cin => \U1|U1|U4|Add0~15\,
	combout => \U1|U1|U4|Add0~16_combout\,
	cout => \U1|U1|U4|Add0~17\);

-- Location: LCCOMB_X34_Y19_N12
\U1|U1|U4|count~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|count~3_combout\ = (\U1|U1|U4|Add0~16_combout\ & ((!\U1|U1|U4|Equal0~9_combout\) # (!\U1|U1|U4|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|Equal0~4_combout\,
	datac => \U1|U1|U4|Equal0~9_combout\,
	datad => \U1|U1|U4|Add0~16_combout\,
	combout => \U1|U1|U4|count~3_combout\);

-- Location: FF_X34_Y19_N13
\U1|U1|U4|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|count~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(8));

-- Location: LCCOMB_X35_Y19_N18
\U1|U1|U4|Add0~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~18_combout\ = (\U1|U1|U4|count\(9) & (!\U1|U1|U4|Add0~17\)) # (!\U1|U1|U4|count\(9) & ((\U1|U1|U4|Add0~17\) # (GND)))
-- \U1|U1|U4|Add0~19\ = CARRY((!\U1|U1|U4|Add0~17\) # (!\U1|U1|U4|count\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(9),
	datad => VCC,
	cin => \U1|U1|U4|Add0~17\,
	combout => \U1|U1|U4|Add0~18_combout\,
	cout => \U1|U1|U4|Add0~19\);

-- Location: FF_X35_Y19_N19
\U1|U1|U4|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(9));

-- Location: LCCOMB_X35_Y19_N20
\U1|U1|U4|Add0~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~20_combout\ = (\U1|U1|U4|count\(10) & (\U1|U1|U4|Add0~19\ $ (GND))) # (!\U1|U1|U4|count\(10) & (!\U1|U1|U4|Add0~19\ & VCC))
-- \U1|U1|U4|Add0~21\ = CARRY((\U1|U1|U4|count\(10) & !\U1|U1|U4|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(10),
	datad => VCC,
	cin => \U1|U1|U4|Add0~19\,
	combout => \U1|U1|U4|Add0~20_combout\,
	cout => \U1|U1|U4|Add0~21\);

-- Location: FF_X35_Y19_N21
\U1|U1|U4|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(10));

-- Location: LCCOMB_X34_Y19_N24
\U1|U1|U4|Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~2_combout\ = (\U1|U1|U4|count\(8) & (!\U1|U1|U4|count\(9) & (!\U1|U1|U4|count\(10) & \U1|U1|U4|count\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(8),
	datab => \U1|U1|U4|count\(9),
	datac => \U1|U1|U4|count\(10),
	datad => \U1|U1|U4|count\(11),
	combout => \U1|U1|U4|Equal0~2_combout\);

-- Location: LCCOMB_X34_Y19_N28
\U1|U1|U4|Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~4_combout\ = (\U1|U1|U4|Equal0~1_combout\ & (\U1|U1|U4|Equal0~0_combout\ & (\U1|U1|U4|Equal0~3_combout\ & \U1|U1|U4|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|Equal0~1_combout\,
	datab => \U1|U1|U4|Equal0~0_combout\,
	datac => \U1|U1|U4|Equal0~3_combout\,
	datad => \U1|U1|U4|Equal0~2_combout\,
	combout => \U1|U1|U4|Equal0~4_combout\);

-- Location: LCCOMB_X35_Y19_N22
\U1|U1|U4|Add0~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~22_combout\ = (\U1|U1|U4|count\(11) & (!\U1|U1|U4|Add0~21\)) # (!\U1|U1|U4|count\(11) & ((\U1|U1|U4|Add0~21\) # (GND)))
-- \U1|U1|U4|Add0~23\ = CARRY((!\U1|U1|U4|Add0~21\) # (!\U1|U1|U4|count\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(11),
	datad => VCC,
	cin => \U1|U1|U4|Add0~21\,
	combout => \U1|U1|U4|Add0~22_combout\,
	cout => \U1|U1|U4|Add0~23\);

-- Location: LCCOMB_X34_Y19_N6
\U1|U1|U4|count~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|count~4_combout\ = (\U1|U1|U4|Add0~22_combout\ & ((!\U1|U1|U4|Equal0~9_combout\) # (!\U1|U1|U4|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|Equal0~4_combout\,
	datac => \U1|U1|U4|Equal0~9_combout\,
	datad => \U1|U1|U4|Add0~22_combout\,
	combout => \U1|U1|U4|count~4_combout\);

-- Location: FF_X34_Y19_N7
\U1|U1|U4|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|count~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(11));

-- Location: LCCOMB_X35_Y19_N24
\U1|U1|U4|Add0~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~24_combout\ = (\U1|U1|U4|count\(12) & (\U1|U1|U4|Add0~23\ $ (GND))) # (!\U1|U1|U4|count\(12) & (!\U1|U1|U4|Add0~23\ & VCC))
-- \U1|U1|U4|Add0~25\ = CARRY((\U1|U1|U4|count\(12) & !\U1|U1|U4|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(12),
	datad => VCC,
	cin => \U1|U1|U4|Add0~23\,
	combout => \U1|U1|U4|Add0~24_combout\,
	cout => \U1|U1|U4|Add0~25\);

-- Location: FF_X35_Y19_N25
\U1|U1|U4|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(12));

-- Location: LCCOMB_X35_Y19_N26
\U1|U1|U4|Add0~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~26_combout\ = (\U1|U1|U4|count\(13) & (!\U1|U1|U4|Add0~25\)) # (!\U1|U1|U4|count\(13) & ((\U1|U1|U4|Add0~25\) # (GND)))
-- \U1|U1|U4|Add0~27\ = CARRY((!\U1|U1|U4|Add0~25\) # (!\U1|U1|U4|count\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(13),
	datad => VCC,
	cin => \U1|U1|U4|Add0~25\,
	combout => \U1|U1|U4|Add0~26_combout\,
	cout => \U1|U1|U4|Add0~27\);

-- Location: FF_X35_Y19_N27
\U1|U1|U4|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(13));

-- Location: LCCOMB_X35_Y19_N28
\U1|U1|U4|Add0~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~28_combout\ = (\U1|U1|U4|count\(14) & (\U1|U1|U4|Add0~27\ $ (GND))) # (!\U1|U1|U4|count\(14) & (!\U1|U1|U4|Add0~27\ & VCC))
-- \U1|U1|U4|Add0~29\ = CARRY((\U1|U1|U4|count\(14) & !\U1|U1|U4|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(14),
	datad => VCC,
	cin => \U1|U1|U4|Add0~27\,
	combout => \U1|U1|U4|Add0~28_combout\,
	cout => \U1|U1|U4|Add0~29\);

-- Location: FF_X35_Y19_N29
\U1|U1|U4|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(14));

-- Location: LCCOMB_X35_Y19_N30
\U1|U1|U4|Add0~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~30_combout\ = (\U1|U1|U4|count\(15) & (!\U1|U1|U4|Add0~29\)) # (!\U1|U1|U4|count\(15) & ((\U1|U1|U4|Add0~29\) # (GND)))
-- \U1|U1|U4|Add0~31\ = CARRY((!\U1|U1|U4|Add0~29\) # (!\U1|U1|U4|count\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(15),
	datad => VCC,
	cin => \U1|U1|U4|Add0~29\,
	combout => \U1|U1|U4|Add0~30_combout\,
	cout => \U1|U1|U4|Add0~31\);

-- Location: FF_X35_Y19_N31
\U1|U1|U4|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(15));

-- Location: LCCOMB_X35_Y18_N0
\U1|U1|U4|Add0~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~32_combout\ = (\U1|U1|U4|count\(16) & (\U1|U1|U4|Add0~31\ $ (GND))) # (!\U1|U1|U4|count\(16) & (!\U1|U1|U4|Add0~31\ & VCC))
-- \U1|U1|U4|Add0~33\ = CARRY((\U1|U1|U4|count\(16) & !\U1|U1|U4|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(16),
	datad => VCC,
	cin => \U1|U1|U4|Add0~31\,
	combout => \U1|U1|U4|Add0~32_combout\,
	cout => \U1|U1|U4|Add0~33\);

-- Location: FF_X35_Y18_N1
\U1|U1|U4|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(16));

-- Location: LCCOMB_X35_Y18_N2
\U1|U1|U4|Add0~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~34_combout\ = (\U1|U1|U4|count\(17) & (!\U1|U1|U4|Add0~33\)) # (!\U1|U1|U4|count\(17) & ((\U1|U1|U4|Add0~33\) # (GND)))
-- \U1|U1|U4|Add0~35\ = CARRY((!\U1|U1|U4|Add0~33\) # (!\U1|U1|U4|count\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(17),
	datad => VCC,
	cin => \U1|U1|U4|Add0~33\,
	combout => \U1|U1|U4|Add0~34_combout\,
	cout => \U1|U1|U4|Add0~35\);

-- Location: FF_X35_Y18_N3
\U1|U1|U4|count[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(17));

-- Location: LCCOMB_X35_Y18_N4
\U1|U1|U4|Add0~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~36_combout\ = (\U1|U1|U4|count\(18) & (\U1|U1|U4|Add0~35\ $ (GND))) # (!\U1|U1|U4|count\(18) & (!\U1|U1|U4|Add0~35\ & VCC))
-- \U1|U1|U4|Add0~37\ = CARRY((\U1|U1|U4|count\(18) & !\U1|U1|U4|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(18),
	datad => VCC,
	cin => \U1|U1|U4|Add0~35\,
	combout => \U1|U1|U4|Add0~36_combout\,
	cout => \U1|U1|U4|Add0~37\);

-- Location: FF_X35_Y18_N5
\U1|U1|U4|count[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(18));

-- Location: LCCOMB_X35_Y18_N6
\U1|U1|U4|Add0~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~38_combout\ = (\U1|U1|U4|count\(19) & (!\U1|U1|U4|Add0~37\)) # (!\U1|U1|U4|count\(19) & ((\U1|U1|U4|Add0~37\) # (GND)))
-- \U1|U1|U4|Add0~39\ = CARRY((!\U1|U1|U4|Add0~37\) # (!\U1|U1|U4|count\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(19),
	datad => VCC,
	cin => \U1|U1|U4|Add0~37\,
	combout => \U1|U1|U4|Add0~38_combout\,
	cout => \U1|U1|U4|Add0~39\);

-- Location: FF_X35_Y18_N7
\U1|U1|U4|count[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(19));

-- Location: LCCOMB_X34_Y19_N30
\U1|U1|U4|Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~5_combout\ = (!\U1|U1|U4|count\(18) & (!\U1|U1|U4|count\(16) & (!\U1|U1|U4|count\(19) & !\U1|U1|U4|count\(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(18),
	datab => \U1|U1|U4|count\(16),
	datac => \U1|U1|U4|count\(19),
	datad => \U1|U1|U4|count\(17),
	combout => \U1|U1|U4|Equal0~5_combout\);

-- Location: LCCOMB_X35_Y18_N8
\U1|U1|U4|Add0~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~40_combout\ = (\U1|U1|U4|count\(20) & (\U1|U1|U4|Add0~39\ $ (GND))) # (!\U1|U1|U4|count\(20) & (!\U1|U1|U4|Add0~39\ & VCC))
-- \U1|U1|U4|Add0~41\ = CARRY((\U1|U1|U4|count\(20) & !\U1|U1|U4|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(20),
	datad => VCC,
	cin => \U1|U1|U4|Add0~39\,
	combout => \U1|U1|U4|Add0~40_combout\,
	cout => \U1|U1|U4|Add0~41\);

-- Location: FF_X35_Y18_N9
\U1|U1|U4|count[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~40_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(20));

-- Location: LCCOMB_X35_Y18_N10
\U1|U1|U4|Add0~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~42_combout\ = (\U1|U1|U4|count\(21) & (!\U1|U1|U4|Add0~41\)) # (!\U1|U1|U4|count\(21) & ((\U1|U1|U4|Add0~41\) # (GND)))
-- \U1|U1|U4|Add0~43\ = CARRY((!\U1|U1|U4|Add0~41\) # (!\U1|U1|U4|count\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(21),
	datad => VCC,
	cin => \U1|U1|U4|Add0~41\,
	combout => \U1|U1|U4|Add0~42_combout\,
	cout => \U1|U1|U4|Add0~43\);

-- Location: FF_X35_Y18_N11
\U1|U1|U4|count[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~42_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(21));

-- Location: LCCOMB_X35_Y18_N12
\U1|U1|U4|Add0~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~44_combout\ = (\U1|U1|U4|count\(22) & (\U1|U1|U4|Add0~43\ $ (GND))) # (!\U1|U1|U4|count\(22) & (!\U1|U1|U4|Add0~43\ & VCC))
-- \U1|U1|U4|Add0~45\ = CARRY((\U1|U1|U4|count\(22) & !\U1|U1|U4|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(22),
	datad => VCC,
	cin => \U1|U1|U4|Add0~43\,
	combout => \U1|U1|U4|Add0~44_combout\,
	cout => \U1|U1|U4|Add0~45\);

-- Location: FF_X35_Y18_N13
\U1|U1|U4|count[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~44_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(22));

-- Location: LCCOMB_X35_Y18_N14
\U1|U1|U4|Add0~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~46_combout\ = (\U1|U1|U4|count\(23) & (!\U1|U1|U4|Add0~45\)) # (!\U1|U1|U4|count\(23) & ((\U1|U1|U4|Add0~45\) # (GND)))
-- \U1|U1|U4|Add0~47\ = CARRY((!\U1|U1|U4|Add0~45\) # (!\U1|U1|U4|count\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(23),
	datad => VCC,
	cin => \U1|U1|U4|Add0~45\,
	combout => \U1|U1|U4|Add0~46_combout\,
	cout => \U1|U1|U4|Add0~47\);

-- Location: FF_X35_Y18_N15
\U1|U1|U4|count[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(23));

-- Location: LCCOMB_X35_Y18_N16
\U1|U1|U4|Add0~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~48_combout\ = (\U1|U1|U4|count\(24) & (\U1|U1|U4|Add0~47\ $ (GND))) # (!\U1|U1|U4|count\(24) & (!\U1|U1|U4|Add0~47\ & VCC))
-- \U1|U1|U4|Add0~49\ = CARRY((\U1|U1|U4|count\(24) & !\U1|U1|U4|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(24),
	datad => VCC,
	cin => \U1|U1|U4|Add0~47\,
	combout => \U1|U1|U4|Add0~48_combout\,
	cout => \U1|U1|U4|Add0~49\);

-- Location: FF_X35_Y18_N17
\U1|U1|U4|count[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(24));

-- Location: LCCOMB_X35_Y18_N18
\U1|U1|U4|Add0~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~50_combout\ = (\U1|U1|U4|count\(25) & (!\U1|U1|U4|Add0~49\)) # (!\U1|U1|U4|count\(25) & ((\U1|U1|U4|Add0~49\) # (GND)))
-- \U1|U1|U4|Add0~51\ = CARRY((!\U1|U1|U4|Add0~49\) # (!\U1|U1|U4|count\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(25),
	datad => VCC,
	cin => \U1|U1|U4|Add0~49\,
	combout => \U1|U1|U4|Add0~50_combout\,
	cout => \U1|U1|U4|Add0~51\);

-- Location: FF_X35_Y18_N19
\U1|U1|U4|count[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(25));

-- Location: LCCOMB_X35_Y18_N20
\U1|U1|U4|Add0~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~52_combout\ = (\U1|U1|U4|count\(26) & (\U1|U1|U4|Add0~51\ $ (GND))) # (!\U1|U1|U4|count\(26) & (!\U1|U1|U4|Add0~51\ & VCC))
-- \U1|U1|U4|Add0~53\ = CARRY((\U1|U1|U4|count\(26) & !\U1|U1|U4|Add0~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(26),
	datad => VCC,
	cin => \U1|U1|U4|Add0~51\,
	combout => \U1|U1|U4|Add0~52_combout\,
	cout => \U1|U1|U4|Add0~53\);

-- Location: FF_X35_Y18_N21
\U1|U1|U4|count[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(26));

-- Location: LCCOMB_X35_Y18_N22
\U1|U1|U4|Add0~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~54_combout\ = (\U1|U1|U4|count\(27) & (!\U1|U1|U4|Add0~53\)) # (!\U1|U1|U4|count\(27) & ((\U1|U1|U4|Add0~53\) # (GND)))
-- \U1|U1|U4|Add0~55\ = CARRY((!\U1|U1|U4|Add0~53\) # (!\U1|U1|U4|count\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(27),
	datad => VCC,
	cin => \U1|U1|U4|Add0~53\,
	combout => \U1|U1|U4|Add0~54_combout\,
	cout => \U1|U1|U4|Add0~55\);

-- Location: FF_X35_Y18_N23
\U1|U1|U4|count[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(27));

-- Location: LCCOMB_X35_Y18_N24
\U1|U1|U4|Add0~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~56_combout\ = (\U1|U1|U4|count\(28) & (\U1|U1|U4|Add0~55\ $ (GND))) # (!\U1|U1|U4|count\(28) & (!\U1|U1|U4|Add0~55\ & VCC))
-- \U1|U1|U4|Add0~57\ = CARRY((\U1|U1|U4|count\(28) & !\U1|U1|U4|Add0~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(28),
	datad => VCC,
	cin => \U1|U1|U4|Add0~55\,
	combout => \U1|U1|U4|Add0~56_combout\,
	cout => \U1|U1|U4|Add0~57\);

-- Location: FF_X35_Y18_N25
\U1|U1|U4|count[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~56_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(28));

-- Location: LCCOMB_X35_Y18_N26
\U1|U1|U4|Add0~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~58_combout\ = (\U1|U1|U4|count\(29) & (!\U1|U1|U4|Add0~57\)) # (!\U1|U1|U4|count\(29) & ((\U1|U1|U4|Add0~57\) # (GND)))
-- \U1|U1|U4|Add0~59\ = CARRY((!\U1|U1|U4|Add0~57\) # (!\U1|U1|U4|count\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(29),
	datad => VCC,
	cin => \U1|U1|U4|Add0~57\,
	combout => \U1|U1|U4|Add0~58_combout\,
	cout => \U1|U1|U4|Add0~59\);

-- Location: FF_X35_Y18_N27
\U1|U1|U4|count[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~58_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(29));

-- Location: LCCOMB_X35_Y18_N28
\U1|U1|U4|Add0~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~60_combout\ = (\U1|U1|U4|count\(30) & (\U1|U1|U4|Add0~59\ $ (GND))) # (!\U1|U1|U4|count\(30) & (!\U1|U1|U4|Add0~59\ & VCC))
-- \U1|U1|U4|Add0~61\ = CARRY((\U1|U1|U4|count\(30) & !\U1|U1|U4|Add0~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U4|count\(30),
	datad => VCC,
	cin => \U1|U1|U4|Add0~59\,
	combout => \U1|U1|U4|Add0~60_combout\,
	cout => \U1|U1|U4|Add0~61\);

-- Location: FF_X35_Y18_N29
\U1|U1|U4|count[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~60_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(30));

-- Location: LCCOMB_X35_Y18_N30
\U1|U1|U4|Add0~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Add0~62_combout\ = \U1|U1|U4|count\(31) $ (\U1|U1|U4|Add0~61\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(31),
	cin => \U1|U1|U4|Add0~61\,
	combout => \U1|U1|U4|Add0~62_combout\);

-- Location: FF_X35_Y18_N31
\U1|U1|U4|count[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|Add0~62_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|count\(31));

-- Location: LCCOMB_X34_Y19_N4
\U1|U1|U4|Equal0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~8_combout\ = (!\U1|U1|U4|count\(30) & (!\U1|U1|U4|count\(28) & (!\U1|U1|U4|count\(29) & !\U1|U1|U4|count\(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(30),
	datab => \U1|U1|U4|count\(28),
	datac => \U1|U1|U4|count\(29),
	datad => \U1|U1|U4|count\(31),
	combout => \U1|U1|U4|Equal0~8_combout\);

-- Location: LCCOMB_X34_Y19_N8
\U1|U1|U4|Equal0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~6_combout\ = (!\U1|U1|U4|count\(21) & (!\U1|U1|U4|count\(23) & (!\U1|U1|U4|count\(20) & !\U1|U1|U4|count\(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(21),
	datab => \U1|U1|U4|count\(23),
	datac => \U1|U1|U4|count\(20),
	datad => \U1|U1|U4|count\(22),
	combout => \U1|U1|U4|Equal0~6_combout\);

-- Location: LCCOMB_X34_Y19_N18
\U1|U1|U4|Equal0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~7_combout\ = (!\U1|U1|U4|count\(25) & (!\U1|U1|U4|count\(27) & (!\U1|U1|U4|count\(26) & !\U1|U1|U4|count\(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|count\(25),
	datab => \U1|U1|U4|count\(27),
	datac => \U1|U1|U4|count\(26),
	datad => \U1|U1|U4|count\(24),
	combout => \U1|U1|U4|Equal0~7_combout\);

-- Location: LCCOMB_X34_Y19_N22
\U1|U1|U4|Equal0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|Equal0~9_combout\ = (\U1|U1|U4|Equal0~5_combout\ & (\U1|U1|U4|Equal0~8_combout\ & (\U1|U1|U4|Equal0~6_combout\ & \U1|U1|U4|Equal0~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|Equal0~5_combout\,
	datab => \U1|U1|U4|Equal0~8_combout\,
	datac => \U1|U1|U4|Equal0~6_combout\,
	datad => \U1|U1|U4|Equal0~7_combout\,
	combout => \U1|U1|U4|Equal0~9_combout\);

-- Location: LCCOMB_X34_Y19_N0
\U1|U1|U4|tmp~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U4|tmp~0_combout\ = \U1|U1|U4|tmp~q\ $ (((\U1|U1|U4|Equal0~9_combout\ & \U1|U1|U4|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U4|Equal0~9_combout\,
	datab => \U1|U1|U4|Equal0~4_combout\,
	datac => \U1|U1|U4|tmp~q\,
	combout => \U1|U1|U4|tmp~0_combout\);

-- Location: FF_X34_Y19_N1
\U1|U1|U4|tmp\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U1|U4|tmp~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U4|tmp~q\);

-- Location: CLKCTRL_G17
\U1|U1|U4|tmp~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U1|U1|U4|tmp~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U1|U1|U4|tmp~clkctrl_outclk\);

-- Location: IOIBUF_X40_Y0_N22
\LIN[3]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_LIN(3),
	o => \LIN[3]~input_o\);

-- Location: IOIBUF_X46_Y0_N8
\LIN[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_LIN(2),
	o => \LIN[2]~input_o\);

-- Location: LCCOMB_X46_Y34_N28
\U1|U2|U1|Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|Selector3~0_combout\ = (\U1|U2|U1|CurrentState.STATE_Write~q\) # ((\U1|U2|U1|CurrentState.STATE_Data_Accept~q\ & \U1|U1|U1|CurrentState.STATE_WARNNING~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U2|U1|CurrentState.STATE_Write~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Data_Accept~q\,
	datad => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	combout => \U1|U2|U1|Selector3~0_combout\);

-- Location: FF_X46_Y34_N29
\U1|U2|U1|CurrentState.STATE_Data_Accept\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U1|Selector3~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Data_Accept~q\);

-- Location: LCCOMB_X46_Y34_N18
\U1|U1|U1|Selector2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U1|Selector2~0_combout\ = (\U1|U2|U1|CurrentState.STATE_Data_Accept~q\ & ((\U1|U1|U1|CurrentState.STATE_WARNNING~q\) # ((\U1|U1|U1|CurrentState.STATE_VALIDATION~q\)))) # (!\U1|U2|U1|CurrentState.STATE_Data_Accept~q\ & 
-- (((\U1|U1|U1|CurrentState.STATE_VALIDATION~q\ & !\U1|U1|U2|U3|Y~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	datab => \U1|U2|U1|CurrentState.STATE_Data_Accept~q\,
	datac => \U1|U1|U1|CurrentState.STATE_VALIDATION~q\,
	datad => \U1|U1|U2|U3|Y~1_combout\,
	combout => \U1|U1|U1|Selector2~0_combout\);

-- Location: FF_X46_Y34_N19
\U1|U1|U1|CurrentState.STATE_VALIDATION\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U1|Selector2~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U1|CurrentState.STATE_VALIDATION~q\);

-- Location: LCCOMB_X46_Y34_N12
\U1|U1|U1|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U1|Selector0~0_combout\ = ((\U1|U1|U1|CurrentState.STATE_SCAN~q\ & ((\U1|U2|U1|CurrentState.STATE_Data_Accept~q\) # (!\U1|U1|U1|CurrentState.STATE_VALIDATION~q\)))) # (!\U1|U1|U2|U3|Y~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U3|Y~1_combout\,
	datab => \U1|U1|U1|CurrentState.STATE_VALIDATION~q\,
	datac => \U1|U1|U1|CurrentState.STATE_SCAN~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Data_Accept~q\,
	combout => \U1|U1|U1|Selector0~0_combout\);

-- Location: FF_X46_Y34_N13
\U1|U1|U1|CurrentState.STATE_SCAN\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U1|Selector0~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U1|CurrentState.STATE_SCAN~q\);

-- Location: LCCOMB_X46_Y34_N20
\U1|U1|U2|U1|U3|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U1|U3|F0|Q~0_combout\ = \U1|U1|U2|U1|U3|F0|Q~q\ $ (((\U1|U1|U2|U3|Y~1_combout\ & !\U1|U1|U1|CurrentState.STATE_SCAN~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U3|Y~1_combout\,
	datac => \U1|U1|U2|U1|U3|F0|Q~q\,
	datad => \U1|U1|U1|CurrentState.STATE_SCAN~q\,
	combout => \U1|U1|U2|U1|U3|F0|Q~0_combout\);

-- Location: FF_X46_Y34_N21
\U1|U1|U2|U1|U3|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U2|U1|U3|F0|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U2|U1|U3|F0|Q~q\);

-- Location: LCCOMB_X46_Y34_N30
\U1|U1|U2|U1|U3|F1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U1|U3|F1|Q~0_combout\ = \U1|U1|U2|U1|U3|F1|Q~q\ $ (((\U1|U1|U2|U3|Y~1_combout\ & (\U1|U1|U2|U1|U3|F0|Q~q\ & !\U1|U1|U1|CurrentState.STATE_SCAN~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U3|Y~1_combout\,
	datab => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \U1|U1|U2|U1|U3|F1|Q~q\,
	datad => \U1|U1|U1|CurrentState.STATE_SCAN~q\,
	combout => \U1|U1|U2|U1|U3|F1|Q~0_combout\);

-- Location: FF_X46_Y34_N31
\U1|U1|U2|U1|U3|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U2|U1|U3|F1|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U2|U1|U3|F1|Q~q\);

-- Location: IOIBUF_X51_Y0_N22
\LIN[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_LIN(1),
	o => \LIN[1]~input_o\);

-- Location: IOIBUF_X14_Y0_N1
\LIN[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_LIN(0),
	o => \LIN[0]~input_o\);

-- Location: LCCOMB_X46_Y34_N24
\U1|U1|U2|U3|Y~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U3|Y~0_combout\ = (\U1|U1|U2|U1|U3|F1|Q~q\ & (((\U1|U1|U2|U1|U3|F0|Q~q\)))) # (!\U1|U1|U2|U1|U3|F1|Q~q\ & ((\U1|U1|U2|U1|U3|F0|Q~q\ & (\LIN[1]~input_o\)) # (!\U1|U1|U2|U1|U3|F0|Q~q\ & ((\LIN[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LIN[1]~input_o\,
	datab => \LIN[0]~input_o\,
	datac => \U1|U1|U2|U1|U3|F1|Q~q\,
	datad => \U1|U1|U2|U1|U3|F0|Q~q\,
	combout => \U1|U1|U2|U3|Y~0_combout\);

-- Location: LCCOMB_X46_Y34_N26
\U1|U1|U2|U3|Y~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U3|Y~1_combout\ = (\U1|U1|U2|U1|U3|F1|Q~q\ & ((\U1|U1|U2|U3|Y~0_combout\ & (\LIN[3]~input_o\)) # (!\U1|U1|U2|U3|Y~0_combout\ & ((\LIN[2]~input_o\))))) # (!\U1|U1|U2|U1|U3|F1|Q~q\ & (((\U1|U1|U2|U3|Y~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LIN[3]~input_o\,
	datab => \LIN[2]~input_o\,
	datac => \U1|U1|U2|U1|U3|F1|Q~q\,
	datad => \U1|U1|U2|U3|Y~0_combout\,
	combout => \U1|U1|U2|U3|Y~1_combout\);

-- Location: LCCOMB_X46_Y34_N22
\U1|U1|U1|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U1|Selector1~0_combout\ = (\U1|U1|U2|U3|Y~1_combout\ & (!\U1|U2|U1|CurrentState.STATE_Data_Accept~q\ & (\U1|U1|U1|CurrentState.STATE_WARNNING~q\))) # (!\U1|U1|U2|U3|Y~1_combout\ & (((!\U1|U2|U1|CurrentState.STATE_Data_Accept~q\ & 
-- \U1|U1|U1|CurrentState.STATE_WARNNING~q\)) # (!\U1|U1|U1|CurrentState.STATE_SCAN~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000001110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U3|Y~1_combout\,
	datab => \U1|U2|U1|CurrentState.STATE_Data_Accept~q\,
	datac => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	datad => \U1|U1|U1|CurrentState.STATE_SCAN~q\,
	combout => \U1|U1|U1|Selector1~0_combout\);

-- Location: FF_X46_Y34_N23
\U1|U1|U1|CurrentState.STATE_WARNNING\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U1|Selector1~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U1|CurrentState.STATE_WARNNING~q\);

-- Location: LCCOMB_X46_Y35_N0
\U1|U2|U2|COUNTER_2|U2|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_2|U2|F0|Q~0_combout\ = \U1|U2|U2|COUNTER_2|U2|F0|Q~q\ $ (((\U1|U2|U1|CurrentState.STATE_Write~q\) # (\U1|U2|U1|CurrentState.STATE_Read~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Write~q\,
	datac => \U1|U2|U2|COUNTER_2|U2|F0|Q~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Read~q\,
	combout => \U1|U2|U2|COUNTER_2|U2|F0|Q~0_combout\);

-- Location: FF_X46_Y35_N1
\U1|U2|U2|COUNTER_2|U2|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_2|U2|F0|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_2|U2|F0|Q~q\);

-- Location: LCCOMB_X46_Y35_N8
\U1|U2|U2|COUNTER_2|U1|U1|U2|Co~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_2|U1|U1|U2|Co~0_combout\ = (\U1|U2|U2|COUNTER_2|U2|F1|Q~q\ & ((\U1|U2|U1|CurrentState.STATE_Read~q\) # ((\U1|U2|U2|COUNTER_2|U2|F0|Q~q\ & \U1|U2|U1|CurrentState.STATE_Write~q\)))) # (!\U1|U2|U2|COUNTER_2|U2|F1|Q~q\ & 
-- (\U1|U2|U2|COUNTER_2|U2|F0|Q~q\ & ((\U1|U2|U1|CurrentState.STATE_Read~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_2|U2|F1|Q~q\,
	datab => \U1|U2|U2|COUNTER_2|U2|F0|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Write~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Read~q\,
	combout => \U1|U2|U2|COUNTER_2|U1|U1|U2|Co~0_combout\);

-- Location: LCCOMB_X46_Y35_N28
\U1|U2|U2|COUNTER_2|U1|U1|U3|U2|S~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_2|U1|U1|U3|U2|S~0_combout\ = \U1|U2|U1|CurrentState.STATE_Read~q\ $ (\U1|U2|U2|COUNTER_2|U1|U1|U2|Co~0_combout\ $ (\U1|U2|U2|COUNTER_2|U2|F2|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Read~q\,
	datab => \U1|U2|U2|COUNTER_2|U1|U1|U2|Co~0_combout\,
	datac => \U1|U2|U2|COUNTER_2|U2|F2|Q~q\,
	combout => \U1|U2|U2|COUNTER_2|U1|U1|U3|U2|S~0_combout\);

-- Location: FF_X46_Y35_N29
\U1|U2|U2|COUNTER_2|U2|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_2|U1|U1|U3|U2|S~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_2|U2|F2|Q~q\);

-- Location: LCCOMB_X46_Y35_N18
\U1|U2|U2|EQUAL_1|TC~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|EQUAL_1|TC~0_combout\ = (!\U1|U2|U2|COUNTER_2|U2|F2|Q~q\ & (!\U1|U2|U2|COUNTER_2|U2|F1|Q~q\ & !\U1|U2|U2|COUNTER_2|U2|F0|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U2|U2|COUNTER_2|U2|F2|Q~q\,
	datac => \U1|U2|U2|COUNTER_2|U2|F1|Q~q\,
	datad => \U1|U2|U2|COUNTER_2|U2|F0|Q~q\,
	combout => \U1|U2|U2|EQUAL_1|TC~0_combout\);

-- Location: LCCOMB_X46_Y35_N24
\U1|U2|U1|NextState.STATE_Select_Write~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|NextState.STATE_Select_Write~0_combout\ = (!\U1|U2|U1|CurrentState.STATE_Start~q\ & (\U1|U1|U1|CurrentState.STATE_WARNNING~q\ & ((!\U1|U2|U2|EQUAL_1|TC~0_combout\) # (!\U1|U2|U2|COUNTER_2|U2|F3|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_2|U2|F3|Q~q\,
	datab => \U1|U2|U1|CurrentState.STATE_Start~q\,
	datac => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	datad => \U1|U2|U2|EQUAL_1|TC~0_combout\,
	combout => \U1|U2|U1|NextState.STATE_Select_Write~0_combout\);

-- Location: FF_X46_Y35_N25
\U1|U2|U1|CurrentState.STATE_Select_Write\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U1|NextState.STATE_Select_Write~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Select_Write~q\);

-- Location: LCCOMB_X51_Y35_N22
\U1|U2|U1|CurrentState.STATE_Enable_Write~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|CurrentState.STATE_Enable_Write~feeder_combout\ = \U1|U2|U1|CurrentState.STATE_Select_Write~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U1|U2|U1|CurrentState.STATE_Select_Write~q\,
	combout => \U1|U2|U1|CurrentState.STATE_Enable_Write~feeder_combout\);

-- Location: FF_X51_Y35_N23
\U1|U2|U1|CurrentState.STATE_Enable_Write\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U1|CurrentState.STATE_Enable_Write~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\);

-- Location: FF_X51_Y35_N29
\U1|U2|U1|CurrentState.STATE_Write\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Write~q\);

-- Location: LCCOMB_X46_Y35_N30
\U1|U2|U2|COUNTER_2|U1|U1|U2|U2|S\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_2|U1|U1|U2|U2|S~combout\ = \U1|U2|U2|COUNTER_2|U2|F1|Q~q\ $ (((\U1|U2|U2|COUNTER_2|U2|F0|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Write~q\ & !\U1|U2|U1|CurrentState.STATE_Read~q\)) # (!\U1|U2|U2|COUNTER_2|U2|F0|Q~q\ & 
-- ((\U1|U2|U1|CurrentState.STATE_Read~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Write~q\,
	datab => \U1|U2|U2|COUNTER_2|U2|F0|Q~q\,
	datac => \U1|U2|U2|COUNTER_2|U2|F1|Q~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Read~q\,
	combout => \U1|U2|U2|COUNTER_2|U1|U1|U2|U2|S~combout\);

-- Location: FF_X46_Y35_N31
\U1|U2|U2|COUNTER_2|U2|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_2|U1|U1|U2|U2|S~combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_2|U2|F1|Q~q\);

-- Location: LCCOMB_X46_Y35_N14
\U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0_combout\ = (\U1|U2|U2|COUNTER_2|U2|F1|Q~q\ & ((\U1|U2|U1|CurrentState.STATE_Read~q\) # ((\U1|U2|U2|COUNTER_2|U2|F2|Q~q\ & \U1|U2|U1|CurrentState.STATE_Write~q\)))) # (!\U1|U2|U2|COUNTER_2|U2|F1|Q~q\ & 
-- (\U1|U2|U2|COUNTER_2|U2|F2|Q~q\ & ((\U1|U2|U1|CurrentState.STATE_Read~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_2|U2|F1|Q~q\,
	datab => \U1|U2|U2|COUNTER_2|U2|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Write~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Read~q\,
	combout => \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0_combout\);

-- Location: LCCOMB_X46_Y35_N26
\U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~1_combout\ = \U1|U2|U2|COUNTER_2|U2|F3|Q~q\ $ (((\U1|U2|U1|CurrentState.STATE_Read~q\ & (!\U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0_combout\ & !\U1|U2|U2|COUNTER_2|U2|F0|Q~q\)) # (!\U1|U2|U1|CurrentState.STATE_Read~q\ & 
-- (\U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0_combout\ & \U1|U2|U2|COUNTER_2|U2|F0|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Read~q\,
	datab => \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~0_combout\,
	datac => \U1|U2|U2|COUNTER_2|U2|F3|Q~q\,
	datad => \U1|U2|U2|COUNTER_2|U2|F0|Q~q\,
	combout => \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~1_combout\);

-- Location: FF_X46_Y35_N27
\U1|U2|U2|COUNTER_2|U2|F3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_2|U1|U1|U4|U2|S~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_2|U2|F3|Q~q\);

-- Location: LCCOMB_X45_Y35_N26
\U1|U2|U1|NextState~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|NextState~7_combout\ = (\U1|U2|U2|EQUAL_1|TC~0_combout\ & ((\U1|U2|U2|COUNTER_2|U2|F3|Q~q\ & (!\U1|U3|U1|CurrentState.STATE_Start~q\)) # (!\U1|U2|U2|COUNTER_2|U2|F3|Q~q\ & ((\U1|U1|U1|CurrentState.STATE_WARNNING~q\))))) # 
-- (!\U1|U2|U2|EQUAL_1|TC~0_combout\ & (((\U1|U1|U1|CurrentState.STATE_WARNNING~q\)) # (!\U1|U3|U1|CurrentState.STATE_Start~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010011110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U3|U1|CurrentState.STATE_Start~q\,
	datab => \U1|U2|U2|COUNTER_2|U2|F3|Q~q\,
	datac => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	datad => \U1|U2|U2|EQUAL_1|TC~0_combout\,
	combout => \U1|U2|U1|NextState~7_combout\);

-- Location: LCCOMB_X46_Y35_N10
\U1|U2|U1|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|Selector0~0_combout\ = (!\U1|U1|U1|CurrentState.STATE_WARNNING~q\ & \U1|U2|U1|CurrentState.STATE_Data_Accept~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Data_Accept~q\,
	combout => \U1|U2|U1|Selector0~0_combout\);

-- Location: LCCOMB_X46_Y35_N4
\U1|U2|U1|Selector0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|Selector0~1_combout\ = (!\U1|U2|U1|Selector0~0_combout\ & (!\U1|U2|U1|CurrentState.STATE_Read~q\ & ((\U1|U2|U1|NextState~7_combout\) # (\U1|U2|U1|CurrentState.STATE_Start~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|NextState~7_combout\,
	datab => \U1|U2|U1|Selector0~0_combout\,
	datac => \U1|U2|U1|CurrentState.STATE_Start~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Read~q\,
	combout => \U1|U2|U1|Selector0~1_combout\);

-- Location: FF_X46_Y35_N5
\U1|U2|U1|CurrentState.STATE_Start\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U1|Selector0~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Start~q\);

-- Location: LCCOMB_X45_Y35_N4
\U1|U2|U1|Selector4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|Selector4~0_combout\ = (\U1|U2|U2|EQUAL_1|TC~0_combout\ & (\U1|U2|U2|COUNTER_2|U2|F3|Q~q\)) # (!\U1|U2|U2|EQUAL_1|TC~0_combout\ & ((!\U1|U1|U1|CurrentState.STATE_WARNNING~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U2|U2|COUNTER_2|U2|F3|Q~q\,
	datac => \U1|U1|U1|CurrentState.STATE_WARNNING~q\,
	datad => \U1|U2|U2|EQUAL_1|TC~0_combout\,
	combout => \U1|U2|U1|Selector4~0_combout\);

-- Location: LCCOMB_X45_Y35_N22
\U1|U2|U1|Selector4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|Selector4~1_combout\ = (!\U1|U3|U1|CurrentState.STATE_Start~q\ & ((\U1|U2|U1|CurrentState.STATE_Enable_Read~q\) # ((!\U1|U2|U1|CurrentState.STATE_Start~q\ & \U1|U2|U1|Selector4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Start~q\,
	datab => \U1|U2|U1|Selector4~0_combout\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Read~q\,
	datad => \U1|U3|U1|CurrentState.STATE_Start~q\,
	combout => \U1|U2|U1|Selector4~1_combout\);

-- Location: FF_X45_Y35_N23
\U1|U2|U1|CurrentState.STATE_Enable_Read\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U1|Selector4~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U1|CurrentState.STATE_Enable_Read~q\);

-- Location: LCCOMB_X45_Y35_N24
\U1|U3|U1|Selector0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U3|U1|Selector0~1_combout\ = (\U1|U3|U1|CurrentState.STATE_Validation~q\ & (
-- \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\ & ((\U1|U3|U1|CurrentState.STATE_Start~q\) # 
-- (\U1|U2|U1|CurrentState.STATE_Enable_Read~q\)))) # (!\U1|U3|U1|CurrentState.STATE_Validation~q\ & (((\U1|U3|U1|CurrentState.STATE_Start~q\) # (\U1|U2|U1|CurrentState.STATE_Enable_Read~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U3|U1|CurrentState.STATE_Validation~q\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\,
	datac => \U1|U3|U1|CurrentState.STATE_Start~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Enable_Read~q\,
	combout => \U1|U3|U1|Selector0~1_combout\);

-- Location: FF_X45_Y35_N25
\U1|U3|U1|CurrentState.STATE_Start\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U3|U1|Selector0~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U1|CurrentState.STATE_Start~q\);

-- Location: LCCOMB_X45_Y35_N6
\U1|U3|U1|NextState.STATE_wreg~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U3|U1|NextState.STATE_wreg~0_combout\ = (!\U1|U3|U1|CurrentState.STATE_Start~q\ & \U1|U2|U1|CurrentState.STATE_Enable_Read~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U3|U1|CurrentState.STATE_Start~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Read~q\,
	combout => \U1|U3|U1|NextState.STATE_wreg~0_combout\);

-- Location: FF_X45_Y35_N7
\U1|U3|U1|CurrentState.STATE_wreg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U3|U1|NextState.STATE_wreg~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U1|CurrentState.STATE_wreg~q\);

-- Location: LCCOMB_X45_Y35_N28
\U1|U3|U1|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U3|U1|Selector1~0_combout\ = (\U1|U3|U1|CurrentState.STATE_wreg~q\) # ((!\au
-- to_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\ & \U1|U3|U1|CurrentState.STATE_Dval~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][7]~q\,
	datac => \U1|U3|U1|CurrentState.STATE_Dval~q\,
	datad => \U1|U3|U1|CurrentState.STATE_wreg~q\,
	combout => \U1|U3|U1|Selector1~0_combout\);

-- Location: FF_X45_Y35_N29
\U1|U3|U1|CurrentState.STATE_Dval\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U3|U1|Selector1~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U1|CurrentState.STATE_Dval~q\);

-- Location: IOIBUF_X51_Y54_N1
\coin~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_coin,
	o => \coin~input_o\);

-- Location: LCCOMB_X40_Y38_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~12\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(7),
	datac => \coin~input_o\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~12_combout\);

-- Location: FF_X40_Y38_N23
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~12_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(6));

-- Location: LCCOMB_X41_Y38_N8
\~GND\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

-- Location: LCCOMB_X40_Y38_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~11\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(6),
	datab => \~GND~combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~11_combout\);

-- Location: FF_X40_Y38_N29
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~11_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(5));

-- Location: LCCOMB_X40_Y38_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~10\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U3|U1|CurrentState.STATE_Dval~q\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(5),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~10_combout\);

-- Location: FF_X40_Y38_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~10_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(4));

-- Location: CLKCTRL_G10
\U1|U3|U1|CurrentState.STATE_wreg~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_outclk\);

-- Location: LCCOMB_X46_Y35_N2
\U1|U2|U2|COUNTER_1|U3|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_1|U3|F0|Q~0_combout\ = \U1|U2|U2|COUNTER_1|U3|F0|Q~q\ $ (\U1|U2|U1|CurrentState.STATE_Read~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|U2|U2|COUNTER_1|U3|F0|Q~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Read~q\,
	combout => \U1|U2|U2|COUNTER_1|U3|F0|Q~0_combout\);

-- Location: FF_X46_Y35_N3
\U1|U2|U2|COUNTER_1|U3|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_1|U3|F0|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_1|U3|F0|Q~q\);

-- Location: LCCOMB_X46_Y35_N20
\U1|U2|U2|COUNTER_1|U3|F1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_1|U3|F1|Q~0_combout\ = \U1|U2|U2|COUNTER_1|U3|F1|Q~q\ $ (((\U1|U2|U1|CurrentState.STATE_Read~q\ & \U1|U2|U2|COUNTER_1|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Read~q\,
	datac => \U1|U2|U2|COUNTER_1|U3|F1|Q~q\,
	datad => \U1|U2|U2|COUNTER_1|U3|F0|Q~q\,
	combout => \U1|U2|U2|COUNTER_1|U3|F1|Q~0_combout\);

-- Location: FF_X46_Y35_N21
\U1|U2|U2|COUNTER_1|U3|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_1|U3|F1|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_1|U3|F1|Q~q\);

-- Location: LCCOMB_X51_Y35_N6
\U1|U2|U1|selPG~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U1|selPG~0_combout\ = (\U1|U2|U1|CurrentState.STATE_Select_Write~q\) # ((\U1|U2|U1|CurrentState.STATE_Enable_Write~q\) # (\U1|U2|U1|CurrentState.STATE_Write~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U2|U1|CurrentState.STATE_Select_Write~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Write~q\,
	combout => \U1|U2|U1|selPG~0_combout\);

-- Location: LCCOMB_X51_Y35_N10
\U1|U2|U2|COUNTER_0|U3|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_0|U3|F0|Q~0_combout\ = \U1|U2|U2|COUNTER_0|U3|F0|Q~q\ $ (\U1|U2|U1|CurrentState.STATE_Write~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Write~q\,
	combout => \U1|U2|U2|COUNTER_0|U3|F0|Q~0_combout\);

-- Location: FF_X51_Y35_N11
\U1|U2|U2|COUNTER_0|U3|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_0|U3|F0|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\);

-- Location: LCCOMB_X51_Y35_N30
\U1|U2|U2|COUNTER_0|U3|F1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_0|U3|F1|Q~0_combout\ = \U1|U2|U2|COUNTER_0|U3|F1|Q~q\ $ (((\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & \U1|U2|U1|CurrentState.STATE_Write~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datac => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Write~q\,
	combout => \U1|U2|U2|COUNTER_0|U3|F1|Q~0_combout\);

-- Location: FF_X51_Y35_N31
\U1|U2|U2|COUNTER_0|U3|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_0|U3|F1|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\);

-- Location: LCCOMB_X46_Y35_N22
\U1|U2|U2|MUX_0|Y[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|MUX_0|Y[1]~2_combout\ = (\U1|U2|U1|selPG~0_combout\ & ((\U1|U2|U2|COUNTER_0|U3|F1|Q~q\))) # (!\U1|U2|U1|selPG~0_combout\ & (\U1|U2|U2|COUNTER_1|U3|F1|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U2|U2|COUNTER_1|U3|F1|Q~q\,
	datac => \U1|U2|U1|selPG~0_combout\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \U1|U2|U2|MUX_0|Y[1]~2_combout\);

-- Location: LCCOMB_X51_Y35_N0
\U1|U2|U2|COUNTER_0|U3|F2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_0|U3|F2|Q~0_combout\ = \U1|U2|U2|COUNTER_0|U3|F2|Q~q\ $ (((\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Write~q\ & \U1|U2|U2|COUNTER_0|U3|F1|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U1|CurrentState.STATE_Write~q\,
	datac => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \U1|U2|U2|COUNTER_0|U3|F2|Q~0_combout\);

-- Location: FF_X51_Y35_N1
\U1|U2|U2|COUNTER_0|U3|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_0|U3|F2|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\);

-- Location: LCCOMB_X51_Y35_N24
\rtl~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~13_combout\ = (\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (!\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & !\U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~13_combout\);

-- Location: CLKCTRL_G16
\rtl~13clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~13clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~13clkctrl_outclk\);

-- Location: LCCOMB_X46_Y34_N6
\U1|U1|U2|U1|U1|U2|U2|Co\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U1|U1|U2|U2|Co~combout\ = (\U1|U1|U2|U3|Y~1_combout\ & (\U1|U1|U2|U1|U3|F0|Q~q\ & (\U1|U1|U2|U1|U3|F1|Q~q\ & !\U1|U1|U1|CurrentState.STATE_SCAN~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U3|Y~1_combout\,
	datab => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \U1|U1|U2|U1|U3|F1|Q~q\,
	datad => \U1|U1|U1|CurrentState.STATE_SCAN~q\,
	combout => \U1|U1|U2|U1|U1|U2|U2|Co~combout\);

-- Location: LCCOMB_X46_Y34_N0
\U1|U1|U2|U1|U3|F2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U1|U3|F2|Q~0_combout\ = (\U1|U1|U1|CurrentState.STATE_SCAN~q\) # (!\U1|U1|U2|U1|U3|F0|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U1|CurrentState.STATE_SCAN~q\,
	datad => \U1|U1|U2|U1|U3|F0|Q~q\,
	combout => \U1|U1|U2|U1|U3|F2|Q~0_combout\);

-- Location: LCCOMB_X46_Y34_N10
\U1|U1|U2|U1|U3|F2|Q~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U1|U3|F2|Q~1_combout\ = \U1|U1|U2|U1|U3|F2|Q~q\ $ (((\U1|U1|U2|U3|Y~1_combout\ & (\U1|U1|U2|U1|U3|F1|Q~q\ & !\U1|U1|U2|U1|U3|F2|Q~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U3|Y~1_combout\,
	datab => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \U1|U1|U2|U1|U3|F2|Q~q\,
	datad => \U1|U1|U2|U1|U3|F2|Q~0_combout\,
	combout => \U1|U1|U2|U1|U3|F2|Q~1_combout\);

-- Location: FF_X46_Y34_N11
\U1|U1|U2|U1|U3|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U2|U1|U3|F2|Q~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U2|U1|U3|F2|Q~q\);

-- Location: LCCOMB_X46_Y34_N8
\U1|U1|U2|U1|U3|F3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U1|U3|F3|Q~0_combout\ = \U1|U1|U2|U1|U3|F3|Q~q\ $ (((\U1|U1|U2|U1|U1|U2|U2|Co~combout\ & \U1|U1|U2|U1|U3|F2|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U1|U2|U2|Co~combout\,
	datac => \U1|U1|U2|U1|U3|F3|Q~q\,
	datad => \U1|U1|U2|U1|U3|F2|Q~q\,
	combout => \U1|U1|U2|U1|U3|F3|Q~0_combout\);

-- Location: FF_X46_Y34_N9
\U1|U1|U2|U1|U3|F3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U1|U4|tmp~clkctrl_outclk\,
	d => \U1|U1|U2|U1|U3|F3|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U1|U2|U1|U3|F3|Q~q\);

-- Location: LCCOMB_X46_Y33_N24
\U1|U2|U3|ram~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~7_combout\ = (GLOBAL(\rtl~13clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~13clkctrl_outclk\) & ((\U1|U2|U3|ram~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rtl~13clkctrl_outclk\,
	datac => \U1|U1|U2|U1|U3|F3|Q~q\,
	datad => \U1|U2|U3|ram~7_combout\,
	combout => \U1|U2|U3|ram~7_combout\);

-- Location: LCCOMB_X51_Y35_N12
\U1|U2|U2|MUX_0|Y[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|MUX_0|Y[0]~0_combout\ = (\U1|U2|U1|CurrentState.STATE_Write~q\ & (\U1|U2|U2|COUNTER_0|U3|F0|Q~q\)) # (!\U1|U2|U1|CurrentState.STATE_Write~q\ & ((\U1|U2|U2|COUNTER_1|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datac => \U1|U2|U2|COUNTER_1|U3|F0|Q~q\,
	datad => \U1|U2|U1|CurrentState.STATE_Write~q\,
	combout => \U1|U2|U2|MUX_0|Y[0]~0_combout\);

-- Location: LCCOMB_X51_Y35_N14
\U1|U2|U2|MUX_0|Y[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|MUX_0|Y[0]~1_combout\ = (\U1|U2|U1|CurrentState.STATE_Select_Write~q\ & (((\U1|U2|U2|COUNTER_0|U3|F0|Q~q\)))) # (!\U1|U2|U1|CurrentState.STATE_Select_Write~q\ & ((\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & ((\U1|U2|U2|COUNTER_0|U3|F0|Q~q\))) 
-- # (!\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & (\U1|U2|U2|MUX_0|Y[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[0]~0_combout\,
	datab => \U1|U2|U1|CurrentState.STATE_Select_Write~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	combout => \U1|U2|U2|MUX_0|Y[0]~1_combout\);

-- Location: LCCOMB_X51_Y35_N18
\rtl~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~14_combout\ = (!\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (!\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & !\U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~14_combout\);

-- Location: CLKCTRL_G13
\rtl~14clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~14clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~14clkctrl_outclk\);

-- Location: LCCOMB_X46_Y33_N10
\U1|U2|U3|ram~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~3_combout\ = (GLOBAL(\rtl~14clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~14clkctrl_outclk\) & ((\U1|U2|U3|ram~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \rtl~14clkctrl_outclk\,
	datad => \U1|U2|U3|ram~3_combout\,
	combout => \U1|U2|U3|ram~3_combout\);

-- Location: LCCOMB_X46_Y33_N2
\U1|U2|U3|ram~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~49_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (((\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U2|MUX_0|Y[0]~1_combout\ & (\U1|U2|U3|ram~7_combout\)) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & 
-- ((\U1|U2|U3|ram~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datab => \U1|U2|U3|ram~7_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U3|ram~3_combout\,
	combout => \U1|U2|U3|ram~49_combout\);

-- Location: LCCOMB_X51_Y35_N28
\rtl~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~12_combout\ = (!\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (!\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & \U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~12_combout\);

-- Location: CLKCTRL_G9
\rtl~12clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~12clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~12clkctrl_outclk\);

-- Location: LCCOMB_X45_Y35_N20
\U1|U2|U3|ram~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~11_combout\ = (GLOBAL(\rtl~12clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~12clkctrl_outclk\) & ((\U1|U2|U3|ram~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \rtl~12clkctrl_outclk\,
	datad => \U1|U2|U3|ram~11_combout\,
	combout => \U1|U2|U3|ram~11_combout\);

-- Location: LCCOMB_X51_Y35_N20
\rtl~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~15_combout\ = (\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (!\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & \U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~15_combout\);

-- Location: CLKCTRL_G15
\rtl~15clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~15clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~15clkctrl_outclk\);

-- Location: LCCOMB_X45_Y35_N14
\U1|U2|U3|ram~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~15_combout\ = (GLOBAL(\rtl~15clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~15clkctrl_outclk\) & ((\U1|U2|U3|ram~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \U1|U2|U3|ram~15_combout\,
	datad => \rtl~15clkctrl_outclk\,
	combout => \U1|U2|U3|ram~15_combout\);

-- Location: LCCOMB_X45_Y35_N10
\U1|U2|U3|ram~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~50_combout\ = (\U1|U2|U3|ram~49_combout\ & (((\U1|U2|U3|ram~15_combout\) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\)))) # (!\U1|U2|U3|ram~49_combout\ & (\U1|U2|U3|ram~11_combout\ & ((\U1|U2|U2|MUX_0|Y[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~49_combout\,
	datab => \U1|U2|U3|ram~11_combout\,
	datac => \U1|U2|U3|ram~15_combout\,
	datad => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	combout => \U1|U2|U3|ram~50_combout\);

-- Location: LCCOMB_X46_Y35_N16
\U1|U2|U2|COUNTER_1|U3|F2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|COUNTER_1|U3|F2|Q~0_combout\ = \U1|U2|U2|COUNTER_1|U3|F2|Q~q\ $ (((\U1|U2|U1|CurrentState.STATE_Read~q\ & (\U1|U2|U2|COUNTER_1|U3|F1|Q~q\ & \U1|U2|U2|COUNTER_1|U3|F0|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U1|CurrentState.STATE_Read~q\,
	datab => \U1|U2|U2|COUNTER_1|U3|F1|Q~q\,
	datac => \U1|U2|U2|COUNTER_1|U3|F2|Q~q\,
	datad => \U1|U2|U2|COUNTER_1|U3|F0|Q~q\,
	combout => \U1|U2|U2|COUNTER_1|U3|F2|Q~0_combout\);

-- Location: FF_X46_Y35_N17
\U1|U2|U2|COUNTER_1|U3|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U1|U2|U2|COUNTER_1|U3|F2|Q~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U2|U2|COUNTER_1|U3|F2|Q~q\);

-- Location: LCCOMB_X51_Y35_N2
\U1|U2|U2|MUX_0|Y[2]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U2|MUX_0|Y[2]~3_combout\ = (\U1|U2|U1|selPG~0_combout\ & ((\U1|U2|U2|COUNTER_0|U3|F2|Q~q\))) # (!\U1|U2|U1|selPG~0_combout\ & (\U1|U2|U2|COUNTER_1|U3|F2|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_1|U3|F2|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datad => \U1|U2|U1|selPG~0_combout\,
	combout => \U1|U2|U2|MUX_0|Y[2]~3_combout\);

-- Location: LCCOMB_X51_Y35_N26
\rtl~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~9_combout\ = (!\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & \U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~9_combout\);

-- Location: CLKCTRL_G8
\rtl~9clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~9clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~9clkctrl_outclk\);

-- Location: LCCOMB_X45_Y33_N30
\U1|U2|U3|ram~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~27_combout\ = (GLOBAL(\rtl~9clkctrl_outclk\) & ((\U1|U1|U2|U1|U3|F3|Q~q\))) # (!GLOBAL(\rtl~9clkctrl_outclk\) & (\U1|U2|U3|ram~27_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rtl~9clkctrl_outclk\,
	datac => \U1|U2|U3|ram~27_combout\,
	datad => \U1|U1|U2|U1|U3|F3|Q~q\,
	combout => \U1|U2|U3|ram~27_combout\);

-- Location: LCCOMB_X51_Y35_N4
\rtl~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~10_combout\ = (!\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & !\U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~10_combout\);

-- Location: CLKCTRL_G7
\rtl~10clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~10clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~10clkctrl_outclk\);

-- Location: LCCOMB_X45_Y35_N2
\U1|U2|U3|ram~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~19_combout\ = (GLOBAL(\rtl~10clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~10clkctrl_outclk\) & ((\U1|U2|U3|ram~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \rtl~10clkctrl_outclk\,
	datad => \U1|U2|U3|ram~19_combout\,
	combout => \U1|U2|U3|ram~19_combout\);

-- Location: LCCOMB_X45_Y33_N26
\U1|U2|U3|ram~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~47_combout\ = (\U1|U2|U2|MUX_0|Y[0]~1_combout\ & (((\U1|U2|U2|MUX_0|Y[1]~2_combout\)))) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & ((\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (\U1|U2|U3|ram~27_combout\)) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & 
-- ((\U1|U2|U3|ram~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~27_combout\,
	datab => \U1|U2|U3|ram~19_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	combout => \U1|U2|U3|ram~47_combout\);

-- Location: LCCOMB_X51_Y35_N8
\rtl~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~11_combout\ = (\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & \U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~11_combout\);

-- Location: CLKCTRL_G6
\rtl~11clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~11clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~11clkctrl_outclk\);

-- Location: LCCOMB_X45_Y33_N0
\U1|U2|U3|ram~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~31_combout\ = (GLOBAL(\rtl~11clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~11clkctrl_outclk\) & ((\U1|U2|U3|ram~31_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rtl~11clkctrl_outclk\,
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datad => \U1|U2|U3|ram~31_combout\,
	combout => \U1|U2|U3|ram~31_combout\);

-- Location: LCCOMB_X51_Y35_N16
\rtl~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rtl~8_combout\ = (\U1|U2|U2|COUNTER_0|U3|F0|Q~q\ & (\U1|U2|U2|COUNTER_0|U3|F2|Q~q\ & (\U1|U2|U1|CurrentState.STATE_Enable_Write~q\ & !\U1|U2|U2|COUNTER_0|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|COUNTER_0|U3|F0|Q~q\,
	datab => \U1|U2|U2|COUNTER_0|U3|F2|Q~q\,
	datac => \U1|U2|U1|CurrentState.STATE_Enable_Write~q\,
	datad => \U1|U2|U2|COUNTER_0|U3|F1|Q~q\,
	combout => \rtl~8_combout\);

-- Location: CLKCTRL_G5
\rtl~8clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rtl~8clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rtl~8clkctrl_outclk\);

-- Location: LCCOMB_X45_Y33_N12
\U1|U2|U3|ram~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~23_combout\ = (GLOBAL(\rtl~8clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F3|Q~q\)) # (!GLOBAL(\rtl~8clkctrl_outclk\) & ((\U1|U2|U3|ram~23_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \rtl~8clkctrl_outclk\,
	datad => \U1|U2|U3|ram~23_combout\,
	combout => \U1|U2|U3|ram~23_combout\);

-- Location: LCCOMB_X45_Y33_N4
\U1|U2|U3|ram~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~48_combout\ = (\U1|U2|U3|ram~47_combout\ & ((\U1|U2|U3|ram~31_combout\) # ((!\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U3|ram~47_combout\ & (((\U1|U2|U2|MUX_0|Y[0]~1_combout\ & \U1|U2|U3|ram~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~47_combout\,
	datab => \U1|U2|U3|ram~31_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U3|ram~23_combout\,
	combout => \U1|U2|U3|ram~48_combout\);

-- Location: LCCOMB_X45_Y35_N18
\U1|U2|U3|ram~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~51_combout\ = (\U1|U2|U2|MUX_0|Y[2]~3_combout\ & ((\U1|U2|U3|ram~48_combout\))) # (!\U1|U2|U2|MUX_0|Y[2]~3_combout\ & (\U1|U2|U3|ram~50_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~50_combout\,
	datab => \U1|U2|U2|MUX_0|Y[2]~3_combout\,
	datac => \U1|U2|U3|ram~48_combout\,
	combout => \U1|U2|U3|ram~51_combout\);

-- Location: FF_X45_Y35_N19
\U1|U3|U2|F3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_outclk\,
	d => \U1|U2|U3|ram~51_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U2|F3|Q~q\);

-- Location: LCCOMB_X40_Y38_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~6\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~1_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(4),
	datad => \U1|U3|U2|F3|Q~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~6_combout\);

-- Location: LCCOMB_X39_Y38_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_mode_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~7_combout\);

-- Location: LCCOMB_X39_Y38_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~8\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~7_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~8_combout\);

-- Location: LCCOMB_X38_Y38_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~9\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~6_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~8_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~9_combout\);

-- Location: FF_X38_Y38_N9
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[3]~9_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(3));

-- Location: LCCOMB_X46_Y34_N2
\U1|U2|U3|ram~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~14_combout\ = (GLOBAL(\rtl~15clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~15clkctrl_outclk\) & ((\U1|U2|U3|ram~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F2|Q~q\,
	datac => \rtl~15clkctrl_outclk\,
	datad => \U1|U2|U3|ram~14_combout\,
	combout => \U1|U2|U3|ram~14_combout\);

-- Location: LCCOMB_X45_Y35_N16
\U1|U2|U3|ram~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~10_combout\ = (GLOBAL(\rtl~12clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~12clkctrl_outclk\) & ((\U1|U2|U3|ram~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F2|Q~q\,
	datac => \rtl~12clkctrl_outclk\,
	datad => \U1|U2|U3|ram~10_combout\,
	combout => \U1|U2|U3|ram~10_combout\);

-- Location: LCCOMB_X46_Y33_N12
\U1|U2|U3|ram~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~6_combout\ = (GLOBAL(\rtl~13clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~13clkctrl_outclk\) & ((\U1|U2|U3|ram~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rtl~13clkctrl_outclk\,
	datab => \U1|U1|U2|U1|U3|F2|Q~q\,
	datad => \U1|U2|U3|ram~6_combout\,
	combout => \U1|U2|U3|ram~6_combout\);

-- Location: LCCOMB_X46_Y33_N6
\U1|U2|U3|ram~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~2_combout\ = (GLOBAL(\rtl~14clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~14clkctrl_outclk\) & ((\U1|U2|U3|ram~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F2|Q~q\,
	datac => \rtl~14clkctrl_outclk\,
	datad => \U1|U2|U3|ram~2_combout\,
	combout => \U1|U2|U3|ram~2_combout\);

-- Location: LCCOMB_X46_Y33_N8
\U1|U2|U3|ram~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~44_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (((\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U2|MUX_0|Y[0]~1_combout\ & (\U1|U2|U3|ram~6_combout\)) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & 
-- ((\U1|U2|U3|ram~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datab => \U1|U2|U3|ram~6_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U3|ram~2_combout\,
	combout => \U1|U2|U3|ram~44_combout\);

-- Location: LCCOMB_X45_Y35_N8
\U1|U2|U3|ram~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~45_combout\ = (\U1|U2|U3|ram~44_combout\ & ((\U1|U2|U3|ram~14_combout\) # ((!\U1|U2|U2|MUX_0|Y[1]~2_combout\)))) # (!\U1|U2|U3|ram~44_combout\ & (((\U1|U2|U3|ram~10_combout\ & \U1|U2|U2|MUX_0|Y[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~14_combout\,
	datab => \U1|U2|U3|ram~10_combout\,
	datac => \U1|U2|U3|ram~44_combout\,
	datad => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	combout => \U1|U2|U3|ram~45_combout\);

-- Location: LCCOMB_X46_Y32_N0
\U1|U2|U3|ram~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~18_combout\ = (GLOBAL(\rtl~10clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~10clkctrl_outclk\) & ((\U1|U2|U3|ram~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F2|Q~q\,
	datac => \rtl~10clkctrl_outclk\,
	datad => \U1|U2|U3|ram~18_combout\,
	combout => \U1|U2|U3|ram~18_combout\);

-- Location: LCCOMB_X45_Y33_N24
\U1|U2|U3|ram~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~26_combout\ = (GLOBAL(\rtl~9clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~9clkctrl_outclk\) & ((\U1|U2|U3|ram~26_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F2|Q~q\,
	datac => \rtl~9clkctrl_outclk\,
	datad => \U1|U2|U3|ram~26_combout\,
	combout => \U1|U2|U3|ram~26_combout\);

-- Location: LCCOMB_X45_Y33_N22
\U1|U2|U3|ram~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~42_combout\ = (\U1|U2|U2|MUX_0|Y[0]~1_combout\ & (((\U1|U2|U2|MUX_0|Y[1]~2_combout\)))) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & ((\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U3|ram~26_combout\))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & 
-- (\U1|U2|U3|ram~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~18_combout\,
	datab => \U1|U2|U3|ram~26_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	combout => \U1|U2|U3|ram~42_combout\);

-- Location: LCCOMB_X45_Y33_N18
\U1|U2|U3|ram~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~30_combout\ = (GLOBAL(\rtl~11clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~11clkctrl_outclk\) & ((\U1|U2|U3|ram~30_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rtl~11clkctrl_outclk\,
	datac => \U1|U1|U2|U1|U3|F2|Q~q\,
	datad => \U1|U2|U3|ram~30_combout\,
	combout => \U1|U2|U3|ram~30_combout\);

-- Location: LCCOMB_X45_Y33_N6
\U1|U2|U3|ram~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~22_combout\ = (GLOBAL(\rtl~8clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F2|Q~q\)) # (!GLOBAL(\rtl~8clkctrl_outclk\) & ((\U1|U2|U3|ram~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F2|Q~q\,
	datac => \rtl~8clkctrl_outclk\,
	datad => \U1|U2|U3|ram~22_combout\,
	combout => \U1|U2|U3|ram~22_combout\);

-- Location: LCCOMB_X45_Y33_N16
\U1|U2|U3|ram~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~43_combout\ = (\U1|U2|U3|ram~42_combout\ & ((\U1|U2|U3|ram~30_combout\) # ((!\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U3|ram~42_combout\ & (((\U1|U2|U2|MUX_0|Y[0]~1_combout\ & \U1|U2|U3|ram~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~42_combout\,
	datab => \U1|U2|U3|ram~30_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U3|ram~22_combout\,
	combout => \U1|U2|U3|ram~43_combout\);

-- Location: LCCOMB_X45_Y35_N0
\U1|U2|U3|ram~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~46_combout\ = (\U1|U2|U2|MUX_0|Y[2]~3_combout\ & ((\U1|U2|U3|ram~43_combout\))) # (!\U1|U2|U2|MUX_0|Y[2]~3_combout\ & (\U1|U2|U3|ram~45_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U2|U3|ram~45_combout\,
	datac => \U1|U2|U2|MUX_0|Y[2]~3_combout\,
	datad => \U1|U2|U3|ram~43_combout\,
	combout => \U1|U2|U3|ram~46_combout\);

-- Location: FF_X45_Y35_N1
\U1|U3|U2|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_outclk\,
	d => \U1|U2|U3|ram~46_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U2|F2|Q~q\);

-- Location: LCCOMB_X40_Y38_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~4\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \U1|U3|U2|F2|Q~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~4_combout\);

-- Location: FF_X40_Y38_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~4_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2));

-- Location: LCCOMB_X47_Y35_N12
\U1|U2|U3|ram~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~9_combout\ = (GLOBAL(\rtl~12clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~12clkctrl_outclk\) & ((\U1|U2|U3|ram~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rtl~12clkctrl_outclk\,
	datac => \U1|U1|U2|U1|U3|F1|Q~q\,
	datad => \U1|U2|U3|ram~9_combout\,
	combout => \U1|U2|U3|ram~9_combout\);

-- Location: LCCOMB_X47_Y35_N0
\U1|U2|U3|ram~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~13_combout\ = (GLOBAL(\rtl~15clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~15clkctrl_outclk\) & ((\U1|U2|U3|ram~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \rtl~15clkctrl_outclk\,
	datad => \U1|U2|U3|ram~13_combout\,
	combout => \U1|U2|U3|ram~13_combout\);

-- Location: LCCOMB_X47_Y33_N0
\U1|U2|U3|ram~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~1_combout\ = (GLOBAL(\rtl~14clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~14clkctrl_outclk\) & ((\U1|U2|U3|ram~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \rtl~14clkctrl_outclk\,
	datad => \U1|U2|U3|ram~1_combout\,
	combout => \U1|U2|U3|ram~1_combout\);

-- Location: LCCOMB_X47_Y35_N6
\U1|U2|U3|ram~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~5_combout\ = (GLOBAL(\rtl~13clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~13clkctrl_outclk\) & ((\U1|U2|U3|ram~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \rtl~13clkctrl_outclk\,
	datad => \U1|U2|U3|ram~5_combout\,
	combout => \U1|U2|U3|ram~5_combout\);

-- Location: LCCOMB_X47_Y35_N24
\U1|U2|U3|ram~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~39_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (((\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U2|MUX_0|Y[0]~1_combout\ & ((\U1|U2|U3|ram~5_combout\))) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & 
-- (\U1|U2|U3|ram~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datab => \U1|U2|U3|ram~1_combout\,
	datac => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datad => \U1|U2|U3|ram~5_combout\,
	combout => \U1|U2|U3|ram~39_combout\);

-- Location: LCCOMB_X47_Y35_N26
\U1|U2|U3|ram~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~40_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U3|ram~39_combout\ & ((\U1|U2|U3|ram~13_combout\))) # (!\U1|U2|U3|ram~39_combout\ & (\U1|U2|U3|ram~9_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & 
-- (((\U1|U2|U3|ram~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~9_combout\,
	datab => \U1|U2|U3|ram~13_combout\,
	datac => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datad => \U1|U2|U3|ram~39_combout\,
	combout => \U1|U2|U3|ram~40_combout\);

-- Location: LCCOMB_X45_Y34_N16
\U1|U2|U3|ram~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~25_combout\ = (GLOBAL(\rtl~9clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~9clkctrl_outclk\) & ((\U1|U2|U3|ram~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \rtl~9clkctrl_outclk\,
	datad => \U1|U2|U3|ram~25_combout\,
	combout => \U1|U2|U3|ram~25_combout\);

-- Location: LCCOMB_X45_Y31_N16
\U1|U2|U3|ram~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~17_combout\ = (GLOBAL(\rtl~10clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~10clkctrl_outclk\) & ((\U1|U2|U3|ram~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \rtl~10clkctrl_outclk\,
	datad => \U1|U2|U3|ram~17_combout\,
	combout => \U1|U2|U3|ram~17_combout\);

-- Location: LCCOMB_X45_Y31_N12
\U1|U2|U3|ram~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~37_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U3|ram~25_combout\) # ((\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (((\U1|U2|U3|ram~17_combout\ & !\U1|U2|U2|MUX_0|Y[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~25_combout\,
	datab => \U1|U2|U3|ram~17_combout\,
	datac => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datad => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	combout => \U1|U2|U3|ram~37_combout\);

-- Location: LCCOMB_X45_Y31_N18
\U1|U2|U3|ram~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~29_combout\ = (GLOBAL(\rtl~11clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~11clkctrl_outclk\) & ((\U1|U2|U3|ram~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \rtl~11clkctrl_outclk\,
	datad => \U1|U2|U3|ram~29_combout\,
	combout => \U1|U2|U3|ram~29_combout\);

-- Location: LCCOMB_X45_Y31_N30
\U1|U2|U3|ram~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~21_combout\ = (GLOBAL(\rtl~8clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F1|Q~q\)) # (!GLOBAL(\rtl~8clkctrl_outclk\) & ((\U1|U2|U3|ram~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F1|Q~q\,
	datac => \U1|U2|U3|ram~21_combout\,
	datad => \rtl~8clkctrl_outclk\,
	combout => \U1|U2|U3|ram~21_combout\);

-- Location: LCCOMB_X45_Y31_N22
\U1|U2|U3|ram~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~38_combout\ = (\U1|U2|U3|ram~37_combout\ & ((\U1|U2|U3|ram~29_combout\) # ((!\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U3|ram~37_combout\ & (((\U1|U2|U3|ram~21_combout\ & \U1|U2|U2|MUX_0|Y[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~37_combout\,
	datab => \U1|U2|U3|ram~29_combout\,
	datac => \U1|U2|U3|ram~21_combout\,
	datad => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	combout => \U1|U2|U3|ram~38_combout\);

-- Location: LCCOMB_X45_Y31_N26
\U1|U2|U3|ram~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~41_combout\ = (\U1|U2|U2|MUX_0|Y[2]~3_combout\ & ((\U1|U2|U3|ram~38_combout\))) # (!\U1|U2|U2|MUX_0|Y[2]~3_combout\ & (\U1|U2|U3|ram~40_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~40_combout\,
	datac => \U1|U2|U3|ram~38_combout\,
	datad => \U1|U2|U2|MUX_0|Y[2]~3_combout\,
	combout => \U1|U2|U3|ram~41_combout\);

-- Location: FF_X45_Y31_N27
\U1|U3|U2|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_outclk\,
	d => \U1|U2|U3|ram~41_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U2|F1|Q~q\);

-- Location: LCCOMB_X40_Y38_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \U1|U3|U2|F1|Q~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~3_combout\);

-- Location: FF_X40_Y38_N15
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~3_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1));

-- Location: LCCOMB_X46_Y31_N24
\U1|U2|U3|ram~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~12_combout\ = (GLOBAL(\rtl~15clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~15clkctrl_outclk\) & ((\U1|U2|U3|ram~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \rtl~15clkctrl_outclk\,
	datad => \U1|U2|U3|ram~12_combout\,
	combout => \U1|U2|U3|ram~12_combout\);

-- Location: LCCOMB_X45_Y32_N10
\U1|U2|U3|ram~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~8_combout\ = (GLOBAL(\rtl~12clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~12clkctrl_outclk\) & ((\U1|U2|U3|ram~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \rtl~12clkctrl_outclk\,
	datad => \U1|U2|U3|ram~8_combout\,
	combout => \U1|U2|U3|ram~8_combout\);

-- Location: LCCOMB_X45_Y32_N12
\U1|U2|U3|ram~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~0_combout\ = (GLOBAL(\rtl~14clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~14clkctrl_outclk\) & ((\U1|U2|U3|ram~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F0|Q~q\,
	datab => \rtl~14clkctrl_outclk\,
	datad => \U1|U2|U3|ram~0_combout\,
	combout => \U1|U2|U3|ram~0_combout\);

-- Location: LCCOMB_X46_Y34_N16
\U1|U2|U3|ram~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~4_combout\ = (GLOBAL(\rtl~13clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~13clkctrl_outclk\) & ((\U1|U2|U3|ram~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \rtl~13clkctrl_outclk\,
	datad => \U1|U2|U3|ram~4_combout\,
	combout => \U1|U2|U3|ram~4_combout\);

-- Location: LCCOMB_X45_Y31_N8
\U1|U2|U3|ram~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~34_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (((\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U2|MUX_0|Y[0]~1_combout\ & ((\U1|U2|U3|ram~4_combout\))) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & 
-- (\U1|U2|U3|ram~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datab => \U1|U2|U3|ram~0_combout\,
	datac => \U1|U2|U3|ram~4_combout\,
	datad => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	combout => \U1|U2|U3|ram~34_combout\);

-- Location: LCCOMB_X45_Y31_N10
\U1|U2|U3|ram~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~35_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & ((\U1|U2|U3|ram~34_combout\ & (\U1|U2|U3|ram~12_combout\)) # (!\U1|U2|U3|ram~34_combout\ & ((\U1|U2|U3|ram~8_combout\))))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & 
-- (((\U1|U2|U3|ram~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datab => \U1|U2|U3|ram~12_combout\,
	datac => \U1|U2|U3|ram~8_combout\,
	datad => \U1|U2|U3|ram~34_combout\,
	combout => \U1|U2|U3|ram~35_combout\);

-- Location: LCCOMB_X45_Y31_N0
\U1|U2|U3|ram~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~20_combout\ = (GLOBAL(\rtl~8clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~8clkctrl_outclk\) & ((\U1|U2|U3|ram~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rtl~8clkctrl_outclk\,
	datab => \U1|U1|U2|U1|U3|F0|Q~q\,
	datad => \U1|U2|U3|ram~20_combout\,
	combout => \U1|U2|U3|ram~20_combout\);

-- Location: LCCOMB_X45_Y31_N2
\U1|U2|U3|ram~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~16_combout\ = (GLOBAL(\rtl~10clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~10clkctrl_outclk\) & ((\U1|U2|U3|ram~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \rtl~10clkctrl_outclk\,
	datad => \U1|U2|U3|ram~16_combout\,
	combout => \U1|U2|U3|ram~16_combout\);

-- Location: LCCOMB_X45_Y32_N0
\U1|U2|U3|ram~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~24_combout\ = (GLOBAL(\rtl~9clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~9clkctrl_outclk\) & ((\U1|U2|U3|ram~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \rtl~9clkctrl_outclk\,
	datad => \U1|U2|U3|ram~24_combout\,
	combout => \U1|U2|U3|ram~24_combout\);

-- Location: LCCOMB_X45_Y31_N4
\U1|U2|U3|ram~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~32_combout\ = (\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (((\U1|U2|U3|ram~24_combout\) # (\U1|U2|U2|MUX_0|Y[0]~1_combout\)))) # (!\U1|U2|U2|MUX_0|Y[1]~2_combout\ & (\U1|U2|U3|ram~16_combout\ & ((!\U1|U2|U2|MUX_0|Y[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[1]~2_combout\,
	datab => \U1|U2|U3|ram~16_combout\,
	datac => \U1|U2|U3|ram~24_combout\,
	datad => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	combout => \U1|U2|U3|ram~32_combout\);

-- Location: LCCOMB_X45_Y31_N28
\U1|U2|U3|ram~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~28_combout\ = (GLOBAL(\rtl~11clkctrl_outclk\) & (\U1|U1|U2|U1|U3|F0|Q~q\)) # (!GLOBAL(\rtl~11clkctrl_outclk\) & ((\U1|U2|U3|ram~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F0|Q~q\,
	datac => \rtl~11clkctrl_outclk\,
	datad => \U1|U2|U3|ram~28_combout\,
	combout => \U1|U2|U3|ram~28_combout\);

-- Location: LCCOMB_X45_Y31_N14
\U1|U2|U3|ram~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~33_combout\ = (\U1|U2|U2|MUX_0|Y[0]~1_combout\ & ((\U1|U2|U3|ram~32_combout\ & ((\U1|U2|U3|ram~28_combout\))) # (!\U1|U2|U3|ram~32_combout\ & (\U1|U2|U3|ram~20_combout\)))) # (!\U1|U2|U2|MUX_0|Y[0]~1_combout\ & 
-- (((\U1|U2|U3|ram~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U2|MUX_0|Y[0]~1_combout\,
	datab => \U1|U2|U3|ram~20_combout\,
	datac => \U1|U2|U3|ram~32_combout\,
	datad => \U1|U2|U3|ram~28_combout\,
	combout => \U1|U2|U3|ram~33_combout\);

-- Location: LCCOMB_X45_Y31_N24
\U1|U2|U3|ram~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U2|U3|ram~36_combout\ = (\U1|U2|U2|MUX_0|Y[2]~3_combout\ & ((\U1|U2|U3|ram~33_combout\))) # (!\U1|U2|U2|MUX_0|Y[2]~3_combout\ & (\U1|U2|U3|ram~35_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|U2|U3|ram~35_combout\,
	datac => \U1|U2|U3|ram~33_combout\,
	datad => \U1|U2|U2|MUX_0|Y[2]~3_combout\,
	combout => \U1|U2|U3|ram~36_combout\);

-- Location: FF_X45_Y31_N25
\U1|U3|U2|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U1|U3|U1|CurrentState.STATE_wreg~clkctrl_outclk\,
	d => \U1|U2|U3|ram~36_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|U3|U2|F0|Q~q\);

-- Location: LCCOMB_X40_Y38_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \U1|U3|U2|F0|Q~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~0_combout\);

-- Location: FF_X40_Y38_N21
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg~0_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0));

-- Location: LCCOMB_X42_Y38_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~0_combout\);

-- Location: LCCOMB_X42_Y38_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\);

-- Location: LCCOMB_X42_Y38_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~q\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~0_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~1_combout\);

-- Location: LCCOMB_X42_Y38_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~2_combout\);

-- Location: LCCOMB_X42_Y38_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~1_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~2_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_bypass_reg~q\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~3_combout\);

-- Location: LCCOMB_X42_Y37_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datac => \altera_internal_jtag~TDIUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~3_combout\);

-- Location: FF_X42_Y37_N29
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~3_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(3));

-- Location: LCCOMB_X42_Y37_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~2_combout\);

-- Location: FF_X42_Y37_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~2_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(2));

-- Location: LCCOMB_X42_Y37_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(2),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~1_combout\);

-- Location: FF_X42_Y37_N7
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~1_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(1));

-- Location: LCCOMB_X42_Y37_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~0_combout\);

-- Location: FF_X42_Y37_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg~0_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(0));

-- Location: LCCOMB_X39_Y37_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	datad => VCC,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~5_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~6\);

-- Location: LCCOMB_X39_Y37_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~9\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~9_combout\);

-- Location: LCCOMB_X39_Y37_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~13\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datad => VCC,
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~12\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~13_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~14\);

-- Location: LCCOMB_X39_Y37_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~15\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~14\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~15_combout\);

-- Location: LCCOMB_X43_Y37_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(0),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|jtag_ir_reg\(1),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~1_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~2_combout\);

-- Location: FF_X43_Y37_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|Equal0~2_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_dr_scan_proc~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\);

-- Location: LCCOMB_X42_Y37_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\);

-- Location: FF_X39_Y37_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~15_combout\,
	asdata => VCC,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4));

-- Location: LCCOMB_X39_Y37_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~10\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~10_combout\);

-- Location: LCCOMB_X42_Y37_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\);

-- Location: LCCOMB_X39_Y37_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~9_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~10_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\);

-- Location: FF_X39_Y37_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~5_combout\,
	asdata => VCC,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0));

-- Location: LCCOMB_X39_Y37_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	datad => VCC,
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[0]~6\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~7_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~8\);

-- Location: FF_X39_Y37_N21
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~7_combout\,
	asdata => VCC,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1));

-- Location: LCCOMB_X39_Y37_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~11\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datad => VCC,
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[1]~8\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~11_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~12\);

-- Location: FF_X39_Y37_N23
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[2]~11_combout\,
	asdata => VCC,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2));

-- Location: FF_X39_Y37_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[3]~13_combout\,
	asdata => VCC,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~9_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal[4]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3));

-- Location: LCCOMB_X39_Y37_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~7_combout\);

-- Location: LCCOMB_X40_Y37_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~8\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~7_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~8_combout\);

-- Location: LCCOMB_X39_Y37_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~4\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~4_combout\);

-- Location: LCCOMB_X39_Y37_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~5_combout\);

-- Location: LCCOMB_X40_Y37_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~6\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~4_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~5_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~6_combout\);

-- Location: LCCOMB_X41_Y37_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[3]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \altera_internal_jtag~TDIUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[3]~feeder_combout\);

-- Location: LCCOMB_X42_Y38_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~0_combout\);

-- Location: LCCOMB_X42_Y38_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~0_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1_combout\);

-- Location: FF_X41_Y37_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[3]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(3));

-- Location: LCCOMB_X41_Y37_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[2]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[2]~feeder_combout\);

-- Location: FF_X41_Y37_N31
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[2]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(2));

-- Location: LCCOMB_X41_Y37_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[1]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(2),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[1]~feeder_combout\);

-- Location: FF_X41_Y37_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[1]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(1));

-- Location: LCCOMB_X41_Y37_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~feeder_combout\);

-- Location: FF_X41_Y37_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(0));

-- Location: LCCOMB_X40_Y37_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~feeder_combout\);

-- Location: LCCOMB_X42_Y38_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg[0]~0_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0_combout\);

-- Location: FF_X40_Y37_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(0));

-- Location: LCCOMB_X40_Y37_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~8_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~6_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~0_combout\);

-- Location: LCCOMB_X39_Y37_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~11\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~11_combout\);

-- Location: LCCOMB_X39_Y37_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~12\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~9_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~11_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~12_combout\);

-- Location: LCCOMB_X40_Y37_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[1]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[1]~feeder_combout\);

-- Location: FF_X40_Y37_N7
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[1]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(1));

-- Location: LCCOMB_X40_Y37_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[1]~1\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~8_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~12_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[1]~1_combout\);

-- Location: LCCOMB_X39_Y37_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~13\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~13_combout\);

-- Location: FF_X41_Y37_N5
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(2),
	sload => VCC,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(2));

-- Location: LCCOMB_X39_Y37_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~14\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~14_combout\);

-- Location: LCCOMB_X41_Y37_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~15\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~7_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~14_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~15_combout\);

-- Location: LCCOMB_X40_Y37_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[2]~2\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~13_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~15_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[2]~2_combout\);

-- Location: LCCOMB_X40_Y37_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[3]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|identity_contrib_shift_reg\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[3]~feeder_combout\);

-- Location: FF_X40_Y37_N3
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[3]~feeder_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(3));

-- Location: LCCOMB_X39_Y37_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~16\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(0),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~16_combout\);

-- Location: LCCOMB_X40_Y37_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~17\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~16_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~10_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|mixer_addr_reg_internal\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~17_combout\);

-- Location: LCCOMB_X40_Y37_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[3]~3\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~8_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric_ident_writedata\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg~17_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[3]~3_combout\);

-- Location: LCCOMB_X42_Y37_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0_combout\);

-- Location: LCCOMB_X42_Y37_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~combout\);

-- Location: FF_X40_Y37_N31
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[3]~3_combout\,
	asdata => \altera_internal_jtag~TDIUTAP\,
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(3));

-- Location: FF_X40_Y37_N5
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[2]~2_combout\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(3),
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(2));

-- Location: FF_X40_Y37_N27
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[1]~1_combout\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(2),
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(1));

-- Location: FF_X40_Y37_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg[0]~0_combout\,
	asdata => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(1),
	sload => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_proc~0_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(0));

-- Location: LCCOMB_X42_Y37_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~4\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_minor_ver_reg\(0),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|design_hash_reg\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~4_combout\);

-- Location: LCCOMB_X38_Y37_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~9\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(0),
	datad => VCC,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~9_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~10\);

-- Location: LCCOMB_X38_Y37_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~16\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(3),
	datad => VCC,
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~15\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~16_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~17\);

-- Location: LCCOMB_X38_Y37_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[4]~18\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(4),
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~17\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[4]~18_combout\);

-- Location: LCCOMB_X42_Y37_N8
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\);

-- Location: FF_X38_Y37_N9
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[4]~18_combout\,
	sclr => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(4));

-- Location: LCCOMB_X38_Y37_N20
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(0),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~5_combout\);

-- Location: LCCOMB_X38_Y37_N26
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~5_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(1),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\);

-- Location: FF_X38_Y37_N1
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~9_combout\,
	sclr => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(0));

-- Location: LCCOMB_X38_Y37_N2
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~11\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(1),
	datad => VCC,
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[0]~10\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~11_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~12\);

-- Location: FF_X38_Y37_N3
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~11_combout\,
	sclr => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(1));

-- Location: LCCOMB_X38_Y37_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~14\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(2),
	datad => VCC,
	cin => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~12\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~14_combout\,
	cout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~15\);

-- Location: FF_X38_Y37_N5
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[2]~14_combout\,
	sclr => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(2));

-- Location: FF_X38_Y37_N7
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[3]~16_combout\,
	sclr => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~13_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter[1]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(3));

-- Location: LCCOMB_X38_Y37_N12
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~8\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(0),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~8_combout\);

-- Location: LCCOMB_X38_Y37_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~9\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~8_combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~9_combout\);

-- Location: LCCOMB_X38_Y37_N28
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~12\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(4),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~12_combout\);

-- Location: LCCOMB_X38_Y37_N22
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~13\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~12_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(0),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~13_combout\);

-- Location: LCCOMB_X38_Y37_N24
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~14\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~13_combout\,
	datad => \altera_internal_jtag~TDIUTAP\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~14_combout\);

-- Location: LCCOMB_X42_Y37_N14
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(3),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_dr_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15_combout\);

-- Location: FF_X38_Y37_N25
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~14_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(3));

-- Location: LCCOMB_X38_Y37_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~10\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(3),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~10_combout\);

-- Location: LCCOMB_X38_Y37_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~6\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~5_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|word_counter\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~6_combout\);

-- Location: LCCOMB_X38_Y37_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~11\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~9_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~10_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~6_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~11_combout\);

-- Location: FF_X38_Y37_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~11_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(2));

-- Location: LCCOMB_X38_Y37_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(2),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~6_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|clear_signal~combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~7_combout\);

-- Location: FF_X38_Y37_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~7_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(1));

-- Location: LCCOMB_X42_Y37_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~4\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(4),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(8),
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(1),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~4_combout\);

-- Location: FF_X42_Y37_N1
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR~4_combout\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR[0]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(0));

-- Location: LCCOMB_X42_Y37_N30
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~5\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~4_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(2),
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg|WORD_SR\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~5_combout\);

-- Location: LCCOMB_X42_Y38_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~6\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~5_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(8),
	datad => \~GND~combout\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~6_combout\);

-- Location: LCCOMB_X42_Y38_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~7\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~3_combout\,
	datab => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|hub_info_reg_ena~0_combout\,
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~6_combout\,
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|virtual_ir_scan_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~7_combout\);

-- Location: FF_X42_Y38_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo_mux_out~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|tdo~q\);

-- Location: CLKCTRL_G14
\altera_internal_jtag~TCKUTAPclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \altera_internal_jtag~TCKUTAPclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\);

-- Location: LCCOMB_X39_Y38_N4
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(6),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~feeder_combout\);

-- Location: FF_X39_Y38_N5
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][6]~q\);

-- Location: LCCOMB_X45_Y33_N8
\U1|U1|U2|U2|out0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U2|out0~0_combout\ = (\U1|U1|U2|U1|U3|F3|Q~q\) # (\U1|U1|U2|U1|U3|F2|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \U1|U1|U2|U1|U3|F2|Q~q\,
	combout => \U1|U1|U2|U2|out0~0_combout\);

-- Location: LCCOMB_X45_Y33_N10
\U1|U1|U2|U2|out1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U2|out1~0_combout\ = (!\U1|U1|U2|U1|U3|F3|Q~q\ & \U1|U1|U2|U1|U3|F2|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \U1|U1|U2|U1|U3|F2|Q~q\,
	combout => \U1|U1|U2|U2|out1~0_combout\);

-- Location: LCCOMB_X45_Y33_N20
\U1|U1|U2|U2|out2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U1|U1|U2|U2|out2~0_combout\ = (\U1|U1|U2|U1|U3|F3|Q~q\ & !\U1|U1|U2|U1|U3|F2|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|U1|U2|U1|U3|F3|Q~q\,
	datac => \U1|U1|U2|U1|U3|F2|Q~q\,
	combout => \U1|U1|U2|U2|out2~0_combout\);

-- Location: LCCOMB_X42_Y20_N2
\U3|U2|U1|Add0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~0_combout\ = (\U3|U2|U1|count\(1) & (\U1|U1|U4|count\(0) $ (GND))) # (!\U3|U2|U1|count\(1) & (!\U1|U1|U4|count\(0) & VCC))
-- \U3|U2|U1|Add0~1\ = CARRY((\U3|U2|U1|count\(1) & !\U1|U1|U4|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(1),
	datab => \U1|U1|U4|count\(0),
	datad => VCC,
	combout => \U3|U2|U1|Add0~0_combout\,
	cout => \U3|U2|U1|Add0~1\);

-- Location: LCCOMB_X41_Y20_N2
\U3|U2|U1|count~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|count~0_combout\ = (\U3|U2|U1|Add0~0_combout\ & ((!\U3|U2|U1|Equal0~4_combout\) # (!\U3|U2|U1|Equal0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|Equal0~9_combout\,
	datab => \U3|U2|U1|Equal0~4_combout\,
	datad => \U3|U2|U1|Add0~0_combout\,
	combout => \U3|U2|U1|count~0_combout\);

-- Location: FF_X41_Y20_N3
\U3|U2|U1|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|count~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(1));

-- Location: LCCOMB_X41_Y20_N6
\U3|U2|U1|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~0_combout\ = (\U3|U2|U1|count\(2) & (\U3|U2|U1|count\(1) & (\U1|U1|U4|count\(0) & !\U3|U2|U1|count\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(2),
	datab => \U3|U2|U1|count\(1),
	datac => \U1|U1|U4|count\(0),
	datad => \U3|U2|U1|count\(3),
	combout => \U3|U2|U1|Equal0~0_combout\);

-- Location: LCCOMB_X41_Y20_N24
\U3|U2|U1|Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~1_combout\ = (!\U3|U2|U1|count\(4) & (!\U3|U2|U1|count\(6) & (!\U3|U2|U1|count\(7) & !\U3|U2|U1|count\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(4),
	datab => \U3|U2|U1|count\(6),
	datac => \U3|U2|U1|count\(7),
	datad => \U3|U2|U1|count\(5),
	combout => \U3|U2|U1|Equal0~1_combout\);

-- Location: LCCOMB_X42_Y20_N0
\U3|U2|U1|Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~3_combout\ = (!\U3|U2|U1|count\(13) & (!\U3|U2|U1|count\(14) & (!\U3|U2|U1|count\(15) & !\U3|U2|U1|count\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(13),
	datab => \U3|U2|U1|count\(14),
	datac => \U3|U2|U1|count\(15),
	datad => \U3|U2|U1|count\(12),
	combout => \U3|U2|U1|Equal0~3_combout\);

-- Location: LCCOMB_X41_Y20_N26
\U3|U2|U1|Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~2_combout\ = (!\U3|U2|U1|count\(9) & (!\U3|U2|U1|count\(11) & (!\U3|U2|U1|count\(10) & !\U3|U2|U1|count\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(9),
	datab => \U3|U2|U1|count\(11),
	datac => \U3|U2|U1|count\(10),
	datad => \U3|U2|U1|count\(8),
	combout => \U3|U2|U1|Equal0~2_combout\);

-- Location: LCCOMB_X41_Y20_N20
\U3|U2|U1|Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~4_combout\ = (\U3|U2|U1|Equal0~0_combout\ & (\U3|U2|U1|Equal0~1_combout\ & (\U3|U2|U1|Equal0~3_combout\ & \U3|U2|U1|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|Equal0~0_combout\,
	datab => \U3|U2|U1|Equal0~1_combout\,
	datac => \U3|U2|U1|Equal0~3_combout\,
	datad => \U3|U2|U1|Equal0~2_combout\,
	combout => \U3|U2|U1|Equal0~4_combout\);

-- Location: LCCOMB_X42_Y20_N4
\U3|U2|U1|Add0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~2_combout\ = (\U3|U2|U1|count\(2) & (!\U3|U2|U1|Add0~1\)) # (!\U3|U2|U1|count\(2) & ((\U3|U2|U1|Add0~1\) # (GND)))
-- \U3|U2|U1|Add0~3\ = CARRY((!\U3|U2|U1|Add0~1\) # (!\U3|U2|U1|count\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(2),
	datad => VCC,
	cin => \U3|U2|U1|Add0~1\,
	combout => \U3|U2|U1|Add0~2_combout\,
	cout => \U3|U2|U1|Add0~3\);

-- Location: LCCOMB_X41_Y20_N12
\U3|U2|U1|count~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|count~1_combout\ = (\U3|U2|U1|Add0~2_combout\ & ((!\U3|U2|U1|Equal0~4_combout\) # (!\U3|U2|U1|Equal0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|Equal0~9_combout\,
	datab => \U3|U2|U1|Equal0~4_combout\,
	datad => \U3|U2|U1|Add0~2_combout\,
	combout => \U3|U2|U1|count~1_combout\);

-- Location: FF_X41_Y20_N13
\U3|U2|U1|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|count~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(2));

-- Location: LCCOMB_X42_Y20_N6
\U3|U2|U1|Add0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~4_combout\ = (\U3|U2|U1|count\(3) & (\U3|U2|U1|Add0~3\ $ (GND))) # (!\U3|U2|U1|count\(3) & (!\U3|U2|U1|Add0~3\ & VCC))
-- \U3|U2|U1|Add0~5\ = CARRY((\U3|U2|U1|count\(3) & !\U3|U2|U1|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(3),
	datad => VCC,
	cin => \U3|U2|U1|Add0~3\,
	combout => \U3|U2|U1|Add0~4_combout\,
	cout => \U3|U2|U1|Add0~5\);

-- Location: FF_X42_Y20_N7
\U3|U2|U1|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(3));

-- Location: LCCOMB_X42_Y20_N8
\U3|U2|U1|Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~6_combout\ = (\U3|U2|U1|count\(4) & (!\U3|U2|U1|Add0~5\)) # (!\U3|U2|U1|count\(4) & ((\U3|U2|U1|Add0~5\) # (GND)))
-- \U3|U2|U1|Add0~7\ = CARRY((!\U3|U2|U1|Add0~5\) # (!\U3|U2|U1|count\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(4),
	datad => VCC,
	cin => \U3|U2|U1|Add0~5\,
	combout => \U3|U2|U1|Add0~6_combout\,
	cout => \U3|U2|U1|Add0~7\);

-- Location: FF_X42_Y20_N9
\U3|U2|U1|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(4));

-- Location: LCCOMB_X42_Y20_N10
\U3|U2|U1|Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~8_combout\ = (\U3|U2|U1|count\(5) & (\U3|U2|U1|Add0~7\ $ (GND))) # (!\U3|U2|U1|count\(5) & (!\U3|U2|U1|Add0~7\ & VCC))
-- \U3|U2|U1|Add0~9\ = CARRY((\U3|U2|U1|count\(5) & !\U3|U2|U1|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(5),
	datad => VCC,
	cin => \U3|U2|U1|Add0~7\,
	combout => \U3|U2|U1|Add0~8_combout\,
	cout => \U3|U2|U1|Add0~9\);

-- Location: FF_X42_Y20_N11
\U3|U2|U1|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(5));

-- Location: LCCOMB_X42_Y20_N12
\U3|U2|U1|Add0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~10_combout\ = (\U3|U2|U1|count\(6) & (!\U3|U2|U1|Add0~9\)) # (!\U3|U2|U1|count\(6) & ((\U3|U2|U1|Add0~9\) # (GND)))
-- \U3|U2|U1|Add0~11\ = CARRY((!\U3|U2|U1|Add0~9\) # (!\U3|U2|U1|count\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(6),
	datad => VCC,
	cin => \U3|U2|U1|Add0~9\,
	combout => \U3|U2|U1|Add0~10_combout\,
	cout => \U3|U2|U1|Add0~11\);

-- Location: FF_X42_Y20_N13
\U3|U2|U1|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(6));

-- Location: LCCOMB_X42_Y20_N14
\U3|U2|U1|Add0~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~12_combout\ = (\U3|U2|U1|count\(7) & (\U3|U2|U1|Add0~11\ $ (GND))) # (!\U3|U2|U1|count\(7) & (!\U3|U2|U1|Add0~11\ & VCC))
-- \U3|U2|U1|Add0~13\ = CARRY((\U3|U2|U1|count\(7) & !\U3|U2|U1|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(7),
	datad => VCC,
	cin => \U3|U2|U1|Add0~11\,
	combout => \U3|U2|U1|Add0~12_combout\,
	cout => \U3|U2|U1|Add0~13\);

-- Location: FF_X42_Y20_N15
\U3|U2|U1|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(7));

-- Location: LCCOMB_X42_Y20_N16
\U3|U2|U1|Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~14_combout\ = (\U3|U2|U1|count\(8) & (!\U3|U2|U1|Add0~13\)) # (!\U3|U2|U1|count\(8) & ((\U3|U2|U1|Add0~13\) # (GND)))
-- \U3|U2|U1|Add0~15\ = CARRY((!\U3|U2|U1|Add0~13\) # (!\U3|U2|U1|count\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(8),
	datad => VCC,
	cin => \U3|U2|U1|Add0~13\,
	combout => \U3|U2|U1|Add0~14_combout\,
	cout => \U3|U2|U1|Add0~15\);

-- Location: FF_X42_Y20_N17
\U3|U2|U1|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(8));

-- Location: LCCOMB_X42_Y20_N18
\U3|U2|U1|Add0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~16_combout\ = (\U3|U2|U1|count\(9) & (\U3|U2|U1|Add0~15\ $ (GND))) # (!\U3|U2|U1|count\(9) & (!\U3|U2|U1|Add0~15\ & VCC))
-- \U3|U2|U1|Add0~17\ = CARRY((\U3|U2|U1|count\(9) & !\U3|U2|U1|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(9),
	datad => VCC,
	cin => \U3|U2|U1|Add0~15\,
	combout => \U3|U2|U1|Add0~16_combout\,
	cout => \U3|U2|U1|Add0~17\);

-- Location: FF_X42_Y20_N19
\U3|U2|U1|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(9));

-- Location: LCCOMB_X42_Y20_N20
\U3|U2|U1|Add0~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~18_combout\ = (\U3|U2|U1|count\(10) & (!\U3|U2|U1|Add0~17\)) # (!\U3|U2|U1|count\(10) & ((\U3|U2|U1|Add0~17\) # (GND)))
-- \U3|U2|U1|Add0~19\ = CARRY((!\U3|U2|U1|Add0~17\) # (!\U3|U2|U1|count\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(10),
	datad => VCC,
	cin => \U3|U2|U1|Add0~17\,
	combout => \U3|U2|U1|Add0~18_combout\,
	cout => \U3|U2|U1|Add0~19\);

-- Location: FF_X42_Y20_N21
\U3|U2|U1|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(10));

-- Location: LCCOMB_X42_Y20_N22
\U3|U2|U1|Add0~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~20_combout\ = (\U3|U2|U1|count\(11) & (\U3|U2|U1|Add0~19\ $ (GND))) # (!\U3|U2|U1|count\(11) & (!\U3|U2|U1|Add0~19\ & VCC))
-- \U3|U2|U1|Add0~21\ = CARRY((\U3|U2|U1|count\(11) & !\U3|U2|U1|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(11),
	datad => VCC,
	cin => \U3|U2|U1|Add0~19\,
	combout => \U3|U2|U1|Add0~20_combout\,
	cout => \U3|U2|U1|Add0~21\);

-- Location: FF_X42_Y20_N23
\U3|U2|U1|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(11));

-- Location: LCCOMB_X42_Y20_N24
\U3|U2|U1|Add0~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~22_combout\ = (\U3|U2|U1|count\(12) & (!\U3|U2|U1|Add0~21\)) # (!\U3|U2|U1|count\(12) & ((\U3|U2|U1|Add0~21\) # (GND)))
-- \U3|U2|U1|Add0~23\ = CARRY((!\U3|U2|U1|Add0~21\) # (!\U3|U2|U1|count\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(12),
	datad => VCC,
	cin => \U3|U2|U1|Add0~21\,
	combout => \U3|U2|U1|Add0~22_combout\,
	cout => \U3|U2|U1|Add0~23\);

-- Location: FF_X42_Y20_N25
\U3|U2|U1|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(12));

-- Location: LCCOMB_X42_Y20_N26
\U3|U2|U1|Add0~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~24_combout\ = (\U3|U2|U1|count\(13) & (\U3|U2|U1|Add0~23\ $ (GND))) # (!\U3|U2|U1|count\(13) & (!\U3|U2|U1|Add0~23\ & VCC))
-- \U3|U2|U1|Add0~25\ = CARRY((\U3|U2|U1|count\(13) & !\U3|U2|U1|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(13),
	datad => VCC,
	cin => \U3|U2|U1|Add0~23\,
	combout => \U3|U2|U1|Add0~24_combout\,
	cout => \U3|U2|U1|Add0~25\);

-- Location: FF_X42_Y20_N27
\U3|U2|U1|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(13));

-- Location: LCCOMB_X42_Y20_N28
\U3|U2|U1|Add0~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~26_combout\ = (\U3|U2|U1|count\(14) & (!\U3|U2|U1|Add0~25\)) # (!\U3|U2|U1|count\(14) & ((\U3|U2|U1|Add0~25\) # (GND)))
-- \U3|U2|U1|Add0~27\ = CARRY((!\U3|U2|U1|Add0~25\) # (!\U3|U2|U1|count\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(14),
	datad => VCC,
	cin => \U3|U2|U1|Add0~25\,
	combout => \U3|U2|U1|Add0~26_combout\,
	cout => \U3|U2|U1|Add0~27\);

-- Location: FF_X42_Y20_N29
\U3|U2|U1|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(14));

-- Location: LCCOMB_X42_Y20_N30
\U3|U2|U1|Add0~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~28_combout\ = (\U3|U2|U1|count\(15) & (\U3|U2|U1|Add0~27\ $ (GND))) # (!\U3|U2|U1|count\(15) & (!\U3|U2|U1|Add0~27\ & VCC))
-- \U3|U2|U1|Add0~29\ = CARRY((\U3|U2|U1|count\(15) & !\U3|U2|U1|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(15),
	datad => VCC,
	cin => \U3|U2|U1|Add0~27\,
	combout => \U3|U2|U1|Add0~28_combout\,
	cout => \U3|U2|U1|Add0~29\);

-- Location: FF_X42_Y20_N31
\U3|U2|U1|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(15));

-- Location: LCCOMB_X42_Y19_N0
\U3|U2|U1|Add0~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~30_combout\ = (\U3|U2|U1|count\(16) & (!\U3|U2|U1|Add0~29\)) # (!\U3|U2|U1|count\(16) & ((\U3|U2|U1|Add0~29\) # (GND)))
-- \U3|U2|U1|Add0~31\ = CARRY((!\U3|U2|U1|Add0~29\) # (!\U3|U2|U1|count\(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(16),
	datad => VCC,
	cin => \U3|U2|U1|Add0~29\,
	combout => \U3|U2|U1|Add0~30_combout\,
	cout => \U3|U2|U1|Add0~31\);

-- Location: FF_X42_Y19_N1
\U3|U2|U1|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(16));

-- Location: LCCOMB_X42_Y19_N2
\U3|U2|U1|Add0~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~32_combout\ = (\U3|U2|U1|count\(17) & (\U3|U2|U1|Add0~31\ $ (GND))) # (!\U3|U2|U1|count\(17) & (!\U3|U2|U1|Add0~31\ & VCC))
-- \U3|U2|U1|Add0~33\ = CARRY((\U3|U2|U1|count\(17) & !\U3|U2|U1|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(17),
	datad => VCC,
	cin => \U3|U2|U1|Add0~31\,
	combout => \U3|U2|U1|Add0~32_combout\,
	cout => \U3|U2|U1|Add0~33\);

-- Location: FF_X42_Y19_N3
\U3|U2|U1|count[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(17));

-- Location: LCCOMB_X42_Y19_N4
\U3|U2|U1|Add0~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~34_combout\ = (\U3|U2|U1|count\(18) & (!\U3|U2|U1|Add0~33\)) # (!\U3|U2|U1|count\(18) & ((\U3|U2|U1|Add0~33\) # (GND)))
-- \U3|U2|U1|Add0~35\ = CARRY((!\U3|U2|U1|Add0~33\) # (!\U3|U2|U1|count\(18)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(18),
	datad => VCC,
	cin => \U3|U2|U1|Add0~33\,
	combout => \U3|U2|U1|Add0~34_combout\,
	cout => \U3|U2|U1|Add0~35\);

-- Location: FF_X42_Y19_N5
\U3|U2|U1|count[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(18));

-- Location: LCCOMB_X42_Y19_N6
\U3|U2|U1|Add0~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~36_combout\ = (\U3|U2|U1|count\(19) & (\U3|U2|U1|Add0~35\ $ (GND))) # (!\U3|U2|U1|count\(19) & (!\U3|U2|U1|Add0~35\ & VCC))
-- \U3|U2|U1|Add0~37\ = CARRY((\U3|U2|U1|count\(19) & !\U3|U2|U1|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(19),
	datad => VCC,
	cin => \U3|U2|U1|Add0~35\,
	combout => \U3|U2|U1|Add0~36_combout\,
	cout => \U3|U2|U1|Add0~37\);

-- Location: FF_X42_Y19_N7
\U3|U2|U1|count[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(19));

-- Location: LCCOMB_X41_Y20_N22
\U3|U2|U1|Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~5_combout\ = (!\U3|U2|U1|count\(19) & (!\U3|U2|U1|count\(17) & (!\U3|U2|U1|count\(18) & !\U3|U2|U1|count\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(19),
	datab => \U3|U2|U1|count\(17),
	datac => \U3|U2|U1|count\(18),
	datad => \U3|U2|U1|count\(16),
	combout => \U3|U2|U1|Equal0~5_combout\);

-- Location: LCCOMB_X42_Y19_N8
\U3|U2|U1|Add0~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~38_combout\ = (\U3|U2|U1|count\(20) & (!\U3|U2|U1|Add0~37\)) # (!\U3|U2|U1|count\(20) & ((\U3|U2|U1|Add0~37\) # (GND)))
-- \U3|U2|U1|Add0~39\ = CARRY((!\U3|U2|U1|Add0~37\) # (!\U3|U2|U1|count\(20)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(20),
	datad => VCC,
	cin => \U3|U2|U1|Add0~37\,
	combout => \U3|U2|U1|Add0~38_combout\,
	cout => \U3|U2|U1|Add0~39\);

-- Location: FF_X42_Y19_N9
\U3|U2|U1|count[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(20));

-- Location: LCCOMB_X42_Y19_N10
\U3|U2|U1|Add0~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~40_combout\ = (\U3|U2|U1|count\(21) & (\U3|U2|U1|Add0~39\ $ (GND))) # (!\U3|U2|U1|count\(21) & (!\U3|U2|U1|Add0~39\ & VCC))
-- \U3|U2|U1|Add0~41\ = CARRY((\U3|U2|U1|count\(21) & !\U3|U2|U1|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(21),
	datad => VCC,
	cin => \U3|U2|U1|Add0~39\,
	combout => \U3|U2|U1|Add0~40_combout\,
	cout => \U3|U2|U1|Add0~41\);

-- Location: FF_X42_Y19_N11
\U3|U2|U1|count[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~40_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(21));

-- Location: LCCOMB_X42_Y19_N12
\U3|U2|U1|Add0~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~42_combout\ = (\U3|U2|U1|count\(22) & (!\U3|U2|U1|Add0~41\)) # (!\U3|U2|U1|count\(22) & ((\U3|U2|U1|Add0~41\) # (GND)))
-- \U3|U2|U1|Add0~43\ = CARRY((!\U3|U2|U1|Add0~41\) # (!\U3|U2|U1|count\(22)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(22),
	datad => VCC,
	cin => \U3|U2|U1|Add0~41\,
	combout => \U3|U2|U1|Add0~42_combout\,
	cout => \U3|U2|U1|Add0~43\);

-- Location: FF_X42_Y19_N13
\U3|U2|U1|count[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~42_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(22));

-- Location: LCCOMB_X42_Y19_N14
\U3|U2|U1|Add0~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~44_combout\ = (\U3|U2|U1|count\(23) & (\U3|U2|U1|Add0~43\ $ (GND))) # (!\U3|U2|U1|count\(23) & (!\U3|U2|U1|Add0~43\ & VCC))
-- \U3|U2|U1|Add0~45\ = CARRY((\U3|U2|U1|count\(23) & !\U3|U2|U1|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(23),
	datad => VCC,
	cin => \U3|U2|U1|Add0~43\,
	combout => \U3|U2|U1|Add0~44_combout\,
	cout => \U3|U2|U1|Add0~45\);

-- Location: FF_X42_Y19_N15
\U3|U2|U1|count[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~44_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(23));

-- Location: LCCOMB_X42_Y19_N16
\U3|U2|U1|Add0~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~46_combout\ = (\U3|U2|U1|count\(24) & (!\U3|U2|U1|Add0~45\)) # (!\U3|U2|U1|count\(24) & ((\U3|U2|U1|Add0~45\) # (GND)))
-- \U3|U2|U1|Add0~47\ = CARRY((!\U3|U2|U1|Add0~45\) # (!\U3|U2|U1|count\(24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(24),
	datad => VCC,
	cin => \U3|U2|U1|Add0~45\,
	combout => \U3|U2|U1|Add0~46_combout\,
	cout => \U3|U2|U1|Add0~47\);

-- Location: FF_X42_Y19_N17
\U3|U2|U1|count[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(24));

-- Location: LCCOMB_X42_Y19_N18
\U3|U2|U1|Add0~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~48_combout\ = (\U3|U2|U1|count\(25) & (\U3|U2|U1|Add0~47\ $ (GND))) # (!\U3|U2|U1|count\(25) & (!\U3|U2|U1|Add0~47\ & VCC))
-- \U3|U2|U1|Add0~49\ = CARRY((\U3|U2|U1|count\(25) & !\U3|U2|U1|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(25),
	datad => VCC,
	cin => \U3|U2|U1|Add0~47\,
	combout => \U3|U2|U1|Add0~48_combout\,
	cout => \U3|U2|U1|Add0~49\);

-- Location: FF_X42_Y19_N19
\U3|U2|U1|count[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(25));

-- Location: LCCOMB_X42_Y19_N20
\U3|U2|U1|Add0~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~50_combout\ = (\U3|U2|U1|count\(26) & (!\U3|U2|U1|Add0~49\)) # (!\U3|U2|U1|count\(26) & ((\U3|U2|U1|Add0~49\) # (GND)))
-- \U3|U2|U1|Add0~51\ = CARRY((!\U3|U2|U1|Add0~49\) # (!\U3|U2|U1|count\(26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(26),
	datad => VCC,
	cin => \U3|U2|U1|Add0~49\,
	combout => \U3|U2|U1|Add0~50_combout\,
	cout => \U3|U2|U1|Add0~51\);

-- Location: FF_X42_Y19_N21
\U3|U2|U1|count[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(26));

-- Location: LCCOMB_X42_Y19_N22
\U3|U2|U1|Add0~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~52_combout\ = (\U3|U2|U1|count\(27) & (\U3|U2|U1|Add0~51\ $ (GND))) # (!\U3|U2|U1|count\(27) & (!\U3|U2|U1|Add0~51\ & VCC))
-- \U3|U2|U1|Add0~53\ = CARRY((\U3|U2|U1|count\(27) & !\U3|U2|U1|Add0~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(27),
	datad => VCC,
	cin => \U3|U2|U1|Add0~51\,
	combout => \U3|U2|U1|Add0~52_combout\,
	cout => \U3|U2|U1|Add0~53\);

-- Location: FF_X42_Y19_N23
\U3|U2|U1|count[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(27));

-- Location: LCCOMB_X41_Y20_N0
\U3|U2|U1|Equal0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~7_combout\ = (!\U3|U2|U1|count\(24) & (!\U3|U2|U1|count\(25) & (!\U3|U2|U1|count\(26) & !\U3|U2|U1|count\(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(24),
	datab => \U3|U2|U1|count\(25),
	datac => \U3|U2|U1|count\(26),
	datad => \U3|U2|U1|count\(27),
	combout => \U3|U2|U1|Equal0~7_combout\);

-- Location: LCCOMB_X43_Y19_N8
\U3|U2|U1|Equal0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~6_combout\ = (!\U3|U2|U1|count\(21) & (!\U3|U2|U1|count\(23) & (!\U3|U2|U1|count\(20) & !\U3|U2|U1|count\(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(21),
	datab => \U3|U2|U1|count\(23),
	datac => \U3|U2|U1|count\(20),
	datad => \U3|U2|U1|count\(22),
	combout => \U3|U2|U1|Equal0~6_combout\);

-- Location: LCCOMB_X42_Y19_N24
\U3|U2|U1|Add0~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~54_combout\ = (\U3|U2|U1|count\(28) & (!\U3|U2|U1|Add0~53\)) # (!\U3|U2|U1|count\(28) & ((\U3|U2|U1|Add0~53\) # (GND)))
-- \U3|U2|U1|Add0~55\ = CARRY((!\U3|U2|U1|Add0~53\) # (!\U3|U2|U1|count\(28)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(28),
	datad => VCC,
	cin => \U3|U2|U1|Add0~53\,
	combout => \U3|U2|U1|Add0~54_combout\,
	cout => \U3|U2|U1|Add0~55\);

-- Location: FF_X42_Y19_N25
\U3|U2|U1|count[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(28));

-- Location: LCCOMB_X42_Y19_N26
\U3|U2|U1|Add0~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~56_combout\ = (\U3|U2|U1|count\(29) & (\U3|U2|U1|Add0~55\ $ (GND))) # (!\U3|U2|U1|count\(29) & (!\U3|U2|U1|Add0~55\ & VCC))
-- \U3|U2|U1|Add0~57\ = CARRY((\U3|U2|U1|count\(29) & !\U3|U2|U1|Add0~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(29),
	datad => VCC,
	cin => \U3|U2|U1|Add0~55\,
	combout => \U3|U2|U1|Add0~56_combout\,
	cout => \U3|U2|U1|Add0~57\);

-- Location: FF_X42_Y19_N27
\U3|U2|U1|count[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~56_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(29));

-- Location: LCCOMB_X42_Y19_N28
\U3|U2|U1|Add0~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~58_combout\ = (\U3|U2|U1|count\(30) & (!\U3|U2|U1|Add0~57\)) # (!\U3|U2|U1|count\(30) & ((\U3|U2|U1|Add0~57\) # (GND)))
-- \U3|U2|U1|Add0~59\ = CARRY((!\U3|U2|U1|Add0~57\) # (!\U3|U2|U1|count\(30)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|U1|count\(30),
	datad => VCC,
	cin => \U3|U2|U1|Add0~57\,
	combout => \U3|U2|U1|Add0~58_combout\,
	cout => \U3|U2|U1|Add0~59\);

-- Location: FF_X42_Y19_N29
\U3|U2|U1|count[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~58_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(30));

-- Location: LCCOMB_X42_Y19_N30
\U3|U2|U1|Add0~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Add0~60_combout\ = \U3|U2|U1|count\(31) $ (!\U3|U2|U1|Add0~59\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(31),
	cin => \U3|U2|U1|Add0~59\,
	combout => \U3|U2|U1|Add0~60_combout\);

-- Location: FF_X42_Y19_N31
\U3|U2|U1|count[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|Add0~60_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|count\(31));

-- Location: LCCOMB_X43_Y19_N2
\U3|U2|U1|Equal0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~8_combout\ = (!\U3|U2|U1|count\(31) & (!\U3|U2|U1|count\(30) & (!\U3|U2|U1|count\(29) & !\U3|U2|U1|count\(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|count\(31),
	datab => \U3|U2|U1|count\(30),
	datac => \U3|U2|U1|count\(29),
	datad => \U3|U2|U1|count\(28),
	combout => \U3|U2|U1|Equal0~8_combout\);

-- Location: LCCOMB_X41_Y20_N10
\U3|U2|U1|Equal0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|Equal0~9_combout\ = (\U3|U2|U1|Equal0~5_combout\ & (\U3|U2|U1|Equal0~7_combout\ & (\U3|U2|U1|Equal0~6_combout\ & \U3|U2|U1|Equal0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|Equal0~5_combout\,
	datab => \U3|U2|U1|Equal0~7_combout\,
	datac => \U3|U2|U1|Equal0~6_combout\,
	datad => \U3|U2|U1|Equal0~8_combout\,
	combout => \U3|U2|U1|Equal0~9_combout\);

-- Location: LCCOMB_X41_Y20_N8
\U3|U2|U1|tmp~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|U1|tmp~0_combout\ = \U3|U2|U1|tmp~q\ $ (((\U3|U2|U1|Equal0~9_combout\ & \U3|U2|U1|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U2|U1|Equal0~9_combout\,
	datac => \U3|U2|U1|tmp~q\,
	datad => \U3|U2|U1|Equal0~4_combout\,
	combout => \U3|U2|U1|tmp~0_combout\);

-- Location: FF_X41_Y20_N9
\U3|U2|U1|tmp\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U2|U1|tmp~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|U1|tmp~q\);

-- Location: CLKCTRL_G18
\U3|U2|U1|tmp~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U3|U2|U1|tmp~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U3|U2|U1|tmp~clkctrl_outclk\);

-- Location: LCCOMB_X40_Y36_N18
\U3|U2|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|Selector1~0_combout\ = (\U3|U2|CurrentState.STATE_RECIVE~q\) # ((\U3|U1|U1|CurrentState.STATE_Done~q\ & \U3|U2|CurrentState.STATE_NOTIFICATION~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U1|CurrentState.STATE_Done~q\,
	datac => \U3|U2|CurrentState.STATE_NOTIFICATION~q\,
	datad => \U3|U2|CurrentState.STATE_RECIVE~q\,
	combout => \U3|U2|Selector1~0_combout\);

-- Location: FF_X40_Y36_N19
\U3|U2|CurrentState.STATE_NOTIFICATION\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|U2|U1|tmp~clkctrl_outclk\,
	d => \U3|U2|Selector1~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|CurrentState.STATE_NOTIFICATION~q\);

-- Location: LCCOMB_X39_Y38_N18
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(4),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~feeder_combout\);

-- Location: FF_X39_Y38_N19
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~q\);

-- Location: LCCOMB_X40_Y36_N14
\U3|Flip_Flop0|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|Flip_Flop0|Q~feeder_combout\ = \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~q\,
	combout => \U3|Flip_Flop0|Q~feeder_combout\);

-- Location: FF_X40_Y36_N15
\U3|Flip_Flop0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|Flip_Flop0|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|Flip_Flop0|Q~q\);

-- Location: CLKCTRL_G2
\U3|Flip_Flop0|Q~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U3|Flip_Flop0|Q~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U3|Flip_Flop0|Q~clkctrl_outclk\);

-- Location: LCCOMB_X40_Y35_N6
\U3|U1|U4|U3|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U4|U3|F0|Q~0_combout\ = !\U3|U1|U4|U3|F0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U4|U3|F0|Q~q\,
	combout => \U3|U1|U4|U3|F0|Q~0_combout\);

-- Location: LCCOMB_X40_Y36_N0
\U3|U1|U1|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector0~0_combout\ = (\U3|U2|CurrentState.STATE_NOTIFICATION~q\ & ((\U3|U1|U1|CurrentState.STATE_Done~q\) # (\U3|U1|U1|CurrentState.STATE_Protocol~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U1|CurrentState.STATE_Done~q\,
	datab => \U3|U2|CurrentState.STATE_NOTIFICATION~q\,
	datac => \U3|U1|U1|CurrentState.STATE_Protocol~q\,
	combout => \U3|U1|U1|Selector0~0_combout\);

-- Location: FF_X40_Y36_N1
\U3|U1|U1|CurrentState.STATE_Protocol\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U1|U1|Selector0~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U1|CurrentState.STATE_Protocol~q\);

-- Location: LCCOMB_X40_Y35_N24
\U3|U1|U4|U3|F3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U4|U3|F3|Q~0_combout\ = \U3|U1|U4|U3|F3|Q~q\ $ (((\U3|U1|U4|U3|F2|Q~q\ & (\U3|U1|U4|U3|F1|Q~q\ & \U3|U1|U4|U3|F0|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U4|U3|F2|Q~q\,
	datab => \U3|U1|U4|U3|F1|Q~q\,
	datac => \U3|U1|U4|U3|F3|Q~q\,
	datad => \U3|U1|U4|U3|F0|Q~q\,
	combout => \U3|U1|U4|U3|F3|Q~0_combout\);

-- Location: FF_X40_Y35_N25
\U3|U1|U4|U3|F3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U4|U3|F3|Q~0_combout\,
	clrn => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U4|U3|F3|Q~q\);

-- Location: LCCOMB_X40_Y35_N0
\U3|U1|U1|GenerateNextState~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|GenerateNextState~0_combout\ = (!\U3|U1|U4|U3|F2|Q~q\ & (\U3|U1|U4|U3|F3|Q~q\ & (\U3|U1|U4|U3|F1|Q~q\ & !\U3|U1|U4|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U4|U3|F2|Q~q\,
	datab => \U3|U1|U4|U3|F3|Q~q\,
	datac => \U3|U1|U4|U3|F1|Q~q\,
	datad => \U3|U1|U4|U3|F0|Q~q\,
	combout => \U3|U1|U1|GenerateNextState~0_combout\);

-- Location: LCCOMB_X40_Y4_N18
\U3|U1|U2|U2|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U2|U2|F0|Q~0_combout\ = !\U3|U1|U2|U2|F0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U2|U2|F0|Q~q\,
	combout => \U3|U1|U2|U2|F0|Q~0_combout\);

-- Location: LCCOMB_X38_Y38_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(3),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~feeder_combout\);

-- Location: FF_X38_Y38_N7
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~q\);

-- Location: LCCOMB_X40_Y36_N2
\U3|Flip_Flop1|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|Flip_Flop1|Q~feeder_combout\ = \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][3]~q\,
	combout => \U3|Flip_Flop1|Q~feeder_combout\);

-- Location: FF_X40_Y36_N3
\U3|Flip_Flop1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|Flip_Flop1|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|Flip_Flop1|Q~q\);

-- Location: FF_X40_Y4_N19
\U3|U1|U2|U2|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U2|U2|F0|Q~0_combout\,
	clrn => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	ena => \U3|Flip_Flop1|Q~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U2|U2|F0|Q~q\);

-- Location: LCCOMB_X38_Y38_N16
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~feeder_combout\);

-- Location: FF_X38_Y38_N17
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~q\);

-- Location: LCCOMB_X40_Y36_N20
\U3|Flip_Flop2|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|Flip_Flop2|Q~feeder_combout\ = \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~q\,
	combout => \U3|Flip_Flop2|Q~feeder_combout\);

-- Location: FF_X40_Y36_N21
\U3|Flip_Flop2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|Flip_Flop2|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|Flip_Flop2|Q~q\);

-- Location: LCCOMB_X40_Y36_N30
\U3|U1|U1|Selector5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector5~0_combout\ = (!\U3|Flip_Flop2|Q~q\ & (((!\U3|U1|EQUAL_9|TC~0_combout\ & \U3|U1|U1|CurrentState.STATE_Data~q\)) # (!\U3|U1|U1|CurrentState.STATE_Start~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|EQUAL_9|TC~0_combout\,
	datab => \U3|Flip_Flop2|Q~q\,
	datac => \U3|U1|U1|CurrentState.STATE_Data~q\,
	datad => \U3|U1|U1|CurrentState.STATE_Start~q\,
	combout => \U3|U1|U1|Selector5~0_combout\);

-- Location: LCCOMB_X40_Y36_N8
\U3|U1|U1|CurrentState.STATE_Data~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|CurrentState.STATE_Data~feeder_combout\ = \U3|U1|U1|Selector5~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U1|Selector5~0_combout\,
	combout => \U3|U1|U1|CurrentState.STATE_Data~feeder_combout\);

-- Location: FF_X40_Y36_N9
\U3|U1|U1|CurrentState.STATE_Data\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U1|U1|CurrentState.STATE_Data~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U1|CurrentState.STATE_Data~q\);

-- Location: LCCOMB_X40_Y36_N10
\U3|U1|U1|Selector7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector7~0_combout\ = (\U3|U1|U1|CurrentState.STATE_Start~q\ & ((\U3|U1|EQUAL_9|TC~0_combout\) # (!\U3|U1|U1|CurrentState.STATE_Data~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|EQUAL_9|TC~0_combout\,
	datab => \U3|U1|U1|CurrentState.STATE_Data~q\,
	datac => \U3|U1|U1|CurrentState.STATE_Start~q\,
	combout => \U3|U1|U1|Selector7~0_combout\);

-- Location: LCCOMB_X40_Y36_N4
\U3|U1|U1|Selector7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector7~1_combout\ = (\U3|U1|U1|Selector7~0_combout\ & (((\U3|U1|U1|GenerateNextState~0_combout\ & !\U3|U1|U2|U2|F0|Q~q\)) # (!\U3|U1|U1|CurrentState.STATE_FinalTrama~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U1|CurrentState.STATE_FinalTrama~q\,
	datab => \U3|U1|U1|GenerateNextState~0_combout\,
	datac => \U3|U1|U2|U2|F0|Q~q\,
	datad => \U3|U1|U1|Selector7~0_combout\,
	combout => \U3|U1|U1|Selector7~1_combout\);

-- Location: LCCOMB_X40_Y36_N28
\U3|U1|U1|Selector7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector7~2_combout\ = (\U3|U1|U1|CurrentState.STATE_Protocol~q\ & (\U3|U2|CurrentState.STATE_NOTIFICATION~q\ & ((\U3|U1|U1|Selector7~1_combout\) # (!\U3|Flip_Flop2|Q~q\)))) # (!\U3|U1|U1|CurrentState.STATE_Protocol~q\ & 
-- (((\U3|U1|U1|Selector7~1_combout\) # (!\U3|Flip_Flop2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U1|CurrentState.STATE_Protocol~q\,
	datab => \U3|U2|CurrentState.STATE_NOTIFICATION~q\,
	datac => \U3|U1|U1|Selector7~1_combout\,
	datad => \U3|Flip_Flop2|Q~q\,
	combout => \U3|U1|U1|Selector7~2_combout\);

-- Location: FF_X40_Y36_N29
\U3|U1|U1|CurrentState.STATE_Start\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U1|U1|Selector7~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U1|CurrentState.STATE_Start~q\);

-- Location: CLKCTRL_G1
\U3|U1|U1|CurrentState.STATE_Start~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\);

-- Location: FF_X40_Y35_N7
\U3|U1|U4|U3|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U4|U3|F0|Q~0_combout\,
	clrn => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U4|U3|F0|Q~q\);

-- Location: LCCOMB_X40_Y35_N10
\U3|U1|U4|U3|F1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U4|U3|F1|Q~0_combout\ = \U3|U1|U4|U3|F1|Q~q\ $ (\U3|U1|U4|U3|F0|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U4|U3|F1|Q~q\,
	datad => \U3|U1|U4|U3|F0|Q~q\,
	combout => \U3|U1|U4|U3|F1|Q~0_combout\);

-- Location: FF_X40_Y35_N11
\U3|U1|U4|U3|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U4|U3|F1|Q~0_combout\,
	clrn => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U4|U3|F1|Q~q\);

-- Location: LCCOMB_X40_Y35_N12
\U3|U1|U4|U3|F2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U4|U3|F2|Q~0_combout\ = \U3|U1|U4|U3|F2|Q~q\ $ (((\U3|U1|U4|U3|F1|Q~q\ & \U3|U1|U4|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U4|U3|F1|Q~q\,
	datac => \U3|U1|U4|U3|F2|Q~q\,
	datad => \U3|U1|U4|U3|F0|Q~q\,
	combout => \U3|U1|U4|U3|F2|Q~0_combout\);

-- Location: FF_X40_Y35_N13
\U3|U1|U4|U3|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U4|U3|F2|Q~0_combout\,
	clrn => \U3|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U4|U3|F2|Q~q\);

-- Location: LCCOMB_X40_Y35_N18
\U3|U1|EQUAL_9|TC~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|EQUAL_9|TC~0_combout\ = (!\U3|U1|U4|U3|F2|Q~q\ & (\U3|U1|U4|U3|F3|Q~q\ & (!\U3|U1|U4|U3|F1|Q~q\ & \U3|U1|U4|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U4|U3|F2|Q~q\,
	datab => \U3|U1|U4|U3|F3|Q~q\,
	datac => \U3|U1|U4|U3|F1|Q~q\,
	datad => \U3|U1|U4|U3|F0|Q~q\,
	combout => \U3|U1|EQUAL_9|TC~0_combout\);

-- Location: LCCOMB_X40_Y36_N6
\U3|U1|U1|Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector3~0_combout\ = (\U3|U1|EQUAL_9|TC~0_combout\ & ((\U3|U1|U1|CurrentState.STATE_Data~q\) # ((\U3|U1|U1|CurrentState.STATE_FinalTrama~q\ & !\U3|Flip_Flop2|Q~q\)))) # (!\U3|U1|EQUAL_9|TC~0_combout\ & 
-- (((\U3|U1|U1|CurrentState.STATE_FinalTrama~q\ & !\U3|Flip_Flop2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|EQUAL_9|TC~0_combout\,
	datab => \U3|U1|U1|CurrentState.STATE_Data~q\,
	datac => \U3|U1|U1|CurrentState.STATE_FinalTrama~q\,
	datad => \U3|Flip_Flop2|Q~q\,
	combout => \U3|U1|U1|Selector3~0_combout\);

-- Location: FF_X40_Y36_N7
\U3|U1|U1|CurrentState.STATE_FinalTrama\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U1|U1|Selector3~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U1|CurrentState.STATE_FinalTrama~q\);

-- Location: LCCOMB_X40_Y36_N24
\U3|U1|U1|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector1~0_combout\ = (\U3|U1|U1|CurrentState.STATE_FinalTrama~q\ & (\U3|U1|U1|GenerateNextState~0_combout\ & (!\U3|U1|U2|U2|F0|Q~q\ & \U3|Flip_Flop2|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|U1|U1|CurrentState.STATE_FinalTrama~q\,
	datab => \U3|U1|U1|GenerateNextState~0_combout\,
	datac => \U3|U1|U2|U2|F0|Q~q\,
	datad => \U3|Flip_Flop2|Q~q\,
	combout => \U3|U1|U1|Selector1~0_combout\);

-- Location: LCCOMB_X40_Y36_N26
\U3|U1|U1|Selector1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U1|Selector1~1_combout\ = (\U3|U1|U1|Selector1~0_combout\) # ((!\U3|U2|CurrentState.STATE_NOTIFICATION~q\ & \U3|U1|U1|CurrentState.STATE_Done~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U3|U2|CurrentState.STATE_NOTIFICATION~q\,
	datac => \U3|U1|U1|CurrentState.STATE_Done~q\,
	datad => \U3|U1|U1|Selector1~0_combout\,
	combout => \U3|U1|U1|Selector1~1_combout\);

-- Location: FF_X40_Y36_N27
\U3|U1|U1|CurrentState.STATE_Done\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U3|U1|U1|Selector1~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U1|CurrentState.STATE_Done~q\);

-- Location: LCCOMB_X40_Y36_N12
\U3|U2|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|Selector0~0_combout\ = (\U3|U1|U1|CurrentState.STATE_Done~q\) # (\U3|U2|CurrentState.STATE_RECIVE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U1|CurrentState.STATE_Done~q\,
	datad => \U3|U2|CurrentState.STATE_RECIVE~q\,
	combout => \U3|U2|Selector0~0_combout\);

-- Location: FF_X40_Y36_N13
\U3|U2|CurrentState.STATE_START\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|U2|U1|tmp~clkctrl_outclk\,
	d => \U3|U2|Selector0~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|CurrentState.STATE_START~q\);

-- Location: LCCOMB_X40_Y36_N16
\U3|U2|NextState.STATE_RECIVE~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U2|NextState.STATE_RECIVE~0_combout\ = (\U3|U1|U1|CurrentState.STATE_Done~q\ & !\U3|U2|CurrentState.STATE_START~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U1|CurrentState.STATE_Done~q\,
	datad => \U3|U2|CurrentState.STATE_START~q\,
	combout => \U3|U2|NextState.STATE_RECIVE~0_combout\);

-- Location: FF_X40_Y36_N17
\U3|U2|CurrentState.STATE_RECIVE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|U2|U1|tmp~clkctrl_outclk\,
	d => \U3|U2|NextState.STATE_RECIVE~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U2|CurrentState.STATE_RECIVE~q\);

-- Location: LCCOMB_X40_Y4_N8
\U3|U1|U3|U0|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U0|Q~feeder_combout\ = \U3|Flip_Flop1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|Flip_Flop1|Q~q\,
	combout => \U3|U1|U3|U0|Q~feeder_combout\);

-- Location: FF_X40_Y4_N9
\U3|U1|U3|U0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U0|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U0|Q~q\);

-- Location: LCCOMB_X40_Y4_N14
\U3|U1|U3|U1|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U1|Q~feeder_combout\ = \U3|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U3|U0|Q~q\,
	combout => \U3|U1|U3|U1|Q~feeder_combout\);

-- Location: FF_X40_Y4_N15
\U3|U1|U3|U1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U1|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U1|Q~q\);

-- Location: LCCOMB_X40_Y4_N28
\U3|U1|U3|U2|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U2|Q~feeder_combout\ = \U3|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U3|U1|Q~q\,
	combout => \U3|U1|U3|U2|Q~feeder_combout\);

-- Location: FF_X40_Y4_N29
\U3|U1|U3|U2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U2|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U2|Q~q\);

-- Location: LCCOMB_X40_Y4_N2
\U3|U1|U3|U3|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U3|Q~feeder_combout\ = \U3|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U3|U1|U3|U2|Q~q\,
	combout => \U3|U1|U3|U3|Q~feeder_combout\);

-- Location: FF_X40_Y4_N3
\U3|U1|U3|U3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U3|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U3|Q~q\);

-- Location: LCCOMB_X40_Y4_N0
\U3|U1|U3|U4|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U4|Q~feeder_combout\ = \U3|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U3|U1|U3|U3|Q~q\,
	combout => \U3|U1|U3|U4|Q~feeder_combout\);

-- Location: FF_X40_Y4_N1
\U3|U1|U3|U4|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U4|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U4|Q~q\);

-- Location: LCCOMB_X40_Y4_N30
\U3|U1|U3|U5|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U5|Q~feeder_combout\ = \U3|U1|U3|U4|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U3|U1|U3|U4|Q~q\,
	combout => \U3|U1|U3|U5|Q~feeder_combout\);

-- Location: FF_X40_Y4_N31
\U3|U1|U3|U5|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U5|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U5|Q~q\);

-- Location: LCCOMB_X40_Y4_N12
\U3|U1|U3|U6|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U6|Q~feeder_combout\ = \U3|U1|U3|U5|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U3|U1|U3|U5|Q~q\,
	combout => \U3|U1|U3|U6|Q~feeder_combout\);

-- Location: FF_X40_Y4_N13
\U3|U1|U3|U6|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U6|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U6|Q~q\);

-- Location: LCCOMB_X40_Y4_N10
\U3|U1|U3|U7|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U7|Q~feeder_combout\ = \U3|U1|U3|U6|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U3|U1|U3|U6|Q~q\,
	combout => \U3|U1|U3|U7|Q~feeder_combout\);

-- Location: FF_X40_Y4_N11
\U3|U1|U3|U7|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U7|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U7|Q~q\);

-- Location: LCCOMB_X40_Y4_N24
\U3|U1|U3|U8|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U3|U1|U3|U8|Q~feeder_combout\ = \U3|U1|U3|U7|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U3|U1|U3|U7|Q~q\,
	combout => \U3|U1|U3|U8|Q~feeder_combout\);

-- Location: FF_X40_Y4_N25
\U3|U1|U3|U8|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U3|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U3|U1|U3|U8|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U3|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|U1|U3|U8|Q~q\);

-- Location: LCCOMB_X46_Y38_N2
\U4|U2|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U2|Selector1~0_combout\ = (\U4|U2|CurrentState.STATE_RECIVE~q\) # ((\U4|U1|U1|CurrentState.STATE_Done~q\ & \U4|U2|CurrentState.STATE_NOTIFICATION~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U1|CurrentState.STATE_Done~q\,
	datac => \U4|U2|CurrentState.STATE_NOTIFICATION~q\,
	datad => \U4|U2|CurrentState.STATE_RECIVE~q\,
	combout => \U4|U2|Selector1~0_combout\);

-- Location: FF_X46_Y38_N3
\U4|U2|CurrentState.STATE_NOTIFICATION\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U2|Selector1~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U2|CurrentState.STATE_NOTIFICATION~q\);

-- Location: LCCOMB_X38_Y38_N10
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~feeder\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irsr_reg\(1),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~feeder_combout\);

-- Location: FF_X38_Y38_N11
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~q\);

-- Location: LCCOMB_X46_Y38_N26
\U4|Flip_Flop2|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|Flip_Flop2|Q~feeder_combout\ = \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][1]~q\,
	combout => \U4|Flip_Flop2|Q~feeder_combout\);

-- Location: FF_X46_Y38_N27
\U4|Flip_Flop2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|Flip_Flop2|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|Flip_Flop2|Q~q\);

-- Location: LCCOMB_X46_Y38_N8
\U4|U1|U1|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector0~0_combout\ = (\U4|U2|CurrentState.STATE_NOTIFICATION~q\ & ((\U4|U1|U1|CurrentState.STATE_Protocol~q\) # (\U4|U1|U1|CurrentState.STATE_Done~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|U2|CurrentState.STATE_NOTIFICATION~q\,
	datac => \U4|U1|U1|CurrentState.STATE_Protocol~q\,
	datad => \U4|U1|U1|CurrentState.STATE_Done~q\,
	combout => \U4|U1|U1|Selector0~0_combout\);

-- Location: FF_X46_Y38_N9
\U4|U1|U1|CurrentState.STATE_Protocol\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U1|U1|Selector0~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U1|CurrentState.STATE_Protocol~q\);

-- Location: LCCOMB_X46_Y38_N22
\U4|Flip_Flop0|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|Flip_Flop0|Q~feeder_combout\ = \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][4]~q\,
	combout => \U4|Flip_Flop0|Q~feeder_combout\);

-- Location: FF_X46_Y38_N23
\U4|Flip_Flop0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|Flip_Flop0|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|Flip_Flop0|Q~q\);

-- Location: CLKCTRL_G12
\U4|Flip_Flop0|Q~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U4|Flip_Flop0|Q~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U4|Flip_Flop0|Q~clkctrl_outclk\);

-- Location: LCCOMB_X46_Y38_N6
\U4|U1|U2|U2|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U2|U2|F0|Q~0_combout\ = !\U4|U1|U2|U2|F0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U2|U2|F0|Q~q\,
	combout => \U4|U1|U2|U2|F0|Q~0_combout\);

-- Location: CLKCTRL_G11
\U4|U1|U1|CurrentState.STATE_Start~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\);

-- Location: FF_X46_Y38_N7
\U4|U1|U2|U2|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U2|U2|F0|Q~0_combout\,
	clrn => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	ena => \U3|Flip_Flop1|Q~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U2|U2|F0|Q~q\);

-- Location: LCCOMB_X46_Y39_N6
\U4|U1|U4|U3|F0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U4|U3|F0|Q~0_combout\ = !\U4|U1|U4|U3|F0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U4|U3|F0|Q~q\,
	combout => \U4|U1|U4|U3|F0|Q~0_combout\);

-- Location: FF_X46_Y39_N7
\U4|U1|U4|U3|F0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U4|U3|F0|Q~0_combout\,
	clrn => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U4|U3|F0|Q~q\);

-- Location: LCCOMB_X46_Y39_N12
\U4|U1|U4|U3|F1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U4|U3|F1|Q~0_combout\ = \U4|U1|U4|U3|F1|Q~q\ $ (\U4|U1|U4|U3|F0|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U4|U3|F1|Q~q\,
	datad => \U4|U1|U4|U3|F0|Q~q\,
	combout => \U4|U1|U4|U3|F1|Q~0_combout\);

-- Location: FF_X46_Y39_N13
\U4|U1|U4|U3|F1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U4|U3|F1|Q~0_combout\,
	clrn => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U4|U3|F1|Q~q\);

-- Location: LCCOMB_X46_Y39_N26
\U4|U1|U4|U3|F2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U4|U3|F2|Q~0_combout\ = \U4|U1|U4|U3|F2|Q~q\ $ (((\U4|U1|U4|U3|F0|Q~q\ & \U4|U1|U4|U3|F1|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U4|U3|F0|Q~q\,
	datac => \U4|U1|U4|U3|F2|Q~q\,
	datad => \U4|U1|U4|U3|F1|Q~q\,
	combout => \U4|U1|U4|U3|F2|Q~0_combout\);

-- Location: FF_X46_Y39_N27
\U4|U1|U4|U3|F2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U4|U3|F2|Q~0_combout\,
	clrn => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U4|U3|F2|Q~q\);

-- Location: LCCOMB_X46_Y39_N24
\U4|U1|U4|U3|F3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U4|U3|F3|Q~0_combout\ = \U4|U1|U4|U3|F3|Q~q\ $ (((\U4|U1|U4|U3|F2|Q~q\ & (\U4|U1|U4|U3|F0|Q~q\ & \U4|U1|U4|U3|F1|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U4|U3|F2|Q~q\,
	datab => \U4|U1|U4|U3|F0|Q~q\,
	datac => \U4|U1|U4|U3|F3|Q~q\,
	datad => \U4|U1|U4|U3|F1|Q~q\,
	combout => \U4|U1|U4|U3|F3|Q~0_combout\);

-- Location: FF_X46_Y39_N25
\U4|U1|U4|U3|F3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U4|U3|F3|Q~0_combout\,
	clrn => \U4|U1|U1|CurrentState.STATE_Start~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U4|U3|F3|Q~q\);

-- Location: LCCOMB_X46_Y39_N16
\U4|U1|U1|GenerateNextState~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|GenerateNextState~0_combout\ = (!\U4|U1|U4|U3|F1|Q~q\ & (\U4|U1|U4|U3|F3|Q~q\ & (!\U4|U1|U4|U3|F2|Q~q\ & !\U4|U1|U4|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U4|U3|F1|Q~q\,
	datab => \U4|U1|U4|U3|F3|Q~q\,
	datac => \U4|U1|U4|U3|F2|Q~q\,
	datad => \U4|U1|U4|U3|F0|Q~q\,
	combout => \U4|U1|U1|GenerateNextState~0_combout\);

-- Location: LCCOMB_X46_Y39_N10
\U4|U1|EQUAL_7|TC\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|EQUAL_7|TC~combout\ = (\U4|U1|U4|U3|F1|Q~q\ & (!\U4|U1|U4|U3|F3|Q~q\ & (\U4|U1|U4|U3|F2|Q~q\ & \U4|U1|U4|U3|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U4|U3|F1|Q~q\,
	datab => \U4|U1|U4|U3|F3|Q~q\,
	datac => \U4|U1|U4|U3|F2|Q~q\,
	datad => \U4|U1|U4|U3|F0|Q~q\,
	combout => \U4|U1|EQUAL_7|TC~combout\);

-- Location: LCCOMB_X46_Y38_N18
\U4|U1|U1|Selector7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector7~0_combout\ = (\U4|U1|U1|CurrentState.STATE_Start~q\ & ((\U4|U1|EQUAL_7|TC~combout\) # (!\U4|U1|U1|CurrentState.STATE_Data~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U1|CurrentState.STATE_Start~q\,
	datab => \U4|U1|U1|CurrentState.STATE_Data~q\,
	datad => \U4|U1|EQUAL_7|TC~combout\,
	combout => \U4|U1|U1|Selector7~0_combout\);

-- Location: LCCOMB_X46_Y38_N28
\U4|U1|U1|Selector7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector7~1_combout\ = (\U4|U1|U1|Selector7~0_combout\ & (((!\U4|U1|U2|U2|F0|Q~q\ & \U4|U1|U1|GenerateNextState~0_combout\)) # (!\U4|U1|U1|CurrentState.STATE_FinalTrama~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U2|U2|F0|Q~q\,
	datab => \U4|U1|U1|CurrentState.STATE_FinalTrama~q\,
	datac => \U4|U1|U1|GenerateNextState~0_combout\,
	datad => \U4|U1|U1|Selector7~0_combout\,
	combout => \U4|U1|U1|Selector7~1_combout\);

-- Location: LCCOMB_X46_Y38_N12
\U4|U1|U1|Selector7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector7~2_combout\ = (\U4|Flip_Flop2|Q~q\ & (\U4|U1|U1|Selector7~1_combout\ & ((\U4|U2|CurrentState.STATE_NOTIFICATION~q\) # (!\U4|U1|U1|CurrentState.STATE_Protocol~q\)))) # (!\U4|Flip_Flop2|Q~q\ & ((\U4|U2|CurrentState.STATE_NOTIFICATION~q\) 
-- # ((!\U4|U1|U1|CurrentState.STATE_Protocol~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Flip_Flop2|Q~q\,
	datab => \U4|U2|CurrentState.STATE_NOTIFICATION~q\,
	datac => \U4|U1|U1|CurrentState.STATE_Protocol~q\,
	datad => \U4|U1|U1|Selector7~1_combout\,
	combout => \U4|U1|U1|Selector7~2_combout\);

-- Location: FF_X46_Y38_N13
\U4|U1|U1|CurrentState.STATE_Start\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U1|U1|Selector7~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U1|CurrentState.STATE_Start~q\);

-- Location: LCCOMB_X46_Y38_N30
\U4|U1|U1|Selector5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector5~0_combout\ = (!\U4|Flip_Flop2|Q~q\ & (((\U4|U1|U1|CurrentState.STATE_Data~q\ & !\U4|U1|EQUAL_7|TC~combout\)) # (!\U4|U1|U1|CurrentState.STATE_Start~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U1|CurrentState.STATE_Start~q\,
	datab => \U4|U1|U1|CurrentState.STATE_Data~q\,
	datac => \U4|Flip_Flop2|Q~q\,
	datad => \U4|U1|EQUAL_7|TC~combout\,
	combout => \U4|U1|U1|Selector5~0_combout\);

-- Location: LCCOMB_X46_Y38_N16
\U4|U1|U1|CurrentState.STATE_Data~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|CurrentState.STATE_Data~feeder_combout\ = \U4|U1|U1|Selector5~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U1|Selector5~0_combout\,
	combout => \U4|U1|U1|CurrentState.STATE_Data~feeder_combout\);

-- Location: FF_X46_Y38_N17
\U4|U1|U1|CurrentState.STATE_Data\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U1|U1|CurrentState.STATE_Data~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U1|CurrentState.STATE_Data~q\);

-- Location: LCCOMB_X46_Y38_N4
\U4|U1|U1|Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector3~0_combout\ = (\U4|Flip_Flop2|Q~q\ & (\U4|U1|U1|CurrentState.STATE_Data~q\ & ((\U4|U1|EQUAL_7|TC~combout\)))) # (!\U4|Flip_Flop2|Q~q\ & ((\U4|U1|U1|CurrentState.STATE_FinalTrama~q\) # ((\U4|U1|U1|CurrentState.STATE_Data~q\ & 
-- \U4|U1|EQUAL_7|TC~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Flip_Flop2|Q~q\,
	datab => \U4|U1|U1|CurrentState.STATE_Data~q\,
	datac => \U4|U1|U1|CurrentState.STATE_FinalTrama~q\,
	datad => \U4|U1|EQUAL_7|TC~combout\,
	combout => \U4|U1|U1|Selector3~0_combout\);

-- Location: FF_X46_Y38_N5
\U4|U1|U1|CurrentState.STATE_FinalTrama\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U1|U1|Selector3~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U1|CurrentState.STATE_FinalTrama~q\);

-- Location: LCCOMB_X46_Y38_N0
\U4|U1|U1|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector1~0_combout\ = (\U4|Flip_Flop2|Q~q\ & (\U4|U1|U1|CurrentState.STATE_FinalTrama~q\ & (\U4|U1|U1|GenerateNextState~0_combout\ & !\U4|U1|U2|U2|F0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Flip_Flop2|Q~q\,
	datab => \U4|U1|U1|CurrentState.STATE_FinalTrama~q\,
	datac => \U4|U1|U1|GenerateNextState~0_combout\,
	datad => \U4|U1|U2|U2|F0|Q~q\,
	combout => \U4|U1|U1|Selector1~0_combout\);

-- Location: LCCOMB_X46_Y38_N10
\U4|U1|U1|Selector1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U1|Selector1~1_combout\ = (\U4|U1|U1|Selector1~0_combout\) # ((!\U4|U2|CurrentState.STATE_NOTIFICATION~q\ & \U4|U1|U1|CurrentState.STATE_Done~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|U2|CurrentState.STATE_NOTIFICATION~q\,
	datac => \U4|U1|U1|CurrentState.STATE_Done~q\,
	datad => \U4|U1|U1|Selector1~0_combout\,
	combout => \U4|U1|U1|Selector1~1_combout\);

-- Location: FF_X46_Y38_N11
\U4|U1|U1|CurrentState.STATE_Done\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U1|U1|Selector1~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U1|CurrentState.STATE_Done~q\);

-- Location: LCCOMB_X46_Y38_N20
\U4|U2|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U2|Selector0~0_combout\ = (\U4|U1|U1|CurrentState.STATE_Done~q\) # (\U4|U2|CurrentState.STATE_RECIVE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U1|CurrentState.STATE_Done~q\,
	datad => \U4|U2|CurrentState.STATE_RECIVE~q\,
	combout => \U4|U2|Selector0~0_combout\);

-- Location: FF_X46_Y38_N21
\U4|U2|CurrentState.STATE_START\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U2|Selector0~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U2|CurrentState.STATE_START~q\);

-- Location: LCCOMB_X46_Y38_N24
\U4|U2|NextState.STATE_RECIVE~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U2|NextState.STATE_RECIVE~0_combout\ = (!\U4|U2|CurrentState.STATE_START~q\ & \U4|U1|U1|CurrentState.STATE_Done~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|U2|CurrentState.STATE_START~q\,
	datad => \U4|U1|U1|CurrentState.STATE_Done~q\,
	combout => \U4|U2|NextState.STATE_RECIVE~0_combout\);

-- Location: FF_X46_Y38_N25
\U4|U2|CurrentState.STATE_RECIVE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U4|U2|NextState.STATE_RECIVE~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U2|CurrentState.STATE_RECIVE~q\);

-- Location: CLKCTRL_G4
\U4|U2|CurrentState.STATE_RECIVE~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\);

-- Location: LCCOMB_X74_Y42_N6
\U4|U1|U3|U0|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U3|U0|Q~feeder_combout\ = \U3|Flip_Flop1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U3|Flip_Flop1|Q~q\,
	combout => \U4|U1|U3|U0|Q~feeder_combout\);

-- Location: FF_X74_Y42_N7
\U4|U1|U3|U0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U3|U0|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U0|Q~q\);

-- Location: LCCOMB_X74_Y42_N22
\U4|U1|U3|U1|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U3|U1|Q~feeder_combout\ = \U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U4|U1|U3|U1|Q~feeder_combout\);

-- Location: FF_X74_Y42_N23
\U4|U1|U3|U1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U3|U1|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U1|Q~q\);

-- Location: LCCOMB_X74_Y42_N16
\U4|U1|U3|U2|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U3|U2|Q~feeder_combout\ = \U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U1|Q~q\,
	combout => \U4|U1|U3|U2|Q~feeder_combout\);

-- Location: FF_X74_Y42_N17
\U4|U1|U3|U2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U3|U2|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U2|Q~q\);

-- Location: LCCOMB_X74_Y42_N12
\U4|U1|U3|U3|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U4|U1|U3|U3|Q~feeder_combout\ = \U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U2|Q~q\,
	combout => \U4|U1|U3|U3|Q~feeder_combout\);

-- Location: FF_X74_Y42_N13
\U4|U1|U3|U3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	d => \U4|U1|U3|U3|Q~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U3|Q~q\);

-- Location: FF_X74_Y42_N9
\U4|U1|U3|U4|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	asdata => \U4|U1|U3|U3|Q~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U4|Q~q\);

-- Location: FF_X74_Y42_N5
\U4|U1|U3|U5|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	asdata => \U4|U1|U3|U4|Q~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U5|Q~q\);

-- Location: FF_X74_Y42_N31
\U4|U1|U3|U6|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|Flip_Flop0|Q~clkctrl_outclk\,
	asdata => \U4|U1|U3|U5|Q~q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \U4|U1|U1|CurrentState.STATE_Data~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|U1|U3|U6|Q~q\);

-- Location: LCCOMB_X74_Y42_N2
\U5|clear_reg|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|clear_reg|Q~0_combout\ = (\U4|U1|U3|U6|Q~q\ & (\U4|U1|U3|U4|Q~q\ & \U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datac => \U4|U1|U3|U4|Q~q\,
	datad => \U4|U1|U3|U5|Q~q\,
	combout => \U5|clear_reg|Q~0_combout\);

-- Location: LCCOMB_X75_Y43_N16
\U5|clear_reg|Q~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|clear_reg|Q~1_combout\ = (\U5|clear_reg|Q~0_combout\ & ((!\U4|U1|U3|U3|Q~q\))) # (!\U5|clear_reg|Q~0_combout\ & (\U5|clear_reg|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|clear_reg|Q~0_combout\,
	datac => \U5|clear_reg|Q~q\,
	datad => \U4|U1|U3|U3|Q~q\,
	combout => \U5|clear_reg|Q~1_combout\);

-- Location: FF_X75_Y43_N17
\U5|clear_reg|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|clear_reg|Q~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|clear_reg|Q~q\);

-- Location: LCCOMB_X72_Y46_N26
\U5|circuit_gen:0:in_reg|u2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:in_reg|u2|Q~0_combout\ = !\U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U1|Q~q\,
	combout => \U5|circuit_gen:0:in_reg|u2|Q~0_combout\);

-- Location: LCCOMB_X74_Y42_N10
\U5|decoder|dout[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout\(0) = (!\U4|U1|U3|U6|Q~q\ & (!\U4|U1|U3|U4|Q~q\ & !\U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datac => \U4|U1|U3|U4|Q~q\,
	datad => \U4|U1|U3|U5|Q~q\,
	combout => \U5|decoder|dout\(0));

-- Location: FF_X72_Y46_N27
\U5|circuit_gen:0:in_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:0:in_reg|u2|Q~0_combout\,
	ena => \U5|decoder|dout\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:in_reg|u2|Q~q\);

-- Location: LCCOMB_X74_Y42_N0
\U5|decoder|dout[6]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout[6]~0_combout\ = (!\U4|U1|U3|U6|Q~q\ & (\U4|U1|U3|U4|Q~q\ & \U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datac => \U4|U1|U3|U4|Q~q\,
	datad => \U4|U1|U3|U5|Q~q\,
	combout => \U5|decoder|dout[6]~0_combout\);

-- Location: FF_X71_Y47_N11
\U5|circuit_gen:0:out_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:0:in_reg|u2|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:out_reg|u2|Q~q\);

-- Location: LCCOMB_X72_Y46_N0
\U5|circuit_gen:0:in_reg|u3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:in_reg|u3|Q~0_combout\ = !\U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U5|circuit_gen:0:in_reg|u3|Q~0_combout\);

-- Location: FF_X72_Y46_N1
\U5|circuit_gen:0:in_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:0:in_reg|u3|Q~0_combout\,
	ena => \U5|decoder|dout\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:in_reg|u3|Q~q\);

-- Location: FF_X71_Y47_N25
\U5|circuit_gen:0:out_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:0:in_reg|u3|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:out_reg|u3|Q~q\);

-- Location: LCCOMB_X72_Y46_N22
\U5|circuit_gen:0:in_reg|u0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:in_reg|u0|Q~0_combout\ = !\U4|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U3|Q~q\,
	combout => \U5|circuit_gen:0:in_reg|u0|Q~0_combout\);

-- Location: FF_X72_Y46_N23
\U5|circuit_gen:0:in_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:0:in_reg|u0|Q~0_combout\,
	ena => \U5|decoder|dout\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:in_reg|u0|Q~q\);

-- Location: FF_X71_Y47_N15
\U5|circuit_gen:0:out_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:0:in_reg|u0|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:out_reg|u0|Q~q\);

-- Location: LCCOMB_X72_Y46_N12
\U5|circuit_gen:0:in_reg|u1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:in_reg|u1|Q~0_combout\ = !\U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U2|Q~q\,
	combout => \U5|circuit_gen:0:in_reg|u1|Q~0_combout\);

-- Location: FF_X72_Y46_N13
\U5|circuit_gen:0:in_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:0:in_reg|u1|Q~0_combout\,
	ena => \U5|decoder|dout\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:in_reg|u1|Q~q\);

-- Location: FF_X71_Y47_N29
\U5|circuit_gen:0:out_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:0:in_reg|u1|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:0:out_reg|u1|Q~q\);

-- Location: LCCOMB_X71_Y47_N0
\U5|circuit_gen:0:hex_digit|Ndout[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[0]~0_combout\ = (\U5|circuit_gen:0:out_reg|u3|Q~q\ & (\U5|circuit_gen:0:out_reg|u1|Q~q\ & (\U5|circuit_gen:0:out_reg|u2|Q~q\ $ (\U5|circuit_gen:0:out_reg|u0|Q~q\)))) # (!\U5|circuit_gen:0:out_reg|u3|Q~q\ & 
-- (!\U5|circuit_gen:0:out_reg|u2|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[0]~0_combout\);

-- Location: LCCOMB_X71_Y47_N18
\U5|circuit_gen:0:hex_digit|Ndout[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[0]~1_combout\ = (\U5|circuit_gen:0:hex_digit|Ndout[0]~0_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:0:hex_digit|Ndout[0]~0_combout\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[0]~1_combout\);

-- Location: LCCOMB_X71_Y47_N20
\U5|circuit_gen:0:hex_digit|Ndout[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[1]~2_combout\ = (\U5|circuit_gen:0:out_reg|u2|Q~q\ & (!\U5|circuit_gen:0:out_reg|u3|Q~q\ & (!\U5|circuit_gen:0:out_reg|u0|Q~q\ & !\U5|circuit_gen:0:out_reg|u1|Q~q\))) # (!\U5|circuit_gen:0:out_reg|u2|Q~q\ & 
-- ((\U5|circuit_gen:0:out_reg|u0|Q~q\ $ (\U5|circuit_gen:0:out_reg|u1|Q~q\)) # (!\U5|circuit_gen:0:out_reg|u3|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[1]~2_combout\);

-- Location: LCCOMB_X71_Y47_N22
\U5|circuit_gen:0:hex_digit|Ndout[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[1]~3_combout\ = (\U5|circuit_gen:0:hex_digit|Ndout[1]~2_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:0:hex_digit|Ndout[1]~2_combout\,
	datac => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[1]~3_combout\);

-- Location: LCCOMB_X71_Y47_N16
\U5|circuit_gen:0:hex_digit|Ndout[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[2]~4_combout\ = (\U5|circuit_gen:0:out_reg|u1|Q~q\ & ((\U5|circuit_gen:0:out_reg|u2|Q~q\) # ((\U5|circuit_gen:0:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:0:out_reg|u1|Q~q\ & ((\U5|circuit_gen:0:out_reg|u0|Q~q\ & 
-- (!\U5|circuit_gen:0:out_reg|u2|Q~q\)) # (!\U5|circuit_gen:0:out_reg|u0|Q~q\ & ((\U5|circuit_gen:0:out_reg|u3|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[2]~4_combout\);

-- Location: LCCOMB_X71_Y47_N26
\U5|circuit_gen:0:hex_digit|Ndout[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[2]~5_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:0:hex_digit|Ndout[2]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:0:hex_digit|Ndout[2]~4_combout\,
	datac => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[2]~5_combout\);

-- Location: LCCOMB_X71_Y47_N24
\U5|circuit_gen:0:hex_digit|Ndout[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[3]~6_combout\ = (\U5|circuit_gen:0:out_reg|u1|Q~q\ & (\U5|circuit_gen:0:out_reg|u0|Q~q\ $ (((\U5|circuit_gen:0:out_reg|u2|Q~q\))))) # (!\U5|circuit_gen:0:out_reg|u1|Q~q\ & ((\U5|circuit_gen:0:out_reg|u2|Q~q\ & 
-- ((!\U5|circuit_gen:0:out_reg|u3|Q~q\))) # (!\U5|circuit_gen:0:out_reg|u2|Q~q\ & (!\U5|circuit_gen:0:out_reg|u0|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011110011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[3]~6_combout\);

-- Location: LCCOMB_X71_Y47_N12
\U5|circuit_gen:0:hex_digit|Ndout[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[3]~7_combout\ = (\U5|circuit_gen:0:hex_digit|Ndout[3]~6_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|clear_reg|Q~q\,
	datac => \U5|circuit_gen:0:hex_digit|Ndout[3]~6_combout\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[3]~7_combout\);

-- Location: LCCOMB_X71_Y47_N10
\U5|circuit_gen:0:hex_digit|Ndout[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[4]~8_combout\ = (\U5|circuit_gen:0:out_reg|u1|Q~q\ & ((\U5|circuit_gen:0:out_reg|u2|Q~q\ & (!\U5|circuit_gen:0:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:0:out_reg|u2|Q~q\ & ((\U5|circuit_gen:0:out_reg|u3|Q~q\))))) # 
-- (!\U5|circuit_gen:0:out_reg|u1|Q~q\ & (((!\U5|circuit_gen:0:out_reg|u3|Q~q\)) # (!\U5|circuit_gen:0:out_reg|u0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[4]~8_combout\);

-- Location: LCCOMB_X71_Y47_N6
\U5|circuit_gen:0:hex_digit|Ndout[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[4]~9_combout\ = (\U5|circuit_gen:0:hex_digit|Ndout[4]~8_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:0:hex_digit|Ndout[4]~8_combout\,
	datac => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[4]~9_combout\);

-- Location: LCCOMB_X71_Y47_N28
\U5|circuit_gen:0:hex_digit|Ndout[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[5]~10_combout\ = (\U5|circuit_gen:0:out_reg|u0|Q~q\ & (!\U5|circuit_gen:0:out_reg|u1|Q~q\ & ((\U5|circuit_gen:0:out_reg|u2|Q~q\) # (!\U5|circuit_gen:0:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:0:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:0:out_reg|u3|Q~q\ & ((\U5|circuit_gen:0:out_reg|u2|Q~q\) # (!\U5|circuit_gen:0:out_reg|u1|Q~q\))) # (!\U5|circuit_gen:0:out_reg|u3|Q~q\ & ((!\U5|circuit_gen:0:out_reg|u2|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111000010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[5]~10_combout\);

-- Location: LCCOMB_X71_Y47_N8
\U5|circuit_gen:0:hex_digit|Ndout[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[5]~11_combout\ = (\U5|circuit_gen:0:hex_digit|Ndout[5]~10_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:0:hex_digit|Ndout[5]~10_combout\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[5]~11_combout\);

-- Location: LCCOMB_X71_Y47_N14
\U5|circuit_gen:0:hex_digit|Ndout[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[6]~12_combout\ = (\U5|circuit_gen:0:out_reg|u2|Q~q\ & (\U5|circuit_gen:0:out_reg|u3|Q~q\ $ (((\U5|circuit_gen:0:out_reg|u1|Q~q\))))) # (!\U5|circuit_gen:0:out_reg|u2|Q~q\ & (\U5|circuit_gen:0:out_reg|u3|Q~q\ & 
-- ((\U5|circuit_gen:0:out_reg|u0|Q~q\) # (\U5|circuit_gen:0:out_reg|u1|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:0:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:0:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:0:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:0:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[6]~12_combout\);

-- Location: LCCOMB_X71_Y47_N2
\U5|circuit_gen:0:hex_digit|Ndout[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:0:hex_digit|Ndout[6]~13_combout\ = (!\U5|circuit_gen:0:hex_digit|Ndout[6]~12_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|clear_reg|Q~q\,
	datac => \U5|circuit_gen:0:hex_digit|Ndout[6]~12_combout\,
	combout => \U5|circuit_gen:0:hex_digit|Ndout[6]~13_combout\);

-- Location: LCCOMB_X72_Y43_N2
\U5|circuit_gen:1:in_reg|u2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:in_reg|u2|Q~0_combout\ = !\U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U1|Q~q\,
	combout => \U5|circuit_gen:1:in_reg|u2|Q~0_combout\);

-- Location: LCCOMB_X74_Y42_N26
\U5|decoder|dout[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout[1]~1_combout\ = (\U4|U1|U3|U6|Q~q\ & (!\U4|U1|U3|U4|Q~q\ & !\U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datac => \U4|U1|U3|U4|Q~q\,
	datad => \U4|U1|U3|U5|Q~q\,
	combout => \U5|decoder|dout[1]~1_combout\);

-- Location: FF_X72_Y43_N3
\U5|circuit_gen:1:in_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:1:in_reg|u2|Q~0_combout\,
	ena => \U5|decoder|dout[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:in_reg|u2|Q~q\);

-- Location: FF_X72_Y43_N11
\U5|circuit_gen:1:out_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:1:in_reg|u2|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:out_reg|u2|Q~q\);

-- Location: LCCOMB_X72_Y43_N22
\U5|circuit_gen:1:in_reg|u3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:in_reg|u3|Q~0_combout\ = !\U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U5|circuit_gen:1:in_reg|u3|Q~0_combout\);

-- Location: FF_X72_Y43_N23
\U5|circuit_gen:1:in_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:1:in_reg|u3|Q~0_combout\,
	ena => \U5|decoder|dout[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:in_reg|u3|Q~q\);

-- Location: FF_X72_Y43_N13
\U5|circuit_gen:1:out_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:1:in_reg|u3|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:out_reg|u3|Q~q\);

-- Location: LCCOMB_X72_Y43_N20
\U5|circuit_gen:1:in_reg|u1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:in_reg|u1|Q~0_combout\ = !\U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U2|Q~q\,
	combout => \U5|circuit_gen:1:in_reg|u1|Q~0_combout\);

-- Location: FF_X72_Y43_N21
\U5|circuit_gen:1:in_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:1:in_reg|u1|Q~0_combout\,
	ena => \U5|decoder|dout[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:in_reg|u1|Q~q\);

-- Location: FF_X72_Y43_N19
\U5|circuit_gen:1:out_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:1:in_reg|u1|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:out_reg|u1|Q~q\);

-- Location: LCCOMB_X72_Y43_N6
\U5|circuit_gen:1:in_reg|u0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:in_reg|u0|Q~0_combout\ = !\U4|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U3|Q~q\,
	combout => \U5|circuit_gen:1:in_reg|u0|Q~0_combout\);

-- Location: FF_X72_Y43_N7
\U5|circuit_gen:1:in_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:1:in_reg|u0|Q~0_combout\,
	ena => \U5|decoder|dout[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:in_reg|u0|Q~q\);

-- Location: FF_X72_Y43_N1
\U5|circuit_gen:1:out_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:1:in_reg|u0|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:1:out_reg|u0|Q~q\);

-- Location: LCCOMB_X72_Y43_N28
\U5|circuit_gen:1:hex_digit|Ndout[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[0]~0_combout\ = (\U5|circuit_gen:1:out_reg|u3|Q~q\ & (\U5|circuit_gen:1:out_reg|u1|Q~q\ & (\U5|circuit_gen:1:out_reg|u2|Q~q\ $ (\U5|circuit_gen:1:out_reg|u0|Q~q\)))) # (!\U5|circuit_gen:1:out_reg|u3|Q~q\ & 
-- (!\U5|circuit_gen:1:out_reg|u2|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[0]~0_combout\);

-- Location: LCCOMB_X72_Y43_N14
\U5|circuit_gen:1:hex_digit|Ndout[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[0]~1_combout\ = (\U5|circuit_gen:1:hex_digit|Ndout[0]~0_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:1:hex_digit|Ndout[0]~0_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[0]~1_combout\);

-- Location: LCCOMB_X72_Y43_N4
\U5|circuit_gen:1:hex_digit|Ndout[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[1]~2_combout\ = (\U5|circuit_gen:1:out_reg|u2|Q~q\ & (!\U5|circuit_gen:1:out_reg|u3|Q~q\ & (!\U5|circuit_gen:1:out_reg|u1|Q~q\ & !\U5|circuit_gen:1:out_reg|u0|Q~q\))) # (!\U5|circuit_gen:1:out_reg|u2|Q~q\ & 
-- ((\U5|circuit_gen:1:out_reg|u1|Q~q\ $ (\U5|circuit_gen:1:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:1:out_reg|u3|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[1]~2_combout\);

-- Location: LCCOMB_X72_Y43_N26
\U5|circuit_gen:1:hex_digit|Ndout[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[1]~3_combout\ = (\U5|circuit_gen:1:hex_digit|Ndout[1]~2_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:hex_digit|Ndout[1]~2_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[1]~3_combout\);

-- Location: LCCOMB_X72_Y43_N16
\U5|circuit_gen:1:hex_digit|Ndout[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[2]~4_combout\ = (\U5|circuit_gen:1:out_reg|u1|Q~q\ & ((\U5|circuit_gen:1:out_reg|u2|Q~q\) # ((\U5|circuit_gen:1:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:1:out_reg|u1|Q~q\ & ((\U5|circuit_gen:1:out_reg|u0|Q~q\ & 
-- (!\U5|circuit_gen:1:out_reg|u2|Q~q\)) # (!\U5|circuit_gen:1:out_reg|u0|Q~q\ & ((\U5|circuit_gen:1:out_reg|u3|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[2]~4_combout\);

-- Location: LCCOMB_X71_Y47_N4
\U5|circuit_gen:1:hex_digit|Ndout[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[2]~5_combout\ = (!\U5|circuit_gen:1:hex_digit|Ndout[2]~4_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:1:hex_digit|Ndout[2]~4_combout\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[2]~5_combout\);

-- Location: LCCOMB_X72_Y43_N12
\U5|circuit_gen:1:hex_digit|Ndout[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[3]~6_combout\ = (\U5|circuit_gen:1:out_reg|u2|Q~q\ & ((\U5|circuit_gen:1:out_reg|u1|Q~q\ & (!\U5|circuit_gen:1:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:1:out_reg|u1|Q~q\ & ((!\U5|circuit_gen:1:out_reg|u3|Q~q\))))) # 
-- (!\U5|circuit_gen:1:out_reg|u2|Q~q\ & (\U5|circuit_gen:1:out_reg|u0|Q~q\ $ (((!\U5|circuit_gen:1:out_reg|u1|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[3]~6_combout\);

-- Location: LCCOMB_X72_Y43_N24
\U5|circuit_gen:1:hex_digit|Ndout[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[3]~7_combout\ = (\U5|circuit_gen:1:hex_digit|Ndout[3]~6_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:hex_digit|Ndout[3]~6_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[3]~7_combout\);

-- Location: LCCOMB_X72_Y43_N10
\U5|circuit_gen:1:hex_digit|Ndout[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[4]~8_combout\ = (\U5|circuit_gen:1:out_reg|u1|Q~q\ & ((\U5|circuit_gen:1:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:1:out_reg|u0|Q~q\))) # (!\U5|circuit_gen:1:out_reg|u2|Q~q\ & (\U5|circuit_gen:1:out_reg|u3|Q~q\)))) # 
-- (!\U5|circuit_gen:1:out_reg|u1|Q~q\ & (((!\U5|circuit_gen:1:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:1:out_reg|u3|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[4]~8_combout\);

-- Location: LCCOMB_X72_Y43_N8
\U5|circuit_gen:1:hex_digit|Ndout[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[4]~9_combout\ = (\U5|circuit_gen:1:hex_digit|Ndout[4]~8_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:hex_digit|Ndout[4]~8_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[4]~9_combout\);

-- Location: LCCOMB_X72_Y43_N18
\U5|circuit_gen:1:hex_digit|Ndout[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[5]~10_combout\ = (\U5|circuit_gen:1:out_reg|u0|Q~q\ & (!\U5|circuit_gen:1:out_reg|u1|Q~q\ & ((\U5|circuit_gen:1:out_reg|u2|Q~q\) # (!\U5|circuit_gen:1:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:1:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:1:out_reg|u2|Q~q\ & ((\U5|circuit_gen:1:out_reg|u3|Q~q\))) # (!\U5|circuit_gen:1:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:1:out_reg|u3|Q~q\) # (!\U5|circuit_gen:1:out_reg|u1|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101100011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[5]~10_combout\);

-- Location: LCCOMB_X71_Y47_N30
\U5|circuit_gen:1:hex_digit|Ndout[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[5]~11_combout\ = (\U5|circuit_gen:1:hex_digit|Ndout[5]~10_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:1:hex_digit|Ndout[5]~10_combout\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[5]~11_combout\);

-- Location: LCCOMB_X72_Y43_N0
\U5|circuit_gen:1:hex_digit|Ndout[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[6]~12_combout\ = (\U5|circuit_gen:1:out_reg|u2|Q~q\ & (\U5|circuit_gen:1:out_reg|u3|Q~q\ $ (((\U5|circuit_gen:1:out_reg|u1|Q~q\))))) # (!\U5|circuit_gen:1:out_reg|u2|Q~q\ & (\U5|circuit_gen:1:out_reg|u3|Q~q\ & 
-- ((\U5|circuit_gen:1:out_reg|u0|Q~q\) # (\U5|circuit_gen:1:out_reg|u1|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:1:out_reg|u2|Q~q\,
	datab => \U5|circuit_gen:1:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:1:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:1:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[6]~12_combout\);

-- Location: LCCOMB_X72_Y43_N30
\U5|circuit_gen:1:hex_digit|Ndout[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:1:hex_digit|Ndout[6]~13_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:1:hex_digit|Ndout[6]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:1:hex_digit|Ndout[6]~12_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:1:hex_digit|Ndout[6]~13_combout\);

-- Location: LCCOMB_X74_Y46_N4
\U5|circuit_gen:2:in_reg|u0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:in_reg|u0|Q~0_combout\ = !\U4|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U3|Q~q\,
	combout => \U5|circuit_gen:2:in_reg|u0|Q~0_combout\);

-- Location: LCCOMB_X74_Y42_N18
\U5|decoder|dout[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout[2]~2_combout\ = (!\U4|U1|U3|U6|Q~q\ & (!\U4|U1|U3|U4|Q~q\ & \U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datac => \U4|U1|U3|U4|Q~q\,
	datad => \U4|U1|U3|U5|Q~q\,
	combout => \U5|decoder|dout[2]~2_combout\);

-- Location: FF_X74_Y46_N5
\U5|circuit_gen:2:in_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:2:in_reg|u0|Q~0_combout\,
	ena => \U5|decoder|dout[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:in_reg|u0|Q~q\);

-- Location: FF_X74_Y46_N1
\U5|circuit_gen:2:out_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:2:in_reg|u0|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:out_reg|u0|Q~q\);

-- Location: LCCOMB_X72_Y46_N8
\U5|circuit_gen:2:in_reg|u3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:in_reg|u3|Q~0_combout\ = !\U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U5|circuit_gen:2:in_reg|u3|Q~0_combout\);

-- Location: FF_X72_Y46_N9
\U5|circuit_gen:2:in_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:2:in_reg|u3|Q~0_combout\,
	ena => \U5|decoder|dout[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:in_reg|u3|Q~q\);

-- Location: FF_X74_Y46_N31
\U5|circuit_gen:2:out_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:2:in_reg|u3|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:out_reg|u3|Q~q\);

-- Location: LCCOMB_X72_Y46_N10
\U5|circuit_gen:2:in_reg|u2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:in_reg|u2|Q~0_combout\ = !\U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U1|Q~q\,
	combout => \U5|circuit_gen:2:in_reg|u2|Q~0_combout\);

-- Location: FF_X72_Y46_N11
\U5|circuit_gen:2:in_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:2:in_reg|u2|Q~0_combout\,
	ena => \U5|decoder|dout[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:in_reg|u2|Q~q\);

-- Location: FF_X74_Y46_N27
\U5|circuit_gen:2:out_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:2:in_reg|u2|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:out_reg|u2|Q~q\);

-- Location: LCCOMB_X74_Y46_N14
\U5|circuit_gen:2:in_reg|u1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:in_reg|u1|Q~0_combout\ = !\U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U2|Q~q\,
	combout => \U5|circuit_gen:2:in_reg|u1|Q~0_combout\);

-- Location: FF_X74_Y46_N15
\U5|circuit_gen:2:in_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:2:in_reg|u1|Q~0_combout\,
	ena => \U5|decoder|dout[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:in_reg|u1|Q~q\);

-- Location: FF_X74_Y46_N9
\U5|circuit_gen:2:out_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:2:in_reg|u1|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:2:out_reg|u1|Q~q\);

-- Location: LCCOMB_X74_Y46_N24
\U5|circuit_gen:2:hex_digit|Ndout[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[0]~0_combout\ = (\U5|circuit_gen:2:out_reg|u3|Q~q\ & (\U5|circuit_gen:2:out_reg|u1|Q~q\ & (\U5|circuit_gen:2:out_reg|u0|Q~q\ $ (\U5|circuit_gen:2:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:2:out_reg|u3|Q~q\ & 
-- (((!\U5|circuit_gen:2:out_reg|u2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[0]~0_combout\);

-- Location: LCCOMB_X74_Y46_N20
\U5|circuit_gen:2:hex_digit|Ndout[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[0]~1_combout\ = (\U5|circuit_gen:2:hex_digit|Ndout[0]~0_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:2:hex_digit|Ndout[0]~0_combout\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[0]~1_combout\);

-- Location: LCCOMB_X74_Y46_N2
\U5|circuit_gen:2:hex_digit|Ndout[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[1]~2_combout\ = (\U5|circuit_gen:2:out_reg|u0|Q~q\ & (!\U5|circuit_gen:2:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:2:out_reg|u1|Q~q\) # (!\U5|circuit_gen:2:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:2:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:2:out_reg|u1|Q~q\ & ((!\U5|circuit_gen:2:out_reg|u2|Q~q\))) # (!\U5|circuit_gen:2:out_reg|u1|Q~q\ & (!\U5|circuit_gen:2:out_reg|u3|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[1]~2_combout\);

-- Location: LCCOMB_X74_Y46_N22
\U5|circuit_gen:2:hex_digit|Ndout[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[1]~3_combout\ = (\U5|circuit_gen:2:hex_digit|Ndout[1]~2_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:2:hex_digit|Ndout[1]~2_combout\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[1]~3_combout\);

-- Location: LCCOMB_X74_Y46_N10
\U5|circuit_gen:2:hex_digit|Ndout[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[2]~4_combout\ = (\U5|circuit_gen:2:out_reg|u1|Q~q\ & (((\U5|circuit_gen:2:out_reg|u3|Q~q\) # (\U5|circuit_gen:2:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:2:out_reg|u1|Q~q\ & ((\U5|circuit_gen:2:out_reg|u0|Q~q\ & 
-- ((!\U5|circuit_gen:2:out_reg|u2|Q~q\))) # (!\U5|circuit_gen:2:out_reg|u0|Q~q\ & (\U5|circuit_gen:2:out_reg|u3|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[2]~4_combout\);

-- Location: LCCOMB_X74_Y46_N12
\U5|circuit_gen:2:hex_digit|Ndout[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[2]~5_combout\ = (!\U5|circuit_gen:2:hex_digit|Ndout[2]~4_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:2:hex_digit|Ndout[2]~4_combout\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[2]~5_combout\);

-- Location: LCCOMB_X74_Y46_N30
\U5|circuit_gen:2:hex_digit|Ndout[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[3]~6_combout\ = (\U5|circuit_gen:2:out_reg|u1|Q~q\ & (\U5|circuit_gen:2:out_reg|u2|Q~q\ $ (((\U5|circuit_gen:2:out_reg|u0|Q~q\))))) # (!\U5|circuit_gen:2:out_reg|u1|Q~q\ & ((\U5|circuit_gen:2:out_reg|u2|Q~q\ & 
-- (!\U5|circuit_gen:2:out_reg|u3|Q~q\)) # (!\U5|circuit_gen:2:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:2:out_reg|u0|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011010011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[3]~6_combout\);

-- Location: LCCOMB_X74_Y46_N16
\U5|circuit_gen:2:hex_digit|Ndout[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[3]~7_combout\ = (\U5|circuit_gen:2:hex_digit|Ndout[3]~6_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:hex_digit|Ndout[3]~6_combout\,
	datac => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[3]~7_combout\);

-- Location: LCCOMB_X74_Y46_N26
\U5|circuit_gen:2:hex_digit|Ndout[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[4]~8_combout\ = (\U5|circuit_gen:2:out_reg|u1|Q~q\ & ((\U5|circuit_gen:2:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:2:out_reg|u0|Q~q\))) # (!\U5|circuit_gen:2:out_reg|u2|Q~q\ & (\U5|circuit_gen:2:out_reg|u3|Q~q\)))) # 
-- (!\U5|circuit_gen:2:out_reg|u1|Q~q\ & (((!\U5|circuit_gen:2:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:2:out_reg|u3|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[4]~8_combout\);

-- Location: LCCOMB_X74_Y46_N6
\U5|circuit_gen:2:hex_digit|Ndout[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[4]~9_combout\ = (\U5|circuit_gen:2:hex_digit|Ndout[4]~8_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:2:hex_digit|Ndout[4]~8_combout\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[4]~9_combout\);

-- Location: LCCOMB_X74_Y46_N8
\U5|circuit_gen:2:hex_digit|Ndout[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[5]~10_combout\ = (\U5|circuit_gen:2:out_reg|u0|Q~q\ & (!\U5|circuit_gen:2:out_reg|u1|Q~q\ & ((\U5|circuit_gen:2:out_reg|u2|Q~q\) # (!\U5|circuit_gen:2:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:2:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:2:out_reg|u2|Q~q\ & ((\U5|circuit_gen:2:out_reg|u3|Q~q\))) # (!\U5|circuit_gen:2:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:2:out_reg|u3|Q~q\) # (!\U5|circuit_gen:2:out_reg|u1|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110100011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[5]~10_combout\);

-- Location: LCCOMB_X74_Y46_N18
\U5|circuit_gen:2:hex_digit|Ndout[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[5]~11_combout\ = (\U5|circuit_gen:2:hex_digit|Ndout[5]~10_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:2:hex_digit|Ndout[5]~10_combout\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[5]~11_combout\);

-- Location: LCCOMB_X74_Y46_N0
\U5|circuit_gen:2:hex_digit|Ndout[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[6]~12_combout\ = (\U5|circuit_gen:2:out_reg|u1|Q~q\ & (\U5|circuit_gen:2:out_reg|u3|Q~q\ $ (((\U5|circuit_gen:2:out_reg|u2|Q~q\))))) # (!\U5|circuit_gen:2:out_reg|u1|Q~q\ & (\U5|circuit_gen:2:out_reg|u3|Q~q\ & 
-- ((\U5|circuit_gen:2:out_reg|u0|Q~q\) # (\U5|circuit_gen:2:out_reg|u2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:2:out_reg|u1|Q~q\,
	datab => \U5|circuit_gen:2:out_reg|u3|Q~q\,
	datac => \U5|circuit_gen:2:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:2:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[6]~12_combout\);

-- Location: LCCOMB_X74_Y46_N28
\U5|circuit_gen:2:hex_digit|Ndout[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:2:hex_digit|Ndout[6]~13_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:2:hex_digit|Ndout[6]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:2:hex_digit|Ndout[6]~12_combout\,
	datac => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:2:hex_digit|Ndout[6]~13_combout\);

-- Location: LCCOMB_X74_Y40_N10
\U5|circuit_gen:3:in_reg|u0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:in_reg|u0|Q~0_combout\ = !\U4|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U3|Q~q\,
	combout => \U5|circuit_gen:3:in_reg|u0|Q~0_combout\);

-- Location: LCCOMB_X74_Y42_N8
\U5|decoder|dout[3]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout[3]~3_combout\ = (\U4|U1|U3|U6|Q~q\ & (!\U4|U1|U3|U4|Q~q\ & \U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datac => \U4|U1|U3|U4|Q~q\,
	datad => \U4|U1|U3|U5|Q~q\,
	combout => \U5|decoder|dout[3]~3_combout\);

-- Location: FF_X74_Y40_N11
\U5|circuit_gen:3:in_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:3:in_reg|u0|Q~0_combout\,
	ena => \U5|decoder|dout[3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:in_reg|u0|Q~q\);

-- Location: FF_X74_Y40_N3
\U5|circuit_gen:3:out_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:3:in_reg|u0|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:out_reg|u0|Q~q\);

-- Location: LCCOMB_X74_Y40_N4
\U5|circuit_gen:3:in_reg|u2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:in_reg|u2|Q~0_combout\ = !\U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U1|Q~q\,
	combout => \U5|circuit_gen:3:in_reg|u2|Q~0_combout\);

-- Location: FF_X74_Y40_N5
\U5|circuit_gen:3:in_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:3:in_reg|u2|Q~0_combout\,
	ena => \U5|decoder|dout[3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:in_reg|u2|Q~q\);

-- Location: FF_X74_Y40_N13
\U5|circuit_gen:3:out_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:3:in_reg|u2|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:out_reg|u2|Q~q\);

-- Location: LCCOMB_X74_Y40_N22
\U5|circuit_gen:3:in_reg|u3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:in_reg|u3|Q~0_combout\ = !\U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U5|circuit_gen:3:in_reg|u3|Q~0_combout\);

-- Location: FF_X74_Y40_N23
\U5|circuit_gen:3:in_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:3:in_reg|u3|Q~0_combout\,
	ena => \U5|decoder|dout[3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:in_reg|u3|Q~q\);

-- Location: FF_X74_Y40_N17
\U5|circuit_gen:3:out_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:3:in_reg|u3|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:out_reg|u3|Q~q\);

-- Location: LCCOMB_X74_Y40_N26
\U5|circuit_gen:3:in_reg|u1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:in_reg|u1|Q~0_combout\ = !\U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U2|Q~q\,
	combout => \U5|circuit_gen:3:in_reg|u1|Q~0_combout\);

-- Location: FF_X74_Y40_N27
\U5|circuit_gen:3:in_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:3:in_reg|u1|Q~0_combout\,
	ena => \U5|decoder|dout[3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:in_reg|u1|Q~q\);

-- Location: FF_X74_Y40_N19
\U5|circuit_gen:3:out_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:3:in_reg|u1|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:3:out_reg|u1|Q~q\);

-- Location: LCCOMB_X74_Y40_N28
\U5|circuit_gen:3:hex_digit|Ndout[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[0]~0_combout\ = (\U5|circuit_gen:3:out_reg|u3|Q~q\ & (\U5|circuit_gen:3:out_reg|u1|Q~q\ & (\U5|circuit_gen:3:out_reg|u0|Q~q\ $ (\U5|circuit_gen:3:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:3:out_reg|u3|Q~q\ & 
-- (((!\U5|circuit_gen:3:out_reg|u2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[0]~0_combout\);

-- Location: LCCOMB_X74_Y40_N30
\U5|circuit_gen:3:hex_digit|Ndout[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[0]~1_combout\ = (\U5|circuit_gen:3:hex_digit|Ndout[0]~0_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:3:hex_digit|Ndout[0]~0_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[0]~1_combout\);

-- Location: LCCOMB_X74_Y40_N24
\U5|circuit_gen:3:hex_digit|Ndout[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[1]~2_combout\ = (\U5|circuit_gen:3:out_reg|u0|Q~q\ & (!\U5|circuit_gen:3:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:3:out_reg|u1|Q~q\) # (!\U5|circuit_gen:3:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:3:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:3:out_reg|u1|Q~q\ & (!\U5|circuit_gen:3:out_reg|u2|Q~q\)) # (!\U5|circuit_gen:3:out_reg|u1|Q~q\ & ((!\U5|circuit_gen:3:out_reg|u3|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[1]~2_combout\);

-- Location: LCCOMB_X74_Y40_N8
\U5|circuit_gen:3:hex_digit|Ndout[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[1]~3_combout\ = (\U5|circuit_gen:3:hex_digit|Ndout[1]~2_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:3:hex_digit|Ndout[1]~2_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[1]~3_combout\);

-- Location: LCCOMB_X74_Y40_N14
\U5|circuit_gen:3:hex_digit|Ndout[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[2]~4_combout\ = (\U5|circuit_gen:3:out_reg|u1|Q~q\ & (((\U5|circuit_gen:3:out_reg|u2|Q~q\) # (\U5|circuit_gen:3:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:3:out_reg|u1|Q~q\ & ((\U5|circuit_gen:3:out_reg|u0|Q~q\ & 
-- (!\U5|circuit_gen:3:out_reg|u2|Q~q\)) # (!\U5|circuit_gen:3:out_reg|u0|Q~q\ & ((\U5|circuit_gen:3:out_reg|u3|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[2]~4_combout\);

-- Location: LCCOMB_X74_Y40_N20
\U5|circuit_gen:3:hex_digit|Ndout[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[2]~5_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:3:hex_digit|Ndout[2]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:hex_digit|Ndout[2]~4_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[2]~5_combout\);

-- Location: LCCOMB_X74_Y40_N16
\U5|circuit_gen:3:hex_digit|Ndout[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[3]~6_combout\ = (\U5|circuit_gen:3:out_reg|u2|Q~q\ & ((\U5|circuit_gen:3:out_reg|u1|Q~q\ & (!\U5|circuit_gen:3:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:3:out_reg|u1|Q~q\ & ((!\U5|circuit_gen:3:out_reg|u3|Q~q\))))) # 
-- (!\U5|circuit_gen:3:out_reg|u2|Q~q\ & (\U5|circuit_gen:3:out_reg|u0|Q~q\ $ (((!\U5|circuit_gen:3:out_reg|u1|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[3]~6_combout\);

-- Location: LCCOMB_X74_Y44_N16
\U5|circuit_gen:3:hex_digit|Ndout[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[3]~7_combout\ = (\U5|circuit_gen:3:hex_digit|Ndout[3]~6_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:3:hex_digit|Ndout[3]~6_combout\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[3]~7_combout\);

-- Location: LCCOMB_X74_Y40_N12
\U5|circuit_gen:3:hex_digit|Ndout[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[4]~8_combout\ = (\U5|circuit_gen:3:out_reg|u1|Q~q\ & ((\U5|circuit_gen:3:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:3:out_reg|u0|Q~q\))) # (!\U5|circuit_gen:3:out_reg|u2|Q~q\ & (\U5|circuit_gen:3:out_reg|u3|Q~q\)))) # 
-- (!\U5|circuit_gen:3:out_reg|u1|Q~q\ & (((!\U5|circuit_gen:3:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:3:out_reg|u3|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[4]~8_combout\);

-- Location: LCCOMB_X74_Y40_N6
\U5|circuit_gen:3:hex_digit|Ndout[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[4]~9_combout\ = (\U5|circuit_gen:3:hex_digit|Ndout[4]~8_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:hex_digit|Ndout[4]~8_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[4]~9_combout\);

-- Location: LCCOMB_X74_Y40_N18
\U5|circuit_gen:3:hex_digit|Ndout[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[5]~10_combout\ = (\U5|circuit_gen:3:out_reg|u0|Q~q\ & (!\U5|circuit_gen:3:out_reg|u1|Q~q\ & ((\U5|circuit_gen:3:out_reg|u2|Q~q\) # (!\U5|circuit_gen:3:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:3:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:3:out_reg|u3|Q~q\ & ((\U5|circuit_gen:3:out_reg|u2|Q~q\) # (!\U5|circuit_gen:3:out_reg|u1|Q~q\))) # (!\U5|circuit_gen:3:out_reg|u3|Q~q\ & (!\U5|circuit_gen:3:out_reg|u2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110110011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[5]~10_combout\);

-- Location: LCCOMB_X74_Y40_N0
\U5|circuit_gen:3:hex_digit|Ndout[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[5]~11_combout\ = (\U5|circuit_gen:3:hex_digit|Ndout[5]~10_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:3:hex_digit|Ndout[5]~10_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[5]~11_combout\);

-- Location: LCCOMB_X74_Y40_N2
\U5|circuit_gen:3:hex_digit|Ndout[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[6]~12_combout\ = (\U5|circuit_gen:3:out_reg|u2|Q~q\ & (\U5|circuit_gen:3:out_reg|u3|Q~q\ $ (((\U5|circuit_gen:3:out_reg|u1|Q~q\))))) # (!\U5|circuit_gen:3:out_reg|u2|Q~q\ & (\U5|circuit_gen:3:out_reg|u3|Q~q\ & 
-- ((\U5|circuit_gen:3:out_reg|u0|Q~q\) # (\U5|circuit_gen:3:out_reg|u1|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:3:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:3:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:3:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:3:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[6]~12_combout\);

-- Location: LCCOMB_X74_Y44_N10
\U5|circuit_gen:3:hex_digit|Ndout[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:3:hex_digit|Ndout[6]~13_combout\ = (!\U5|circuit_gen:3:hex_digit|Ndout[6]~12_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|clear_reg|Q~q\,
	datad => \U5|circuit_gen:3:hex_digit|Ndout[6]~12_combout\,
	combout => \U5|circuit_gen:3:hex_digit|Ndout[6]~13_combout\);

-- Location: LCCOMB_X74_Y42_N14
\U5|circuit_gen:4:in_reg|u3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:in_reg|u3|Q~0_combout\ = !\U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U5|circuit_gen:4:in_reg|u3|Q~0_combout\);

-- Location: LCCOMB_X74_Y42_N4
\U5|decoder|dout[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout[4]~4_combout\ = (!\U4|U1|U3|U6|Q~q\ & (\U4|U1|U3|U4|Q~q\ & !\U4|U1|U3|U5|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U6|Q~q\,
	datab => \U4|U1|U3|U4|Q~q\,
	datac => \U4|U1|U3|U5|Q~q\,
	combout => \U5|decoder|dout[4]~4_combout\);

-- Location: FF_X74_Y42_N15
\U5|circuit_gen:4:in_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:4:in_reg|u3|Q~0_combout\,
	ena => \U5|decoder|dout[4]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:in_reg|u3|Q~q\);

-- Location: LCCOMB_X75_Y43_N10
\U5|circuit_gen:4:out_reg|u3|Q~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:out_reg|u3|Q~feeder_combout\ = \U5|circuit_gen:4:in_reg|u3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U5|circuit_gen:4:in_reg|u3|Q~q\,
	combout => \U5|circuit_gen:4:out_reg|u3|Q~feeder_combout\);

-- Location: FF_X75_Y43_N11
\U5|circuit_gen:4:out_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:4:out_reg|u3|Q~feeder_combout\,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:out_reg|u3|Q~q\);

-- Location: LCCOMB_X74_Y42_N20
\U5|circuit_gen:4:in_reg|u0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:in_reg|u0|Q~0_combout\ = !\U4|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U3|Q~q\,
	combout => \U5|circuit_gen:4:in_reg|u0|Q~0_combout\);

-- Location: FF_X74_Y42_N21
\U5|circuit_gen:4:in_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:4:in_reg|u0|Q~0_combout\,
	ena => \U5|decoder|dout[4]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:in_reg|u0|Q~q\);

-- Location: FF_X75_Y43_N25
\U5|circuit_gen:4:out_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:4:in_reg|u0|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:out_reg|u0|Q~q\);

-- Location: LCCOMB_X74_Y42_N24
\U5|circuit_gen:4:in_reg|u1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:in_reg|u1|Q~0_combout\ = !\U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U2|Q~q\,
	combout => \U5|circuit_gen:4:in_reg|u1|Q~0_combout\);

-- Location: FF_X74_Y42_N25
\U5|circuit_gen:4:in_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:4:in_reg|u1|Q~0_combout\,
	ena => \U5|decoder|dout[4]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:in_reg|u1|Q~q\);

-- Location: FF_X75_Y43_N31
\U5|circuit_gen:4:out_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:4:in_reg|u1|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:out_reg|u1|Q~q\);

-- Location: LCCOMB_X74_Y42_N28
\U5|circuit_gen:4:in_reg|u2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:in_reg|u2|Q~0_combout\ = !\U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U4|U1|U3|U1|Q~q\,
	combout => \U5|circuit_gen:4:in_reg|u2|Q~0_combout\);

-- Location: FF_X74_Y42_N29
\U5|circuit_gen:4:in_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:4:in_reg|u2|Q~0_combout\,
	ena => \U5|decoder|dout[4]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:in_reg|u2|Q~q\);

-- Location: FF_X75_Y43_N21
\U5|circuit_gen:4:out_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:4:in_reg|u2|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:4:out_reg|u2|Q~q\);

-- Location: LCCOMB_X75_Y43_N26
\U5|circuit_gen:4:hex_digit|Ndout[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[0]~0_combout\ = (\U5|circuit_gen:4:out_reg|u3|Q~q\ & (\U5|circuit_gen:4:out_reg|u1|Q~q\ & (\U5|circuit_gen:4:out_reg|u0|Q~q\ $ (\U5|circuit_gen:4:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:4:out_reg|u3|Q~q\ & 
-- (((!\U5|circuit_gen:4:out_reg|u2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000011010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[0]~0_combout\);

-- Location: LCCOMB_X75_Y43_N12
\U5|circuit_gen:4:hex_digit|Ndout[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[0]~1_combout\ = (\U5|circuit_gen:4:hex_digit|Ndout[0]~0_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:4:hex_digit|Ndout[0]~0_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[0]~1_combout\);

-- Location: LCCOMB_X75_Y43_N6
\U5|circuit_gen:4:hex_digit|Ndout[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[1]~2_combout\ = (\U5|circuit_gen:4:out_reg|u3|Q~q\ & (!\U5|circuit_gen:4:out_reg|u2|Q~q\ & (\U5|circuit_gen:4:out_reg|u0|Q~q\ $ (\U5|circuit_gen:4:out_reg|u1|Q~q\)))) # (!\U5|circuit_gen:4:out_reg|u3|Q~q\ & 
-- (((!\U5|circuit_gen:4:out_reg|u0|Q~q\ & !\U5|circuit_gen:4:out_reg|u1|Q~q\)) # (!\U5|circuit_gen:4:out_reg|u2|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000101111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[1]~2_combout\);

-- Location: LCCOMB_X75_Y43_N8
\U5|circuit_gen:4:hex_digit|Ndout[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[1]~3_combout\ = (\U5|circuit_gen:4:hex_digit|Ndout[1]~2_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:hex_digit|Ndout[1]~2_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[1]~3_combout\);

-- Location: LCCOMB_X75_Y43_N18
\U5|circuit_gen:4:hex_digit|Ndout[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[2]~4_combout\ = (\U5|circuit_gen:4:out_reg|u1|Q~q\ & ((\U5|circuit_gen:4:out_reg|u3|Q~q\) # ((\U5|circuit_gen:4:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:4:out_reg|u1|Q~q\ & ((\U5|circuit_gen:4:out_reg|u0|Q~q\ & 
-- ((!\U5|circuit_gen:4:out_reg|u2|Q~q\))) # (!\U5|circuit_gen:4:out_reg|u0|Q~q\ & (\U5|circuit_gen:4:out_reg|u3|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[2]~4_combout\);

-- Location: LCCOMB_X75_Y43_N28
\U5|circuit_gen:4:hex_digit|Ndout[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[2]~5_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:4:hex_digit|Ndout[2]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:4:hex_digit|Ndout[2]~4_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[2]~5_combout\);

-- Location: LCCOMB_X75_Y43_N22
\U5|circuit_gen:4:hex_digit|Ndout[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[3]~6_combout\ = (\U5|circuit_gen:4:out_reg|u1|Q~q\ & ((\U5|circuit_gen:4:out_reg|u0|Q~q\ $ (\U5|circuit_gen:4:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:4:out_reg|u1|Q~q\ & ((\U5|circuit_gen:4:out_reg|u2|Q~q\ & 
-- (!\U5|circuit_gen:4:out_reg|u3|Q~q\)) # (!\U5|circuit_gen:4:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:4:out_reg|u0|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010111000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[3]~6_combout\);

-- Location: LCCOMB_X75_Y43_N0
\U5|circuit_gen:4:hex_digit|Ndout[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[3]~7_combout\ = (\U5|circuit_gen:4:hex_digit|Ndout[3]~6_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:4:hex_digit|Ndout[3]~6_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[3]~7_combout\);

-- Location: LCCOMB_X75_Y43_N20
\U5|circuit_gen:4:hex_digit|Ndout[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[4]~8_combout\ = (\U5|circuit_gen:4:out_reg|u1|Q~q\ & ((\U5|circuit_gen:4:out_reg|u2|Q~q\ & (!\U5|circuit_gen:4:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:4:out_reg|u2|Q~q\ & ((\U5|circuit_gen:4:out_reg|u3|Q~q\))))) # 
-- (!\U5|circuit_gen:4:out_reg|u1|Q~q\ & (((!\U5|circuit_gen:4:out_reg|u3|Q~q\)) # (!\U5|circuit_gen:4:out_reg|u0|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101101110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[4]~8_combout\);

-- Location: LCCOMB_X75_Y43_N2
\U5|circuit_gen:4:hex_digit|Ndout[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[4]~9_combout\ = (\U5|circuit_gen:4:hex_digit|Ndout[4]~8_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:4:hex_digit|Ndout[4]~8_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[4]~9_combout\);

-- Location: LCCOMB_X75_Y43_N30
\U5|circuit_gen:4:hex_digit|Ndout[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[5]~10_combout\ = (\U5|circuit_gen:4:out_reg|u0|Q~q\ & (!\U5|circuit_gen:4:out_reg|u1|Q~q\ & ((\U5|circuit_gen:4:out_reg|u2|Q~q\) # (!\U5|circuit_gen:4:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:4:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:4:out_reg|u3|Q~q\ & ((\U5|circuit_gen:4:out_reg|u2|Q~q\) # (!\U5|circuit_gen:4:out_reg|u1|Q~q\))) # (!\U5|circuit_gen:4:out_reg|u3|Q~q\ & ((!\U5|circuit_gen:4:out_reg|u2|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111000010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[5]~10_combout\);

-- Location: LCCOMB_X75_Y43_N4
\U5|circuit_gen:4:hex_digit|Ndout[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[5]~11_combout\ = (\U5|circuit_gen:4:hex_digit|Ndout[5]~10_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:4:hex_digit|Ndout[5]~10_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[5]~11_combout\);

-- Location: LCCOMB_X75_Y43_N24
\U5|circuit_gen:4:hex_digit|Ndout[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[6]~12_combout\ = (\U5|circuit_gen:4:out_reg|u1|Q~q\ & (\U5|circuit_gen:4:out_reg|u2|Q~q\ $ (((\U5|circuit_gen:4:out_reg|u3|Q~q\))))) # (!\U5|circuit_gen:4:out_reg|u1|Q~q\ & (\U5|circuit_gen:4:out_reg|u3|Q~q\ & 
-- ((\U5|circuit_gen:4:out_reg|u2|Q~q\) # (\U5|circuit_gen:4:out_reg|u0|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:4:out_reg|u1|Q~q\,
	datab => \U5|circuit_gen:4:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:4:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:4:out_reg|u3|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[6]~12_combout\);

-- Location: LCCOMB_X75_Y43_N14
\U5|circuit_gen:4:hex_digit|Ndout[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:4:hex_digit|Ndout[6]~13_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:4:hex_digit|Ndout[6]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:4:hex_digit|Ndout[6]~12_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:4:hex_digit|Ndout[6]~13_combout\);

-- Location: LCCOMB_X72_Y41_N8
\U5|circuit_gen:5:in_reg|u0|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:in_reg|u0|Q~0_combout\ = !\U4|U1|U3|U3|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U3|Q~q\,
	combout => \U5|circuit_gen:5:in_reg|u0|Q~0_combout\);

-- Location: LCCOMB_X74_Y42_N30
\U5|decoder|dout[5]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|decoder|dout[5]~5_combout\ = (!\U4|U1|U3|U5|Q~q\ & (\U4|U1|U3|U4|Q~q\ & \U4|U1|U3|U6|Q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|U1|U3|U5|Q~q\,
	datab => \U4|U1|U3|U4|Q~q\,
	datac => \U4|U1|U3|U6|Q~q\,
	combout => \U5|decoder|dout[5]~5_combout\);

-- Location: FF_X72_Y41_N9
\U5|circuit_gen:5:in_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:5:in_reg|u0|Q~0_combout\,
	ena => \U5|decoder|dout[5]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:in_reg|u0|Q~q\);

-- Location: FF_X72_Y41_N25
\U5|circuit_gen:5:out_reg|u0|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:5:in_reg|u0|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:out_reg|u0|Q~q\);

-- Location: LCCOMB_X72_Y41_N18
\U5|circuit_gen:5:in_reg|u2|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:in_reg|u2|Q~0_combout\ = !\U4|U1|U3|U1|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U1|Q~q\,
	combout => \U5|circuit_gen:5:in_reg|u2|Q~0_combout\);

-- Location: FF_X72_Y41_N19
\U5|circuit_gen:5:in_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:5:in_reg|u2|Q~0_combout\,
	ena => \U5|decoder|dout[5]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:in_reg|u2|Q~q\);

-- Location: FF_X72_Y41_N3
\U5|circuit_gen:5:out_reg|u2|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:5:in_reg|u2|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:out_reg|u2|Q~q\);

-- Location: LCCOMB_X72_Y41_N22
\U5|circuit_gen:5:in_reg|u3|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:in_reg|u3|Q~0_combout\ = !\U4|U1|U3|U0|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U0|Q~q\,
	combout => \U5|circuit_gen:5:in_reg|u3|Q~0_combout\);

-- Location: FF_X72_Y41_N23
\U5|circuit_gen:5:in_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:5:in_reg|u3|Q~0_combout\,
	ena => \U5|decoder|dout[5]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:in_reg|u3|Q~q\);

-- Location: FF_X72_Y41_N27
\U5|circuit_gen:5:out_reg|u3|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:5:in_reg|u3|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:out_reg|u3|Q~q\);

-- Location: LCCOMB_X72_Y41_N30
\U5|circuit_gen:5:in_reg|u1|Q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:in_reg|u1|Q~0_combout\ = !\U4|U1|U3|U2|Q~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U4|U1|U3|U2|Q~q\,
	combout => \U5|circuit_gen:5:in_reg|u1|Q~0_combout\);

-- Location: FF_X72_Y41_N31
\U5|circuit_gen:5:in_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	d => \U5|circuit_gen:5:in_reg|u1|Q~0_combout\,
	ena => \U5|decoder|dout[5]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:in_reg|u1|Q~q\);

-- Location: FF_X72_Y41_N21
\U5|circuit_gen:5:out_reg|u1|Q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U4|U2|CurrentState.STATE_RECIVE~clkctrl_outclk\,
	asdata => \U5|circuit_gen:5:in_reg|u1|Q~q\,
	sload => VCC,
	ena => \U5|decoder|dout[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U5|circuit_gen:5:out_reg|u1|Q~q\);

-- Location: LCCOMB_X72_Y41_N12
\U5|circuit_gen:5:hex_digit|Ndout[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[0]~0_combout\ = (\U5|circuit_gen:5:out_reg|u3|Q~q\ & (\U5|circuit_gen:5:out_reg|u1|Q~q\ & (\U5|circuit_gen:5:out_reg|u0|Q~q\ $ (\U5|circuit_gen:5:out_reg|u2|Q~q\)))) # (!\U5|circuit_gen:5:out_reg|u3|Q~q\ & 
-- (((!\U5|circuit_gen:5:out_reg|u2|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[0]~0_combout\);

-- Location: LCCOMB_X72_Y41_N14
\U5|circuit_gen:5:hex_digit|Ndout[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[0]~1_combout\ = (\U5|circuit_gen:5:hex_digit|Ndout[0]~0_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:hex_digit|Ndout[0]~0_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[0]~1_combout\);

-- Location: LCCOMB_X72_Y41_N10
\U5|circuit_gen:5:hex_digit|Ndout[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[1]~2_combout\ = (\U5|circuit_gen:5:out_reg|u0|Q~q\ & (!\U5|circuit_gen:5:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:5:out_reg|u1|Q~q\) # (!\U5|circuit_gen:5:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:5:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:5:out_reg|u1|Q~q\ & (!\U5|circuit_gen:5:out_reg|u2|Q~q\)) # (!\U5|circuit_gen:5:out_reg|u1|Q~q\ & ((!\U5|circuit_gen:5:out_reg|u3|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[1]~2_combout\);

-- Location: LCCOMB_X72_Y41_N0
\U5|circuit_gen:5:hex_digit|Ndout[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[1]~3_combout\ = (\U5|circuit_gen:5:hex_digit|Ndout[1]~2_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:hex_digit|Ndout[1]~2_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[1]~3_combout\);

-- Location: LCCOMB_X72_Y41_N28
\U5|circuit_gen:5:hex_digit|Ndout[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[2]~4_combout\ = (\U5|circuit_gen:5:out_reg|u1|Q~q\ & (((\U5|circuit_gen:5:out_reg|u2|Q~q\) # (\U5|circuit_gen:5:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:5:out_reg|u1|Q~q\ & ((\U5|circuit_gen:5:out_reg|u0|Q~q\ & 
-- (!\U5|circuit_gen:5:out_reg|u2|Q~q\)) # (!\U5|circuit_gen:5:out_reg|u0|Q~q\ & ((\U5|circuit_gen:5:out_reg|u3|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[2]~4_combout\);

-- Location: LCCOMB_X72_Y41_N6
\U5|circuit_gen:5:hex_digit|Ndout[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[2]~5_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:5:hex_digit|Ndout[2]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:5:hex_digit|Ndout[2]~4_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[2]~5_combout\);

-- Location: LCCOMB_X72_Y41_N26
\U5|circuit_gen:5:hex_digit|Ndout[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[3]~6_combout\ = (\U5|circuit_gen:5:out_reg|u2|Q~q\ & ((\U5|circuit_gen:5:out_reg|u1|Q~q\ & (!\U5|circuit_gen:5:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:5:out_reg|u1|Q~q\ & ((!\U5|circuit_gen:5:out_reg|u3|Q~q\))))) # 
-- (!\U5|circuit_gen:5:out_reg|u2|Q~q\ & (\U5|circuit_gen:5:out_reg|u0|Q~q\ $ (((!\U5|circuit_gen:5:out_reg|u1|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[3]~6_combout\);

-- Location: LCCOMB_X72_Y41_N4
\U5|circuit_gen:5:hex_digit|Ndout[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[3]~7_combout\ = (\U5|circuit_gen:5:hex_digit|Ndout[3]~6_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:5:hex_digit|Ndout[3]~6_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[3]~7_combout\);

-- Location: LCCOMB_X72_Y41_N2
\U5|circuit_gen:5:hex_digit|Ndout[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[4]~8_combout\ = (\U5|circuit_gen:5:out_reg|u1|Q~q\ & ((\U5|circuit_gen:5:out_reg|u2|Q~q\ & ((!\U5|circuit_gen:5:out_reg|u0|Q~q\))) # (!\U5|circuit_gen:5:out_reg|u2|Q~q\ & (\U5|circuit_gen:5:out_reg|u3|Q~q\)))) # 
-- (!\U5|circuit_gen:5:out_reg|u1|Q~q\ & (((!\U5|circuit_gen:5:out_reg|u0|Q~q\)) # (!\U5|circuit_gen:5:out_reg|u3|Q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[4]~8_combout\);

-- Location: LCCOMB_X72_Y41_N16
\U5|circuit_gen:5:hex_digit|Ndout[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[4]~9_combout\ = (\U5|circuit_gen:5:hex_digit|Ndout[4]~8_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U5|circuit_gen:5:hex_digit|Ndout[4]~8_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[4]~9_combout\);

-- Location: LCCOMB_X72_Y41_N20
\U5|circuit_gen:5:hex_digit|Ndout[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[5]~10_combout\ = (\U5|circuit_gen:5:out_reg|u0|Q~q\ & (!\U5|circuit_gen:5:out_reg|u1|Q~q\ & ((\U5|circuit_gen:5:out_reg|u2|Q~q\) # (!\U5|circuit_gen:5:out_reg|u3|Q~q\)))) # (!\U5|circuit_gen:5:out_reg|u0|Q~q\ & 
-- ((\U5|circuit_gen:5:out_reg|u3|Q~q\ & ((\U5|circuit_gen:5:out_reg|u2|Q~q\) # (!\U5|circuit_gen:5:out_reg|u1|Q~q\))) # (!\U5|circuit_gen:5:out_reg|u3|Q~q\ & ((!\U5|circuit_gen:5:out_reg|u2|Q~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111000010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[5]~10_combout\);

-- Location: LCCOMB_X72_Y39_N0
\U5|circuit_gen:5:hex_digit|Ndout[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[5]~11_combout\ = (\U5|circuit_gen:5:hex_digit|Ndout[5]~10_combout\) # (!\U5|clear_reg|Q~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U5|circuit_gen:5:hex_digit|Ndout[5]~10_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[5]~11_combout\);

-- Location: LCCOMB_X72_Y41_N24
\U5|circuit_gen:5:hex_digit|Ndout[6]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[6]~12_combout\ = (\U5|circuit_gen:5:out_reg|u2|Q~q\ & (\U5|circuit_gen:5:out_reg|u3|Q~q\ $ (((\U5|circuit_gen:5:out_reg|u1|Q~q\))))) # (!\U5|circuit_gen:5:out_reg|u2|Q~q\ & (\U5|circuit_gen:5:out_reg|u3|Q~q\ & 
-- ((\U5|circuit_gen:5:out_reg|u0|Q~q\) # (\U5|circuit_gen:5:out_reg|u1|Q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:out_reg|u3|Q~q\,
	datab => \U5|circuit_gen:5:out_reg|u2|Q~q\,
	datac => \U5|circuit_gen:5:out_reg|u0|Q~q\,
	datad => \U5|circuit_gen:5:out_reg|u1|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[6]~12_combout\);

-- Location: LCCOMB_X72_Y39_N18
\U5|circuit_gen:5:hex_digit|Ndout[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U5|circuit_gen:5:hex_digit|Ndout[6]~13_combout\ = (!\U5|clear_reg|Q~q\) # (!\U5|circuit_gen:5:hex_digit|Ndout[6]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U5|circuit_gen:5:hex_digit|Ndout[6]~12_combout\,
	datad => \U5|clear_reg|Q~q\,
	combout => \U5|circuit_gen:5:hex_digit|Ndout[6]~13_combout\);

-- Location: FF_X38_Y38_N5
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][2]~q\);

-- Location: FF_X38_Y38_N13
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \altera_internal_jtag~TCKUTAPclkctrl_outclk\,
	d => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]~feeder_combout\,
	clrn => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|ALT_INV_clr_reg~q\,
	ena => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|irf_reg[1][5]~q\);

-- Location: LCCOMB_X52_Y50_N0
\auto_hub|~GND\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
;

-- Location: LCCOMB_X40_Y38_N6
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~_wirecell\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~q\,
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|clr_reg~_wirecell_combout\);

-- Location: LCCOMB_X43_Y37_N0
\auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[0]~_wirecell\ : fiftyfivenm_lcell_comb
-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state\(0),
	combout => \auto_hub|instrumentation_fabric_with_node_gen:fabric_gen_new_way:with_jtag_input_gen:instrumentation_fabric|instrumentation_fabric|alt_sld_fab|sldfabric|jtag_hub_gen:real_sld_jtag_hub|shadow_jsm|state[0]~_wirecell_combout\);

-- Location: IOIBUF_X0_Y10_N1
\set~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_set,
	o => \set~input_o\);

-- Location: UNVM_X0_Y40_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_end_addr => -1,
	addr_range2_offset => -1,
	addr_range3_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X43_Y52_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

-- Location: ADCBLOCK_X43_Y51_N0
\~QUARTUS_CREATED_ADC2~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 2,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC2~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC2~~eoc\);
END structure;


