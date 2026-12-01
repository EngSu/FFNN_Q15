#! /opt/homebrew/Cellar/icarus-verilog/13.0/bin/vvp
:ivl_version "13.0 (stable)" "(v13_0)";
:ivl_delay_selection "TYPICAL";
:vpi_time_precision - 12;
:vpi_module "/opt/homebrew/Cellar/icarus-verilog/13.0/lib/ivl/system.vpi";
:vpi_module "/opt/homebrew/Cellar/icarus-verilog/13.0/lib/ivl/vhdl_sys.vpi";
:vpi_module "/opt/homebrew/Cellar/icarus-verilog/13.0/lib/ivl/vhdl_textio.vpi";
:vpi_module "/opt/homebrew/Cellar/icarus-verilog/13.0/lib/ivl/v2005_math.vpi";
:vpi_module "/opt/homebrew/Cellar/icarus-verilog/13.0/lib/ivl/va_math.vpi";
:vpi_module "/opt/homebrew/Cellar/icarus-verilog/13.0/lib/ivl/v2009.vpi";
S_0x147e10760 .scope package, "$unit" "$unit" 2 1;
 .timescale 0 0;
S_0x147e10bb0 .scope module, "tb_sigmoid_lut32" "tb_sigmoid_lut32" 3 8;
 .timescale -9 -12;
P_0x600001f7bfc0 .param/str "VEC_FILE" 1 3 10, "data/test_vectors/sigmoid_lut32/sigmoid_lut32_vectors.txt";
v0x600003875dd0_0 .var/2s "errors", 31 0;
v0x600003875e60_0 .var/2s "fd", 31 0;
v0x600003875ef0_0 .var/2s "n", 31 0;
v0x600003875f80_0 .var/2s "rc", 31 0;
v0x600003876010 .array "seen", 65535 0, 0 0;
v0x6000038760a0_0 .var "vx", 15 0;
v0x600003876130_0 .var "vy", 15 0;
v0x6000038761c0_0 .var/s "x", 15 0;
v0x600003876250_0 .net/s "y", 15 0, L_0x60000217e290;  1 drivers
S_0x147e04db0 .scope begin, "$ivl_for_loop0" "$ivl_for_loop0" 3 22, 3 22 0, S_0x147e10bb0;
 .timescale -9 -12;
v0x60000387aeb0_0 .var/2s "i", 31 0;
S_0x147e04f20 .scope begin, "$ivl_for_loop1" "$ivl_for_loop1" 3 41, 3 41 0, S_0x147e10bb0;
 .timescale -9 -12;
v0x60000387af40_0 .var/2s "i", 31 0;
S_0x147e04440 .scope module, "dut" "sigmoid_lut32" 3 15, 4 13 0, S_0x147e10bb0;
 .timescale -9 -12;
    .port_info 0 /INPUT 16 "x_q412";
    .port_info 1 /OUTPUT 16 "y_q15";
P_0x600001f6c080 .param/l "LIMIT" 1 4 18, C4<00110000000000000>;
L_0x60000217e290 .functor BUFZ 16, L_0x600003b7db80, C4<0000000000000000>, C4<0000000000000000>, C4<0000000000000000>;
L_0x148078058 .functor BUFT 1, C4<0>, C4<0>, C4<0>, C4<0>;
v0x60000387afd0_0 .net/2u *"_ivl_10", 0 0, L_0x148078058;  1 drivers
L_0x148078688 .functor BUFT 1, C4<00010000010000101>, C4<0>, C4<0>, C4<0>;
v0x60000387b060_0 .net/2u *"_ivl_100", 16 0, L_0x148078688;  1 drivers
v0x60000387b0f0_0 .net *"_ivl_102", 0 0, L_0x600003b7d360;  1 drivers
L_0x1480786d0 .functor BUFT 1, C4<00001110101101100>, C4<0>, C4<0>, C4<0>;
v0x60000387b180_0 .net/2u *"_ivl_104", 16 0, L_0x1480786d0;  1 drivers
v0x60000387b210_0 .net *"_ivl_106", 0 0, L_0x600003b7d400;  1 drivers
L_0x148078718 .functor BUFT 1, C4<00001101001010011>, C4<0>, C4<0>, C4<0>;
v0x60000387b2a0_0 .net/2u *"_ivl_108", 16 0, L_0x148078718;  1 drivers
v0x60000387b330_0 .net *"_ivl_110", 0 0, L_0x600003b7d4a0;  1 drivers
L_0x148078760 .functor BUFT 1, C4<00001011100111010>, C4<0>, C4<0>, C4<0>;
v0x60000387b3c0_0 .net/2u *"_ivl_112", 16 0, L_0x148078760;  1 drivers
v0x60000387b450_0 .net *"_ivl_114", 0 0, L_0x600003b7d540;  1 drivers
L_0x1480787a8 .functor BUFT 1, C4<00001010000100010>, C4<0>, C4<0>, C4<0>;
v0x60000387b4e0_0 .net/2u *"_ivl_116", 16 0, L_0x1480787a8;  1 drivers
v0x60000387b570_0 .net *"_ivl_118", 0 0, L_0x600003b7d5e0;  1 drivers
v0x60000387b600_0 .net *"_ivl_12", 16 0, L_0x600003b7c500;  1 drivers
L_0x1480787f0 .functor BUFT 1, C4<00001000100001001>, C4<0>, C4<0>, C4<0>;
v0x60000387b690_0 .net/2u *"_ivl_120", 16 0, L_0x1480787f0;  1 drivers
v0x60000387b720_0 .net *"_ivl_122", 0 0, L_0x600003b7d680;  1 drivers
L_0x148078838 .functor BUFT 1, C4<00000110111110000>, C4<0>, C4<0>, C4<0>;
v0x60000387b7b0_0 .net/2u *"_ivl_124", 16 0, L_0x148078838;  1 drivers
v0x60000387b840_0 .net *"_ivl_126", 0 0, L_0x600003b7d720;  1 drivers
L_0x148078880 .functor BUFT 1, C4<00000101011010111>, C4<0>, C4<0>, C4<0>;
v0x60000387b8d0_0 .net/2u *"_ivl_128", 16 0, L_0x148078880;  1 drivers
v0x60000387b960_0 .net *"_ivl_130", 0 0, L_0x600003b7d7c0;  1 drivers
L_0x1480788c8 .functor BUFT 1, C4<00000011110111110>, C4<0>, C4<0>, C4<0>;
v0x60000387b9f0_0 .net/2u *"_ivl_132", 16 0, L_0x1480788c8;  1 drivers
v0x60000387ba80_0 .net *"_ivl_134", 0 0, L_0x600003b7d860;  1 drivers
L_0x148078910 .functor BUFT 1, C4<00000010010100110>, C4<0>, C4<0>, C4<0>;
v0x60000387bb10_0 .net/2u *"_ivl_136", 16 0, L_0x148078910;  1 drivers
v0x60000387bba0_0 .net *"_ivl_138", 0 0, L_0x600003b7d900;  1 drivers
L_0x148078958 .functor BUFT 1, C4<00000000110001101>, C4<0>, C4<0>, C4<0>;
v0x60000387bc30_0 .net/2u *"_ivl_140", 16 0, L_0x148078958;  1 drivers
v0x60000387bcc0_0 .net *"_ivl_142", 0 0, L_0x600003b7d9a0;  1 drivers
L_0x1480789a0 .functor BUFT 1, C4<1000000000000000>, C4<0>, C4<0>, C4<0>;
v0x60000387bd50_0 .net/2u *"_ivl_146", 15 0, L_0x1480789a0;  1 drivers
v0x60000387bde0_0 .net *"_ivl_148", 15 0, L_0x600003b7dae0;  1 drivers
L_0x1480780a0 .functor BUFT 1, C4<00110000000000000>, C4<0>, C4<0>, C4<0>;
v0x60000387be70_0 .net/2u *"_ivl_16", 16 0, L_0x1480780a0;  1 drivers
L_0x148078010 .functor BUFT 1, C4<00000000000000000>, C4<0>, C4<0>, C4<0>;
v0x60000387bf00_0 .net/2u *"_ivl_2", 16 0, L_0x148078010;  1 drivers
L_0x1480780e8 .functor BUFT 1, C4<00101111001110100>, C4<0>, C4<0>, C4<0>;
v0x600003874000_0 .net/2u *"_ivl_20", 16 0, L_0x1480780e8;  1 drivers
v0x600003874090_0 .net *"_ivl_22", 0 0, L_0x600003b7c6e0;  1 drivers
L_0x148078130 .functor BUFT 1, C4<00101101101011011>, C4<0>, C4<0>, C4<0>;
v0x600003874120_0 .net/2u *"_ivl_24", 16 0, L_0x148078130;  1 drivers
v0x6000038741b0_0 .net *"_ivl_26", 0 0, L_0x600003b7c780;  1 drivers
L_0x148078178 .functor BUFT 1, C4<00101100001000011>, C4<0>, C4<0>, C4<0>;
v0x600003874240_0 .net/2u *"_ivl_28", 16 0, L_0x148078178;  1 drivers
v0x6000038742d0_0 .net *"_ivl_30", 0 0, L_0x600003b7c820;  1 drivers
L_0x1480781c0 .functor BUFT 1, C4<00101010100101010>, C4<0>, C4<0>, C4<0>;
v0x600003874360_0 .net/2u *"_ivl_32", 16 0, L_0x1480781c0;  1 drivers
v0x6000038743f0_0 .net *"_ivl_34", 0 0, L_0x600003b7c8c0;  1 drivers
L_0x148078208 .functor BUFT 1, C4<00101001000010001>, C4<0>, C4<0>, C4<0>;
v0x600003874480_0 .net/2u *"_ivl_36", 16 0, L_0x148078208;  1 drivers
v0x600003874510_0 .net *"_ivl_38", 0 0, L_0x600003b7c960;  1 drivers
L_0x148078250 .functor BUFT 1, C4<00100111011111000>, C4<0>, C4<0>, C4<0>;
v0x6000038745a0_0 .net/2u *"_ivl_40", 16 0, L_0x148078250;  1 drivers
v0x600003874630_0 .net *"_ivl_42", 0 0, L_0x600003b7ca00;  1 drivers
L_0x148078298 .functor BUFT 1, C4<00100101111011111>, C4<0>, C4<0>, C4<0>;
v0x6000038746c0_0 .net/2u *"_ivl_44", 16 0, L_0x148078298;  1 drivers
v0x600003874750_0 .net *"_ivl_46", 0 0, L_0x600003b7caa0;  1 drivers
L_0x1480782e0 .functor BUFT 1, C4<00100100011000111>, C4<0>, C4<0>, C4<0>;
v0x6000038747e0_0 .net/2u *"_ivl_48", 16 0, L_0x1480782e0;  1 drivers
v0x600003874870_0 .net *"_ivl_5", 0 0, L_0x600003b7c320;  1 drivers
v0x600003874900_0 .net *"_ivl_50", 0 0, L_0x600003b7cb40;  1 drivers
L_0x148078328 .functor BUFT 1, C4<00100010110101110>, C4<0>, C4<0>, C4<0>;
v0x600003874990_0 .net/2u *"_ivl_52", 16 0, L_0x148078328;  1 drivers
v0x600003874a20_0 .net *"_ivl_54", 0 0, L_0x600003b7cbe0;  1 drivers
L_0x148078370 .functor BUFT 1, C4<00100001010010101>, C4<0>, C4<0>, C4<0>;
v0x600003874ab0_0 .net/2u *"_ivl_56", 16 0, L_0x148078370;  1 drivers
v0x600003874b40_0 .net *"_ivl_58", 0 0, L_0x600003b7cc80;  1 drivers
v0x600003874bd0_0 .net *"_ivl_6", 16 0, L_0x600003b7c3c0;  1 drivers
L_0x1480783b8 .functor BUFT 1, C4<00011111101111100>, C4<0>, C4<0>, C4<0>;
v0x600003874c60_0 .net/2u *"_ivl_60", 16 0, L_0x1480783b8;  1 drivers
v0x600003874cf0_0 .net *"_ivl_62", 0 0, L_0x600003b7cd20;  1 drivers
L_0x148078400 .functor BUFT 1, C4<00011110001100100>, C4<0>, C4<0>, C4<0>;
v0x600003874d80_0 .net/2u *"_ivl_64", 16 0, L_0x148078400;  1 drivers
v0x600003874e10_0 .net *"_ivl_66", 0 0, L_0x600003b7cdc0;  1 drivers
L_0x148078448 .functor BUFT 1, C4<00011100101001011>, C4<0>, C4<0>, C4<0>;
v0x600003874ea0_0 .net/2u *"_ivl_68", 16 0, L_0x148078448;  1 drivers
v0x600003874f30_0 .net *"_ivl_70", 0 0, L_0x600003b7cf00;  1 drivers
L_0x148078490 .functor BUFT 1, C4<00011011000110010>, C4<0>, C4<0>, C4<0>;
v0x600003874fc0_0 .net/2u *"_ivl_72", 16 0, L_0x148078490;  1 drivers
v0x600003875050_0 .net *"_ivl_74", 0 0, L_0x600003b7cfa0;  1 drivers
L_0x1480784d8 .functor BUFT 1, C4<00011001100011001>, C4<0>, C4<0>, C4<0>;
v0x6000038750e0_0 .net/2u *"_ivl_76", 16 0, L_0x1480784d8;  1 drivers
v0x600003875170_0 .net *"_ivl_78", 0 0, L_0x600003b7ce60;  1 drivers
v0x600003875200_0 .net *"_ivl_8", 16 0, L_0x600003b7c460;  1 drivers
L_0x148078520 .functor BUFT 1, C4<00011000000000000>, C4<0>, C4<0>, C4<0>;
v0x600003875290_0 .net/2u *"_ivl_80", 16 0, L_0x148078520;  1 drivers
v0x600003875320_0 .net *"_ivl_82", 0 0, L_0x600003b7d040;  1 drivers
L_0x148078568 .functor BUFT 1, C4<00010110011101000>, C4<0>, C4<0>, C4<0>;
v0x6000038753b0_0 .net/2u *"_ivl_84", 16 0, L_0x148078568;  1 drivers
v0x600003875440_0 .net *"_ivl_86", 0 0, L_0x600003b7d0e0;  1 drivers
L_0x1480785b0 .functor BUFT 1, C4<00010100111001111>, C4<0>, C4<0>, C4<0>;
v0x6000038754d0_0 .net/2u *"_ivl_88", 16 0, L_0x1480785b0;  1 drivers
v0x600003875560_0 .net *"_ivl_90", 0 0, L_0x600003b7d180;  1 drivers
L_0x1480785f8 .functor BUFT 1, C4<00010011010110110>, C4<0>, C4<0>, C4<0>;
v0x6000038755f0_0 .net/2u *"_ivl_92", 16 0, L_0x1480785f8;  1 drivers
v0x600003875680_0 .net *"_ivl_94", 0 0, L_0x600003b7d220;  1 drivers
L_0x148078640 .functor BUFT 1, C4<00010001110011101>, C4<0>, C4<0>, C4<0>;
v0x600003875710_0 .net/2u *"_ivl_96", 16 0, L_0x148078640;  1 drivers
v0x6000038757a0_0 .net *"_ivl_98", 0 0, L_0x600003b7d2c0;  1 drivers
v0x600003875830_0 .net "ge", 30 0, L_0x600003b7da40;  1 drivers
v0x6000038758c0_0 .var "idx", 4 0;
v0x600003875950_0 .var/i "k", 31 0;
v0x6000038759e0_0 .net "mag", 16 0, L_0x600003b7c5a0;  1 drivers
v0x600003875a70_0 .net "neg", 0 0, L_0x600003b7c280;  1 drivers
v0x600003875b00_0 .net "sat", 0 0, L_0x600003b7c640;  1 drivers
v0x600003875b90_0 .var "tbl", 15 0;
v0x600003875c20_0 .net/s "x_q412", 15 0, v0x6000038761c0_0;  1 drivers
v0x600003875cb0_0 .net "y_mag", 15 0, L_0x600003b7db80;  1 drivers
v0x600003875d40_0 .net/s "y_q15", 15 0, L_0x60000217e290;  alias, 1 drivers
E_0x600001f6c140 .event anyedge, v0x6000038758c0_0;
E_0x600001f6c180 .event anyedge, v0x6000038758c0_0, v0x600003875830_0, v0x600003875b00_0;
L_0x600003b7c280 .part v0x6000038761c0_0, 15, 1;
L_0x600003b7c320 .part v0x6000038761c0_0, 15, 1;
L_0x600003b7c3c0 .concat [ 16 1 0 0], v0x6000038761c0_0, L_0x600003b7c320;
L_0x600003b7c460 .arith/sub 17, L_0x148078010, L_0x600003b7c3c0;
L_0x600003b7c500 .concat [ 16 1 0 0], v0x6000038761c0_0, L_0x148078058;
L_0x600003b7c5a0 .functor MUXZ 17, L_0x600003b7c500, L_0x600003b7c460, L_0x600003b7c280, C4<>;
L_0x600003b7c640 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480780a0;
L_0x600003b7c6e0 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480780e8;
L_0x600003b7c780 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078130;
L_0x600003b7c820 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078178;
L_0x600003b7c8c0 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480781c0;
L_0x600003b7c960 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078208;
L_0x600003b7ca00 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078250;
L_0x600003b7caa0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078298;
L_0x600003b7cb40 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480782e0;
L_0x600003b7cbe0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078328;
L_0x600003b7cc80 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078370;
L_0x600003b7cd20 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480783b8;
L_0x600003b7cdc0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078400;
L_0x600003b7cf00 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078448;
L_0x600003b7cfa0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078490;
L_0x600003b7ce60 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480784d8;
L_0x600003b7d040 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078520;
L_0x600003b7d0e0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078568;
L_0x600003b7d180 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480785b0;
L_0x600003b7d220 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480785f8;
L_0x600003b7d2c0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078640;
L_0x600003b7d360 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078688;
L_0x600003b7d400 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480786d0;
L_0x600003b7d4a0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078718;
L_0x600003b7d540 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078760;
L_0x600003b7d5e0 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480787a8;
L_0x600003b7d680 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480787f0;
L_0x600003b7d720 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078838;
L_0x600003b7d7c0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078880;
L_0x600003b7d860 .cmp/ge 17, L_0x600003b7c5a0, L_0x1480788c8;
L_0x600003b7d900 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078910;
L_0x600003b7d9a0 .cmp/ge 17, L_0x600003b7c5a0, L_0x148078958;
LS_0x600003b7da40_0_0 .concat [ 1 1 1 1], L_0x600003b7d9a0, L_0x600003b7d900, L_0x600003b7d860, L_0x600003b7d7c0;
LS_0x600003b7da40_0_4 .concat [ 1 1 1 1], L_0x600003b7d720, L_0x600003b7d680, L_0x600003b7d5e0, L_0x600003b7d540;
LS_0x600003b7da40_0_8 .concat [ 1 1 1 1], L_0x600003b7d4a0, L_0x600003b7d400, L_0x600003b7d360, L_0x600003b7d2c0;
LS_0x600003b7da40_0_12 .concat [ 1 1 1 1], L_0x600003b7d220, L_0x600003b7d180, L_0x600003b7d0e0, L_0x600003b7d040;
LS_0x600003b7da40_0_16 .concat [ 1 1 1 1], L_0x600003b7ce60, L_0x600003b7cfa0, L_0x600003b7cf00, L_0x600003b7cdc0;
LS_0x600003b7da40_0_20 .concat [ 1 1 1 1], L_0x600003b7cd20, L_0x600003b7cc80, L_0x600003b7cbe0, L_0x600003b7cb40;
LS_0x600003b7da40_0_24 .concat [ 1 1 1 1], L_0x600003b7caa0, L_0x600003b7ca00, L_0x600003b7c960, L_0x600003b7c8c0;
LS_0x600003b7da40_0_28 .concat [ 1 1 1 0], L_0x600003b7c820, L_0x600003b7c780, L_0x600003b7c6e0;
LS_0x600003b7da40_1_0 .concat [ 4 4 4 4], LS_0x600003b7da40_0_0, LS_0x600003b7da40_0_4, LS_0x600003b7da40_0_8, LS_0x600003b7da40_0_12;
LS_0x600003b7da40_1_4 .concat [ 4 4 4 3], LS_0x600003b7da40_0_16, LS_0x600003b7da40_0_20, LS_0x600003b7da40_0_24, LS_0x600003b7da40_0_28;
L_0x600003b7da40 .concat [ 16 15 0 0], LS_0x600003b7da40_1_0, LS_0x600003b7da40_1_4;
L_0x600003b7dae0 .arith/sub 16, L_0x1480789a0, v0x600003875b90_0;
L_0x600003b7db80 .functor MUXZ 16, v0x600003875b90_0, L_0x600003b7dae0, L_0x600003b7c280, C4<>;
    .scope S_0x147e04440;
T_0 ;
    %wait E_0x600001f6c180;
    %pushi/vec4 0, 0, 5;
    %store/vec4 v0x6000038758c0_0, 0, 5;
    %pushi/vec4 0, 0, 32;
    %store/vec4 v0x600003875950_0, 0, 32;
T_0.0 ; Top of for-loop
    %load/vec4 v0x600003875950_0;
    %cmpi/s 31, 0, 32;
	  %jmp/0xz T_0.1, 5;
    %load/vec4 v0x6000038758c0_0;
    %pushi/vec4 0, 0, 4;
    %load/vec4 v0x600003875830_0;
    %load/vec4 v0x600003875950_0;
    %part/s 1;
    %concat/vec4; draw_concat_vec4
    %add;
    %store/vec4 v0x6000038758c0_0, 0, 5;
T_0.2 ; for-loop step statement
    %load/vec4 v0x600003875950_0;
    %addi 1, 0, 32;
    %store/vec4 v0x600003875950_0, 0, 32;
    %jmp T_0.0;
T_0.1 ; for-loop exit label
    %load/vec4 v0x600003875b00_0;
    %flag_set/vec4 8;
    %jmp/0xz  T_0.3, 8;
    %pushi/vec4 31, 0, 5;
    %store/vec4 v0x6000038758c0_0, 0, 5;
T_0.3 ;
    %jmp T_0;
    .thread T_0, $push;
    .scope S_0x147e04440;
T_1 ;
    %wait E_0x600001f6c140;
    %load/vec4 v0x6000038758c0_0;
    %dup/vec4;
    %pushi/vec4 0, 0, 5;
    %cmp/u;
    %jmp/1 T_1.0, 6;
    %dup/vec4;
    %pushi/vec4 1, 0, 5;
    %cmp/u;
    %jmp/1 T_1.1, 6;
    %dup/vec4;
    %pushi/vec4 2, 0, 5;
    %cmp/u;
    %jmp/1 T_1.2, 6;
    %dup/vec4;
    %pushi/vec4 3, 0, 5;
    %cmp/u;
    %jmp/1 T_1.3, 6;
    %dup/vec4;
    %pushi/vec4 4, 0, 5;
    %cmp/u;
    %jmp/1 T_1.4, 6;
    %dup/vec4;
    %pushi/vec4 5, 0, 5;
    %cmp/u;
    %jmp/1 T_1.5, 6;
    %dup/vec4;
    %pushi/vec4 6, 0, 5;
    %cmp/u;
    %jmp/1 T_1.6, 6;
    %dup/vec4;
    %pushi/vec4 7, 0, 5;
    %cmp/u;
    %jmp/1 T_1.7, 6;
    %dup/vec4;
    %pushi/vec4 8, 0, 5;
    %cmp/u;
    %jmp/1 T_1.8, 6;
    %dup/vec4;
    %pushi/vec4 9, 0, 5;
    %cmp/u;
    %jmp/1 T_1.9, 6;
    %dup/vec4;
    %pushi/vec4 10, 0, 5;
    %cmp/u;
    %jmp/1 T_1.10, 6;
    %dup/vec4;
    %pushi/vec4 11, 0, 5;
    %cmp/u;
    %jmp/1 T_1.11, 6;
    %dup/vec4;
    %pushi/vec4 12, 0, 5;
    %cmp/u;
    %jmp/1 T_1.12, 6;
    %dup/vec4;
    %pushi/vec4 13, 0, 5;
    %cmp/u;
    %jmp/1 T_1.13, 6;
    %dup/vec4;
    %pushi/vec4 14, 0, 5;
    %cmp/u;
    %jmp/1 T_1.14, 6;
    %dup/vec4;
    %pushi/vec4 15, 0, 5;
    %cmp/u;
    %jmp/1 T_1.15, 6;
    %dup/vec4;
    %pushi/vec4 16, 0, 5;
    %cmp/u;
    %jmp/1 T_1.16, 6;
    %dup/vec4;
    %pushi/vec4 17, 0, 5;
    %cmp/u;
    %jmp/1 T_1.17, 6;
    %dup/vec4;
    %pushi/vec4 18, 0, 5;
    %cmp/u;
    %jmp/1 T_1.18, 6;
    %dup/vec4;
    %pushi/vec4 19, 0, 5;
    %cmp/u;
    %jmp/1 T_1.19, 6;
    %dup/vec4;
    %pushi/vec4 20, 0, 5;
    %cmp/u;
    %jmp/1 T_1.20, 6;
    %dup/vec4;
    %pushi/vec4 21, 0, 5;
    %cmp/u;
    %jmp/1 T_1.21, 6;
    %dup/vec4;
    %pushi/vec4 22, 0, 5;
    %cmp/u;
    %jmp/1 T_1.22, 6;
    %dup/vec4;
    %pushi/vec4 23, 0, 5;
    %cmp/u;
    %jmp/1 T_1.23, 6;
    %dup/vec4;
    %pushi/vec4 24, 0, 5;
    %cmp/u;
    %jmp/1 T_1.24, 6;
    %dup/vec4;
    %pushi/vec4 25, 0, 5;
    %cmp/u;
    %jmp/1 T_1.25, 6;
    %dup/vec4;
    %pushi/vec4 26, 0, 5;
    %cmp/u;
    %jmp/1 T_1.26, 6;
    %dup/vec4;
    %pushi/vec4 27, 0, 5;
    %cmp/u;
    %jmp/1 T_1.27, 6;
    %dup/vec4;
    %pushi/vec4 28, 0, 5;
    %cmp/u;
    %jmp/1 T_1.28, 6;
    %dup/vec4;
    %pushi/vec4 29, 0, 5;
    %cmp/u;
    %jmp/1 T_1.29, 6;
    %dup/vec4;
    %pushi/vec4 30, 0, 5;
    %cmp/u;
    %jmp/1 T_1.30, 6;
    %dup/vec4;
    %pushi/vec4 31, 0, 5;
    %cmp/u;
    %jmp/1 T_1.31, 6;
    %pushi/vec4 0, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.0 ;
    %pushi/vec4 16384, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.1 ;
    %pushi/vec4 17965, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.2 ;
    %pushi/vec4 19516, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.3 ;
    %pushi/vec4 21011, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.4 ;
    %pushi/vec4 22427, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.5 ;
    %pushi/vec4 23746, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.6 ;
    %pushi/vec4 24955, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.7 ;
    %pushi/vec4 26048, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.8 ;
    %pushi/vec4 27023, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.9 ;
    %pushi/vec4 27883, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.10 ;
    %pushi/vec4 28634, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.11 ;
    %pushi/vec4 29285, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.12 ;
    %pushi/vec4 29843, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.13 ;
    %pushi/vec4 30319, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.14 ;
    %pushi/vec4 30723, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.15 ;
    %pushi/vec4 31064, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.16 ;
    %pushi/vec4 31351, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.17 ;
    %pushi/vec4 31591, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.18 ;
    %pushi/vec4 31792, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.19 ;
    %pushi/vec4 31960, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.20 ;
    %pushi/vec4 32099, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.21 ;
    %pushi/vec4 32215, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.22 ;
    %pushi/vec4 32311, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.23 ;
    %pushi/vec4 32390, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.24 ;
    %pushi/vec4 32456, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.25 ;
    %pushi/vec4 32511, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.26 ;
    %pushi/vec4 32556, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.27 ;
    %pushi/vec4 32593, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.28 ;
    %pushi/vec4 32623, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.29 ;
    %pushi/vec4 32649, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.30 ;
    %pushi/vec4 32670, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.31 ;
    %pushi/vec4 32687, 0, 16;
    %store/vec4 v0x600003875b90_0, 0, 16;
    %jmp T_1.33;
T_1.33 ;
    %pop/vec4 1;
    %jmp T_1;
    .thread T_1, $push;
    .scope S_0x147e10bb0;
T_2 ;
    %pushi/vec4 0, 0, 32;
    %store/vec4 v0x600003875ef0_0, 0, 32;
    %pushi/vec4 0, 0, 32;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %end;
    .thread T_2, $init;
    .scope S_0x147e10bb0;
T_3 ;
    %fork t_1, S_0x147e04db0;
    %jmp t_0;
    .scope S_0x147e04db0;
t_1 ;
    %pushi/vec4 0, 0, 32;
    %store/vec4 v0x60000387aeb0_0, 0, 32;
T_3.0 ; Top of for-loop
    %load/vec4 v0x60000387aeb0_0;
    %cmpi/s 65536, 0, 32;
	  %jmp/0xz T_3.1, 5;
    %pushi/vec4 0, 0, 1;
    %ix/getv/s 4, v0x60000387aeb0_0;
    %store/vec4a v0x600003876010, 4, 0;
T_3.2 ; for-loop step statement
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x60000387aeb0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x60000387aeb0_0, 0, 32;
    %jmp T_3.0;
T_3.1 ; for-loop exit label
    %end;
    .scope S_0x147e10bb0;
t_0 %join;
    %vpi_func 3 23 "$fopen" 32, P_0x600001f7bfc0, "r" {0 0 0};
    %cast2;
    %store/vec4 v0x600003875e60_0, 0, 32;
    %load/vec4 v0x600003875e60_0;
    %cmpi/e 0, 0, 32;
    %jmp/0xz  T_3.3, 4;
    %vpi_call/w 3 24 "$display", "FAIL: cannot open %s", P_0x600001f7bfc0 {0 0 0};
    %vpi_call/w 3 24 "$finish" {0 0 0};
T_3.3 ;
T_3.5 ;
    %vpi_func 3 25 "$feof" 32, v0x600003875e60_0 {0 0 0};
    %nor/r;
    %flag_set/vec4 8;
    %jmp/0xz T_3.6, 8;
    %vpi_func 3 26 "$fscanf" 32, v0x600003875e60_0, "%h %h\012", v0x6000038760a0_0, v0x600003876130_0 {0 0 0};
    %cast2;
    %store/vec4 v0x600003875f80_0, 0, 32;
    %load/vec4 v0x600003875f80_0;
    %cmpi/e 2, 0, 32;
    %jmp/0xz  T_3.7, 4;
    %load/vec4 v0x6000038760a0_0;
    %store/vec4 v0x6000038761c0_0, 0, 16;
    %delay 1000, 0;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875ef0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875ef0_0, 0, 32;
    %pushi/vec4 1, 0, 1;
    %load/vec4 v0x6000038760a0_0;
    %pad/u 18;
    %ix/vec4 4;
    %store/vec4a v0x600003876010, 4, 0;
    %load/vec4 v0x600003876250_0;
    %load/vec4 v0x600003876130_0;
    %cmp/ne;
    %jmp/0xz  T_3.9, 6;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %load/vec4 v0x600003875dd0_0;
    %cmpi/s 20, 0, 32;
    %flag_or 5, 4;
    %jmp/0xz  T_3.11, 5;
    %load/vec4 v0x6000038760a0_0;
    %load/vec4 v0x600003876130_0;
    %vpi_call/w 3 35 "$display", "FAIL x=%0d got=%0d exp=%0d", S<1,vec4,s16>, v0x600003876250_0, S<0,vec4,s16> {2 0 0};
T_3.11 ;
T_3.9 ;
T_3.7 ;
    %jmp T_3.5;
T_3.6 ;
    %vpi_call/w 3 39 "$fclose", v0x600003875e60_0 {0 0 0};
    %fork t_3, S_0x147e04f20;
    %jmp t_2;
    .scope S_0x147e04f20;
t_3 ;
    %pushi/vec4 0, 0, 32;
    %store/vec4 v0x60000387af40_0, 0, 32;
T_3.13 ; Top of for-loop
    %load/vec4 v0x60000387af40_0;
    %cmpi/s 65536, 0, 32;
	  %jmp/0xz T_3.14, 5;
    %ix/getv/s 4, v0x60000387af40_0;
    %load/vec4a v0x600003876010, 4;
    %nor/r;
    %flag_set/vec4 8;
    %jmp/0xz  T_3.16, 8;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %vpi_call/w 3 42 "$display", "FAIL: input 0x%04x not covered", v0x60000387af40_0 {0 0 0};
T_3.16 ;
T_3.15 ; for-loop step statement
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x60000387af40_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x60000387af40_0, 0, 32;
    %jmp T_3.13;
T_3.14 ; for-loop exit label
    %end;
    .scope S_0x147e10bb0;
t_2 %join;
    %pushi/vec4 24576, 0, 16;
    %store/vec4 v0x6000038761c0_0, 0, 16;
    %delay 1000, 0;
    %load/vec4 v0x600003876250_0;
    %cmpi/ne 32687, 0, 16;
    %jmp/0xz  T_3.18, 6;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %vpi_call/w 3 45 "$display", "FAIL: +6.0 -> %0d, expected 32687", v0x600003876250_0 {0 0 0};
T_3.18 ;
    %pushi/vec4 40960, 0, 16;
    %store/vec4 v0x6000038761c0_0, 0, 16;
    %delay 1000, 0;
    %load/vec4 v0x600003876250_0;
    %cmpi/ne 81, 0, 16;
    %jmp/0xz  T_3.20, 6;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %vpi_call/w 3 46 "$display", "FAIL: -6.0 -> %0d, expected 81", v0x600003876250_0 {0 0 0};
T_3.20 ;
    %pushi/vec4 0, 0, 16;
    %store/vec4 v0x6000038761c0_0, 0, 16;
    %delay 1000, 0;
    %load/vec4 v0x600003876250_0;
    %cmpi/ne 16384, 0, 16;
    %jmp/0xz  T_3.22, 6;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %vpi_call/w 3 47 "$display", "FAIL: 0 -> %0d, expected 16384", v0x600003876250_0 {0 0 0};
T_3.22 ;
    %pushi/vec4 32768, 0, 16;
    %store/vec4 v0x6000038761c0_0, 0, 16;
    %delay 1000, 0;
    %load/vec4 v0x600003876250_0;
    %cmpi/ne 81, 0, 16;
    %jmp/0xz  T_3.24, 6;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %vpi_call/w 3 48 "$display", "FAIL: min -> %0d, expected 81", v0x600003876250_0 {0 0 0};
T_3.24 ;
    %pushi/vec4 32767, 0, 16;
    %store/vec4 v0x6000038761c0_0, 0, 16;
    %delay 1000, 0;
    %load/vec4 v0x600003876250_0;
    %cmpi/ne 32687, 0, 16;
    %jmp/0xz  T_3.26, 6;
    ; show_stmt_assign_vector: Get l-value for compressed += operand
    %load/vec4 v0x600003875dd0_0;
    %pushi/vec4 1, 0, 32;
    %add;
    %cast2;
    %store/vec4 v0x600003875dd0_0, 0, 32;
    %vpi_call/w 3 49 "$display", "FAIL: max -> %0d, expected 32687", v0x600003876250_0 {0 0 0};
T_3.26 ;
    %load/vec4 v0x600003875dd0_0;
    %cmpi/e 0, 0, 32;
    %jmp/0xz  T_3.28, 4;
    %vpi_call/w 3 52 "$display", "PASS: %0d inputs, all 65536 covered, 0 mismatches", v0x600003875ef0_0 {0 0 0};
    %vpi_call/w 3 53 "$display", "ALL SIGMOID LUT TESTS PASSED" {0 0 0};
    %jmp T_3.29;
T_3.28 ;
    %vpi_call/w 3 55 "$display", "FAIL: %0d errors over %0d inputs", v0x600003875dd0_0, v0x600003875ef0_0 {0 0 0};
T_3.29 ;
    %vpi_call/w 3 56 "$finish" {0 0 0};
    %end;
    .thread T_3;
# The file index is used to find the file name in the following table.
:file_names 5;
    "N/A";
    "<interactive>";
    "-";
    "tb/activation/tb_sigmoid_lut32.sv";
    "rtl/activation/sigmoid_lut32.v";
