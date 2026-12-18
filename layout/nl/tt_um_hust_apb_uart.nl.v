module tt_um_hust_apb_uart (clk,
    ena,
    rst_n,
    ui_in,
    uio_in,
    uio_oe,
    uio_out,
    uo_out);
 input clk;
 input ena;
 input rst_n;
 input [7:0] ui_in;
 input [7:0] uio_in;
 output [7:0] uio_oe;
 output [7:0] uio_out;
 output [7:0] uo_out;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire net62;
 wire \bridge.apb_error ;
 wire \bridge.bit_count[0] ;
 wire \bridge.bit_count[1] ;
 wire \bridge.bit_count[2] ;
 wire \bridge.bit_count[3] ;
 wire \bridge.bit_count[4] ;
 wire \bridge.bit_count[5] ;
 wire \bridge.bus_state[0] ;
 wire \bridge.bus_state[1] ;
 wire \bridge.cmd_error ;
 wire \bridge.command_bits[0] ;
 wire \bridge.command_bits[1] ;
 wire \bridge.command_bits[2] ;
 wire \bridge.command_bits[3] ;
 wire \bridge.command_bits[4] ;
 wire \bridge.command_bits[5] ;
 wire \bridge.command_bits[6] ;
 wire \bridge.cs_meta ;
 wire \bridge.cs_sync ;
 wire \bridge.miso_bit ;
 wire \bridge.mosi_meta ;
 wire \bridge.mosi_sync ;
 wire \bridge.paddr[2] ;
 wire \bridge.paddr[3] ;
 wire \bridge.paddr[4] ;
 wire \bridge.paddr[5] ;
 wire \bridge.pwdata[0] ;
 wire \bridge.pwdata[10] ;
 wire \bridge.pwdata[11] ;
 wire \bridge.pwdata[12] ;
 wire \bridge.pwdata[13] ;
 wire \bridge.pwdata[14] ;
 wire \bridge.pwdata[15] ;
 wire \bridge.pwdata[1] ;
 wire \bridge.pwdata[2] ;
 wire \bridge.pwdata[3] ;
 wire \bridge.pwdata[4] ;
 wire \bridge.pwdata[5] ;
 wire \bridge.pwdata[6] ;
 wire \bridge.pwdata[7] ;
 wire \bridge.pwdata[8] ;
 wire \bridge.pwdata[9] ;
 wire \bridge.pwrite ;
 wire \bridge.response[0] ;
 wire \bridge.response[10] ;
 wire \bridge.response[11] ;
 wire \bridge.response[12] ;
 wire \bridge.response[13] ;
 wire \bridge.response[14] ;
 wire \bridge.response[15] ;
 wire \bridge.response[1] ;
 wire \bridge.response[2] ;
 wire \bridge.response[3] ;
 wire \bridge.response[4] ;
 wire \bridge.response[5] ;
 wire \bridge.response[6] ;
 wire \bridge.response[7] ;
 wire \bridge.response[8] ;
 wire \bridge.response[9] ;
 wire \bridge.sclk_meta ;
 wire \bridge.sclk_prev ;
 wire \bridge.sclk_sync ;
 wire \bridge.spi_miso ;
 wire \core.baud[0] ;
 wire \core.baud[10] ;
 wire \core.baud[11] ;
 wire \core.baud[12] ;
 wire \core.baud[13] ;
 wire \core.baud[14] ;
 wire \core.baud[15] ;
 wire \core.baud[1] ;
 wire \core.baud[2] ;
 wire \core.baud[3] ;
 wire \core.baud[4] ;
 wire \core.baud[5] ;
 wire \core.baud[6] ;
 wire \core.baud[7] ;
 wire \core.baud[8] ;
 wire \core.baud[9] ;
 wire \core.cfg[0] ;
 wire \core.cfg[1] ;
 wire \core.cfg[2] ;
 wire \core.cfg[3] ;
 wire \core.cfg[4] ;
 wire \core.cfg[5] ;
 wire \core.cfg[6] ;
 wire \core.cts_sync ;
 wire \core.frame_err ;
 wire \core.ier[0] ;
 wire \core.ier[1] ;
 wire \core.ier[2] ;
 wire \core.irq ;
 wire \core.overrun ;
 wire \core.parity_err ;
 wire \core.reset_hold ;
 wire \core.rts_n ;
 wire \core.rx_done ;
 wire \core.rx_parity_bad ;
 wire \core.rx_shift[0] ;
 wire \core.rx_shift[1] ;
 wire \core.rx_shift[2] ;
 wire \core.rx_shift[3] ;
 wire \core.rx_shift[4] ;
 wire \core.rx_shift[5] ;
 wire \core.rx_shift[6] ;
 wire \core.rx_shift[7] ;
 wire \core.rx_sync ;
 wire \core.soft_reset ;
 wire \core.tx ;
 wire \core.tx_data[0] ;
 wire \core.tx_data[1] ;
 wire \core.tx_data[2] ;
 wire \core.tx_data[3] ;
 wire \core.tx_data[4] ;
 wire \core.tx_data[5] ;
 wire \core.tx_data[6] ;
 wire \core.tx_data[7] ;
 wire \core.tx_done ;
 wire \core.u_apb_regs.rx_data[0] ;
 wire \core.u_apb_regs.rx_data[1] ;
 wire \core.u_apb_regs.rx_data[2] ;
 wire \core.u_apb_regs.rx_data[3] ;
 wire \core.u_apb_regs.rx_data[4] ;
 wire \core.u_apb_regs.rx_data[5] ;
 wire \core.u_apb_regs.rx_data[6] ;
 wire \core.u_apb_regs.rx_data[7] ;
 wire \core.u_baud_timing.baud_acc[0] ;
 wire \core.u_baud_timing.baud_acc[1] ;
 wire \core.u_baud_timing.baud_acc[2] ;
 wire \core.u_baud_timing.baud_acc[3] ;
 wire \core.u_baud_timing.baud_count[0] ;
 wire \core.u_baud_timing.baud_count[10] ;
 wire \core.u_baud_timing.baud_count[11] ;
 wire \core.u_baud_timing.baud_count[1] ;
 wire \core.u_baud_timing.baud_count[2] ;
 wire \core.u_baud_timing.baud_count[3] ;
 wire \core.u_baud_timing.baud_count[4] ;
 wire \core.u_baud_timing.baud_count[5] ;
 wire \core.u_baud_timing.baud_count[6] ;
 wire \core.u_baud_timing.baud_count[7] ;
 wire \core.u_baud_timing.baud_count[8] ;
 wire \core.u_baud_timing.baud_count[9] ;
 wire \core.u_cts_sync.meta ;
 wire \core.u_rts_ctrl.reset_pending ;
 wire \core.u_rx_sync.meta ;
 wire \core.u_uart_rx.rx_idx[0] ;
 wire \core.u_uart_rx.rx_idx[1] ;
 wire \core.u_uart_rx.rx_idx[2] ;
 wire \core.u_uart_rx.rx_parity ;
 wire \core.u_uart_rx.rx_phase[0] ;
 wire \core.u_uart_rx.rx_phase[1] ;
 wire \core.u_uart_rx.rx_phase[2] ;
 wire \core.u_uart_rx.rx_phase[3] ;
 wire \core.u_uart_rx.rx_prev ;
 wire \core.u_uart_rx.rx_second_stop ;
 wire \core.u_uart_rx.rx_state[0] ;
 wire \core.u_uart_rx.rx_state[1] ;
 wire \core.u_uart_rx.rx_state[2] ;
 wire \core.u_uart_rx.rx_stop_bad ;
 wire \core.u_uart_tx.tx_idx[0] ;
 wire \core.u_uart_tx.tx_idx[1] ;
 wire \core.u_uart_tx.tx_idx[2] ;
 wire \core.u_uart_tx.tx_parity ;
 wire \core.u_uart_tx.tx_phase[0] ;
 wire \core.u_uart_tx.tx_phase[1] ;
 wire \core.u_uart_tx.tx_phase[2] ;
 wire \core.u_uart_tx.tx_phase[3] ;
 wire \core.u_uart_tx.tx_second_stop ;
 wire \core.u_uart_tx.tx_state[1] ;
 wire \core.u_uart_tx.tx_state[2] ;
 wire \core.u_uart_tx.tx_state[3] ;
 wire \core.u_uart_tx.tx_state[4] ;
 wire \core.u_uart_tx.tx_state[5] ;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net68;
 wire net69;
 wire net70;
 wire net71;
 wire net72;
 wire net73;
 wire net74;
 wire net75;
 wire net76;
 wire net77;
 wire net78;
 wire clknet_0_clk;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net61;
 wire net;
 wire clknet_4_0_0_clk;
 wire clknet_4_1_0_clk;
 wire clknet_4_2_0_clk;
 wire clknet_4_3_0_clk;
 wire clknet_4_4_0_clk;
 wire clknet_4_5_0_clk;
 wire clknet_4_6_0_clk;
 wire clknet_4_7_0_clk;
 wire clknet_4_8_0_clk;
 wire clknet_4_9_0_clk;
 wire clknet_4_10_0_clk;
 wire clknet_4_11_0_clk;
 wire clknet_4_12_0_clk;
 wire clknet_4_13_0_clk;
 wire clknet_4_14_0_clk;
 wire clknet_4_15_0_clk;
 wire clknet_5_0__leaf_clk;
 wire clknet_5_1__leaf_clk;
 wire clknet_5_2__leaf_clk;
 wire clknet_5_3__leaf_clk;
 wire clknet_5_4__leaf_clk;
 wire clknet_5_5__leaf_clk;
 wire clknet_5_6__leaf_clk;
 wire clknet_5_7__leaf_clk;
 wire clknet_5_8__leaf_clk;
 wire clknet_5_9__leaf_clk;
 wire clknet_5_10__leaf_clk;
 wire clknet_5_11__leaf_clk;
 wire clknet_5_12__leaf_clk;
 wire clknet_5_13__leaf_clk;
 wire clknet_5_14__leaf_clk;
 wire clknet_5_15__leaf_clk;
 wire clknet_5_16__leaf_clk;
 wire clknet_5_17__leaf_clk;
 wire clknet_5_18__leaf_clk;
 wire clknet_5_19__leaf_clk;
 wire clknet_5_20__leaf_clk;
 wire clknet_5_21__leaf_clk;
 wire clknet_5_22__leaf_clk;
 wire clknet_5_23__leaf_clk;
 wire clknet_5_24__leaf_clk;
 wire clknet_5_25__leaf_clk;
 wire clknet_5_26__leaf_clk;
 wire clknet_5_27__leaf_clk;
 wire clknet_5_28__leaf_clk;
 wire clknet_5_29__leaf_clk;
 wire clknet_5_30__leaf_clk;
 wire clknet_5_31__leaf_clk;
 wire sta08_clk_0_net;
 wire sta08_clk_1_net;
 wire net79;
 wire net80;
 wire net81;
 wire net82;
 wire net83;
 wire net84;
 wire net85;
 wire net86;
 wire net87;
 wire net88;
 wire net89;
 wire net90;
 wire net91;
 wire net92;
 wire net93;
 wire net94;
 wire net95;
 wire net96;
 wire net97;
 wire net98;
 wire net99;
 wire net100;
 wire net101;
 wire net102;
 wire net103;
 wire net104;
 wire net105;
 wire net106;
 wire sta11_buf_0877__input;
 wire sta11_buffanout61_input;
 wire sta11_buf_0713__input;

 sky130_fd_sc_hd__diode_2 ANTENNA_1 (.DIODE(clk));
 sky130_fd_sc_hd__diode_2 ANTENNA_2 (.DIODE(ui_in[0]));
 sky130_fd_sc_hd__decap_3 FILLER_0_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_119 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_12 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_152 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_155 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_158 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_161 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_164 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_167 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_191 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_200 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_221 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_233 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_236 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_239 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_242 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_245 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_259 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_262 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_265 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_268 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_271 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_274 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_277 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_317 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_320 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_323 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_326 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_332 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_62 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_71 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_128 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_131 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_149 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_159 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_165 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_168 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_171 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_174 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_177 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_180 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_189 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_192 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_195 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_212 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_215 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_218 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_221 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_256 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_278 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_281 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_312 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_56 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_83 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_102 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_140 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_143 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_167 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_183 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_215 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_218 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_221 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_225 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_246 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_249 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_258 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_267 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_270 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_324 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_327 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_87 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_90 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_96 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_112 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_115 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_12 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_164 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_192 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_195 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_220 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_223 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_226 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_229 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_274 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_277 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_280 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_288 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_291 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_309 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_324 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_327 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_49 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_52 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_59 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_107 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_110 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_151 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_154 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_160 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_163 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_166 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_203 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_216 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_219 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_222 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_229 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_258 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_290 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_293 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_107 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_136 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_139 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_144 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_147 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_157 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_191 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_218 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_221 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_224 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_27 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_59 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_62 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_90 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_143 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_146 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_181 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_184 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_210 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_213 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_216 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_219 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_222 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_240 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_278 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_302 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_305 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_84 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_87 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_90 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_106 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_144 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_180 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_190 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_193 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_251 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_276 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_293 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_296 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_307 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_309 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_331 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_48 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_72 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_154 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_157 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_178 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_208 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_281 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_294 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_30 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_326 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_42 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_72 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_105 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_108 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_134 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_137 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_159 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_162 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_165 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_168 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_216 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_244 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_247 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_250 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_276 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_39 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_42 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_45 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_91 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_119 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_125 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_154 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_157 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_160 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_190 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_196 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_199 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_210 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_213 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_234 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_237 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_252 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_255 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_264 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_267 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_277 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_297 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_35 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_63 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_70 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_79 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_119 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_164 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_167 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_169 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_195 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_198 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_221 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_252 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_262 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_265 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_268 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_271 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_274 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_277 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_281 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_306 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_43 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_46 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_115 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_118 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_124 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_147 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_150 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_156 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_159 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_162 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_165 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_168 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_171 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_174 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_195 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_238 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_241 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_256 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_259 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_288 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_291 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_294 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_34 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_46 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_71 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_77 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_175 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_178 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_189 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_211 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_214 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_28 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_290 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_293 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_296 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_299 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_302 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_312 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_323 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_326 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_34 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_43 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_46 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_49 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_52 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_88 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_107 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_123 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_135 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_147 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_150 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_160 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_209 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_212 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_215 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_251 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_283 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_292 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_295 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_298 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_307 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_309 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_67 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_70 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_79 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_94 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_107 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_110 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_130 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_156 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_163 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_166 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_196 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_199 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_202 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_205 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_208 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_211 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_222 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_231 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_234 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_237 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_259 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_262 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_89 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_92 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_134 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_154 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_160 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_163 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_166 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_188 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_191 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_209 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_212 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_215 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_218 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_240 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_259 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_262 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_265 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_268 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_291 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_294 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_297 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_333 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_59 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_62 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_107 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_110 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_198 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_201 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_204 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_207 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_210 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_220 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_223 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_261 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_264 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_267 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_270 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_288 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_291 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_294 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_297 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_92 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_106 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_12 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_157 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_160 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_194 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_268 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_271 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_299 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_312 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_315 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_32 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_321 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_328 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_71 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_26_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_136 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_139 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_150 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_163 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_196 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_199 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_202 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_205 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_228 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_278 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_323 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_34 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_110 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_134 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_144 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_177 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_209 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_212 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_234 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_237 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_240 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_253 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_278 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_284 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_295 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_298 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_36 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_39 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_59 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_62 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_74 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_92 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_134 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_143 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_156 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_164 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_167 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_196 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_199 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_202 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_205 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_208 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_211 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_221 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_225 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_239 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_242 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_245 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_26 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_265 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_281 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_284 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_291 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_52 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_66 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_76 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_79 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_92 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_165 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_168 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_237 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_240 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_277 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_280 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_320 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_323 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_326 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_332 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_135 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_147 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_150 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_156 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_185 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_240 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_253 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_262 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_287 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_290 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_306 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_309 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_51 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_92 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_100 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_143 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_146 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_149 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_166 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_179 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_182 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_206 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_222 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_26 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_284 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_293 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_302 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_32 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_46 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_49 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_12 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_164 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_167 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_170 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_205 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_208 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_251 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_253 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_317 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_63 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_66 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_143 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_146 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_149 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_152 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_155 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_158 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_161 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_164 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_167 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_275 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_278 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_281 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_284 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_63 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_90 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_96 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_118 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_135 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_147 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_150 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_156 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_159 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_162 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_165 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_189 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_192 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_22 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_25 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_250 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_59 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_118 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_130 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_133 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_162 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_184 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_187 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_211 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_223 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_23 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_26 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_276 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_66 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_79 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_35_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_134 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_166 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_194 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_26 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_303 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_306 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_59 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_62 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_231 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_302 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_325 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_37_63 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_106 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_118 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_12 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_124 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_149 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_195 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_222 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_269 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_285 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_307 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_32 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_333 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_64 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_77 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_107 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_122 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_142 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_156 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_159 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_162 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_165 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_188 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_204 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_231 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_234 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_237 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_240 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_274 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_277 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_281 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_293 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_296 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_304 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_43 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_46 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_108 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_114 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_12 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_122 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_132 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_150 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_158 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_161 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_164 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_167 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_170 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_206 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_209 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_256 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_269 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_296 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_299 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_309 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_331 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_50 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_62 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_68 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_101 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_104 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_150 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_165 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_175 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_178 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_187 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_209 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_212 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_215 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_250 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_286 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_289 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_292 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_295 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_298 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_301 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_304 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_323 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_326 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_46 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_123 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_126 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_148 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_151 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_180 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_183 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_186 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_189 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_209 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_212 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_235 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_238 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_241 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_247 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_250 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_259 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_262 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_265 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_282 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_285 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_288 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_291 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_294 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_297 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_300 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_309 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_50 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_63 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_66 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_80 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_96 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_181 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_184 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_203 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_209 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_212 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_215 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_218 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_221 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_225 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_233 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_236 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_239 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_242 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_245 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_248 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_254 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_257 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_260 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_290 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_293 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_296 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_299 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_327 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_52 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_55 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_134 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_144 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_173 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_176 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_179 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_182 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_185 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_210 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_214 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_217 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_220 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_240 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_243 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_246 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_256 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_259 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_286 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_289 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_304 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_307 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_323 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_326 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_329 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_332 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_53 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_101 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_120 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_123 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_129 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_142 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_145 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_159 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_167 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_183 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_186 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_189 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_192 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_195 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_209 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_212 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_245 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_248 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_251 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_254 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_281 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_284 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_287 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_331 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_334 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_53 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_88 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_98 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_70 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_71 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_72 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_73 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Left_74 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Right_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Left_75 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Right_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Left_76 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Right_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Left_77 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Right_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_137 ();
 sky130_fd_sc_hd__inv_2 _0582_ (.A(net29),
    .Y(_0157_));
 sky130_fd_sc_hd__inv_2 _0583_ (.A(\bridge.bus_state[0] ),
    .Y(_0158_));
 sky130_fd_sc_hd__inv_2 _0584_ (.A(net31),
    .Y(_0159_));
 sky130_fd_sc_hd__inv_2 _0585_ (.A(\core.u_uart_tx.tx_state[5] ),
    .Y(_0160_));
 sky130_fd_sc_hd__inv_2 _0586_ (.A(\core.cfg[3] ),
    .Y(_0161_));
 sky130_fd_sc_hd__inv_2 _0587_ (.A(\core.u_uart_tx.tx_idx[0] ),
    .Y(_0162_));
 sky130_fd_sc_hd__inv_2 _0588_ (.A(\core.u_uart_tx.tx_idx[1] ),
    .Y(_0163_));
 sky130_fd_sc_hd__inv_2 _0589_ (.A(\bridge.bit_count[3] ),
    .Y(_0164_));
 sky130_fd_sc_hd__inv_2 _0590_ (.A(\bridge.cs_sync ),
    .Y(_0165_));
 sky130_fd_sc_hd__inv_2 _0591_ (.A(\bridge.sclk_sync ),
    .Y(_0166_));
 sky130_fd_sc_hd__inv_2 _0592_ (.A(\bridge.bit_count[0] ),
    .Y(_0167_));
 sky130_fd_sc_hd__inv_2 _0593_ (.A(\bridge.bit_count[2] ),
    .Y(_0168_));
 sky130_fd_sc_hd__inv_2 _0594_ (.A(\core.u_uart_rx.rx_state[2] ),
    .Y(_0169_));
 sky130_fd_sc_hd__inv_2 _0595_ (.A(\core.baud[3] ),
    .Y(_0170_));
 sky130_fd_sc_hd__inv_2 _0596_ (.A(\core.baud[5] ),
    .Y(_0171_));
 sky130_fd_sc_hd__inv_2 _0597_ (.A(\core.baud[7] ),
    .Y(_0172_));
 sky130_fd_sc_hd__inv_2 _0598_ (.A(\core.u_uart_rx.rx_phase[1] ),
    .Y(_0173_));
 sky130_fd_sc_hd__inv_2 _0599_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .Y(_0174_));
 sky130_fd_sc_hd__inv_2 _0600_ (.A(\core.u_uart_rx.rx_idx[1] ),
    .Y(_0175_));
 sky130_fd_sc_hd__inv_2 _0601_ (.A(\core.u_uart_tx.tx_state[2] ),
    .Y(_0176_));
 sky130_fd_sc_hd__inv_2 _0602_ (.A(\core.cts_sync ),
    .Y(_0177_));
 sky130_fd_sc_hd__inv_2 _0603_ (.A(\core.u_uart_tx.tx_second_stop ),
    .Y(_0178_));
 sky130_fd_sc_hd__inv_2 _0604_ (.A(\core.u_uart_rx.rx_parity ),
    .Y(_0179_));
 sky130_fd_sc_hd__nand2_2 _0605_ (.A(\bridge.pwdata[8] ),
    .B(net30),
    .Y(_0180_));
 sky130_fd_sc_hd__and4b_2 _0606_ (.A_N(\core.reset_hold ),
    .B(net52),
    .C(_0158_),
    .D(\bridge.bus_state[1] ),
    .X(_0181_));
 sky130_fd_sc_hd__or4bb_2 _0607_ (.A(\core.reset_hold ),
    .B(\bridge.bus_state[0] ),
    .C_N(\bridge.bus_state[1] ),
    .D_N(net52),
    .X(_0182_));
 sky130_fd_sc_hd__or3b_2 _0608_ (.A(\bridge.paddr[5] ),
    .B(\bridge.paddr[4] ),
    .C_N(\bridge.paddr[3] ),
    .X(_0183_));
 sky130_fd_sc_hd__and4bb_2 _0609_ (.A_N(\bridge.paddr[5] ),
    .B_N(\bridge.paddr[4] ),
    .C(\bridge.paddr[3] ),
    .D(net31),
    .X(_0184_));
 sky130_fd_sc_hd__and3b_2 _0610_ (.A_N(_0180_),
    .B(_0181_),
    .C(_0184_),
    .X(\core.soft_reset ));
 sky130_fd_sc_hd__and4_2 _0611_ (.A(\bridge.pwdata[8] ),
    .B(net30),
    .C(_0181_),
    .D(_0184_),
    .X(_0185_));
 sky130_fd_sc_hd__inv_2 _0612_ (.A(_0185_),
    .Y(_0186_));
 sky130_fd_sc_hd__xor2_2 _0613_ (.A(\core.u_uart_tx.tx_idx[1] ),
    .B(\core.cfg[1] ),
    .X(_0187_));
 sky130_fd_sc_hd__o21ai_2 _0614_ (.A1(_0162_),
    .A2(\core.cfg[0] ),
    .B1(\core.u_uart_tx.tx_idx[2] ),
    .Y(_0188_));
 sky130_fd_sc_hd__a211o_2 _0615_ (.A1(_0162_),
    .A2(\core.cfg[0] ),
    .B1(_0187_),
    .C1(_0188_),
    .X(_0189_));
 sky130_fd_sc_hd__and3_2 _0616_ (.A(\core.u_uart_tx.tx_phase[0] ),
    .B(\core.u_uart_tx.tx_phase[1] ),
    .C(\core.u_uart_tx.tx_phase[2] ),
    .X(_0190_));
 sky130_fd_sc_hd__inv_2 _0617_ (.A(_0190_),
    .Y(_0191_));
 sky130_fd_sc_hd__and2_2 _0618_ (.A(\core.u_uart_tx.tx_phase[3] ),
    .B(_0190_),
    .X(_0192_));
 sky130_fd_sc_hd__or2_2 _0619_ (.A(\core.u_baud_timing.baud_acc[3] ),
    .B(\core.baud[15] ),
    .X(_0193_));
 sky130_fd_sc_hd__and2_2 _0620_ (.A(\core.u_baud_timing.baud_acc[2] ),
    .B(\core.baud[14] ),
    .X(_0194_));
 sky130_fd_sc_hd__nor2_2 _0621_ (.A(\core.u_baud_timing.baud_acc[2] ),
    .B(\core.baud[14] ),
    .Y(_0195_));
 sky130_fd_sc_hd__nor2_2 _0622_ (.A(_0194_),
    .B(_0195_),
    .Y(_0196_));
 sky130_fd_sc_hd__nand2_2 _0623_ (.A(\core.u_baud_timing.baud_acc[1] ),
    .B(\core.baud[13] ),
    .Y(_0197_));
 sky130_fd_sc_hd__xnor2_2 _0624_ (.A(\core.u_baud_timing.baud_acc[1] ),
    .B(\core.baud[13] ),
    .Y(_0198_));
 sky130_fd_sc_hd__nand2_2 _0625_ (.A(\core.u_baud_timing.baud_acc[0] ),
    .B(\core.baud[12] ),
    .Y(_0199_));
 sky130_fd_sc_hd__o21ai_2 _0626_ (.A1(_0198_),
    .A2(_0199_),
    .B1(_0197_),
    .Y(_0200_));
 sky130_fd_sc_hd__nand2_2 _0627_ (.A(\core.u_baud_timing.baud_acc[3] ),
    .B(\core.baud[15] ),
    .Y(_0201_));
 sky130_fd_sc_hd__a221o_2 _0628_ (.A1(\core.u_baud_timing.baud_acc[3] ),
    .A2(\core.baud[15] ),
    .B1(_0196_),
    .B2(_0200_),
    .C1(_0194_),
    .X(_0202_));
 sky130_fd_sc_hd__and3_2 _0629_ (.A(\core.u_baud_timing.baud_acc[2] ),
    .B(\core.baud[14] ),
    .C(_0193_),
    .X(_0203_));
 sky130_fd_sc_hd__a21oi_2 _0630_ (.A1(\core.u_baud_timing.baud_acc[3] ),
    .A2(\core.baud[15] ),
    .B1(_0203_),
    .Y(_0204_));
 sky130_fd_sc_hd__and2_2 _0631_ (.A(_0193_),
    .B(_0201_),
    .X(_0205_));
 sky130_fd_sc_hd__nand3_2 _0632_ (.A(_0196_),
    .B(_0200_),
    .C(_0205_),
    .Y(_0206_));
 sky130_fd_sc_hd__or2_2 _0633_ (.A(\core.baud[0] ),
    .B(\core.baud[1] ),
    .X(_0207_));
 sky130_fd_sc_hd__nor2_2 _0634_ (.A(\core.baud[2] ),
    .B(_0207_),
    .Y(_0208_));
 sky130_fd_sc_hd__or4_2 _0635_ (.A(\core.baud[0] ),
    .B(\core.baud[1] ),
    .C(\core.baud[2] ),
    .D(\core.baud[3] ),
    .X(_0209_));
 sky130_fd_sc_hd__nor2_2 _0636_ (.A(\core.baud[4] ),
    .B(_0209_),
    .Y(_0210_));
 sky130_fd_sc_hd__or3_2 _0637_ (.A(\core.baud[4] ),
    .B(\core.baud[5] ),
    .C(_0209_),
    .X(_0211_));
 sky130_fd_sc_hd__nor2_2 _0638_ (.A(\core.baud[6] ),
    .B(_0211_),
    .Y(_0212_));
 sky130_fd_sc_hd__or3_2 _0639_ (.A(\core.baud[6] ),
    .B(\core.baud[7] ),
    .C(_0211_),
    .X(_0213_));
 sky130_fd_sc_hd__a21o_2 _0640_ (.A1(_0193_),
    .A2(_0202_),
    .B1(_0213_),
    .X(_0214_));
 sky130_fd_sc_hd__a2111o_2 _0641_ (.A1(_0193_),
    .A2(_0202_),
    .B1(_0213_),
    .C1(\core.baud[9] ),
    .D1(\core.baud[8] ),
    .X(_0215_));
 sky130_fd_sc_hd__o21ai_2 _0642_ (.A1(\core.baud[8] ),
    .A2(_0214_),
    .B1(\core.baud[9] ),
    .Y(_0216_));
 sky130_fd_sc_hd__and2_2 _0643_ (.A(_0215_),
    .B(_0216_),
    .X(_0217_));
 sky130_fd_sc_hd__xnor2_2 _0644_ (.A(\core.u_baud_timing.baud_count[9] ),
    .B(_0217_),
    .Y(_0218_));
 sky130_fd_sc_hd__a21o_2 _0645_ (.A1(_0193_),
    .A2(_0202_),
    .B1(_0209_),
    .X(_0219_));
 sky130_fd_sc_hd__a32oi_2 _0646_ (.A1(_0204_),
    .A2(_0206_),
    .A3(_0210_),
    .B1(_0219_),
    .B2(\core.baud[4] ),
    .Y(_0220_));
 sky130_fd_sc_hd__xnor2_2 _0647_ (.A(\core.u_baud_timing.baud_count[4] ),
    .B(_0220_),
    .Y(_0221_));
 sky130_fd_sc_hd__a21oi_2 _0648_ (.A1(_0193_),
    .A2(_0202_),
    .B1(_0207_),
    .Y(_0222_));
 sky130_fd_sc_hd__a21o_2 _0649_ (.A1(_0193_),
    .A2(_0202_),
    .B1(\core.baud[0] ),
    .X(_0223_));
 sky130_fd_sc_hd__a21oi_2 _0650_ (.A1(\core.baud[1] ),
    .A2(_0223_),
    .B1(_0222_),
    .Y(_0224_));
 sky130_fd_sc_hd__a21o_2 _0651_ (.A1(_0193_),
    .A2(_0202_),
    .B1(_0211_),
    .X(_0225_));
 sky130_fd_sc_hd__a31o_2 _0652_ (.A1(_0204_),
    .A2(_0206_),
    .A3(_0210_),
    .B1(_0171_),
    .X(_0226_));
 sky130_fd_sc_hd__and3_2 _0653_ (.A(\core.u_baud_timing.baud_count[5] ),
    .B(_0225_),
    .C(_0226_),
    .X(_0227_));
 sky130_fd_sc_hd__xnor2_2 _0654_ (.A(\core.baud[2] ),
    .B(_0222_),
    .Y(_0228_));
 sky130_fd_sc_hd__xor2_2 _0655_ (.A(\core.baud[8] ),
    .B(_0214_),
    .X(_0229_));
 sky130_fd_sc_hd__xor2_2 _0656_ (.A(\core.baud[10] ),
    .B(_0215_),
    .X(_0230_));
 sky130_fd_sc_hd__xnor2_2 _0657_ (.A(\core.u_baud_timing.baud_count[10] ),
    .B(_0230_),
    .Y(_0231_));
 sky130_fd_sc_hd__a31o_2 _0658_ (.A1(_0204_),
    .A2(_0206_),
    .A3(_0208_),
    .B1(_0170_),
    .X(_0232_));
 sky130_fd_sc_hd__and3_2 _0659_ (.A(\core.u_baud_timing.baud_count[3] ),
    .B(_0219_),
    .C(_0232_),
    .X(_0233_));
 sky130_fd_sc_hd__a21oi_2 _0660_ (.A1(_0219_),
    .A2(_0232_),
    .B1(\core.u_baud_timing.baud_count[3] ),
    .Y(_0234_));
 sky130_fd_sc_hd__or2_2 _0661_ (.A(_0233_),
    .B(_0234_),
    .X(_0235_));
 sky130_fd_sc_hd__nor2_2 _0662_ (.A(\core.u_baud_timing.baud_count[2] ),
    .B(_0228_),
    .Y(_0236_));
 sky130_fd_sc_hd__a31o_2 _0663_ (.A1(_0204_),
    .A2(_0206_),
    .A3(_0212_),
    .B1(_0172_),
    .X(_0237_));
 sky130_fd_sc_hd__a21oi_2 _0664_ (.A1(_0214_),
    .A2(_0237_),
    .B1(\core.u_baud_timing.baud_count[7] ),
    .Y(_0238_));
 sky130_fd_sc_hd__a21oi_2 _0665_ (.A1(_0225_),
    .A2(_0226_),
    .B1(\core.u_baud_timing.baud_count[5] ),
    .Y(_0239_));
 sky130_fd_sc_hd__and3_2 _0666_ (.A(\core.u_baud_timing.baud_count[7] ),
    .B(_0214_),
    .C(_0237_),
    .X(_0240_));
 sky130_fd_sc_hd__xor2_2 _0667_ (.A(\core.baud[11] ),
    .B(\core.u_baud_timing.baud_count[11] ),
    .X(_0241_));
 sky130_fd_sc_hd__or3_2 _0668_ (.A(\core.baud[10] ),
    .B(_0215_),
    .C(_0241_),
    .X(_0242_));
 sky130_fd_sc_hd__o21ai_2 _0669_ (.A1(\core.baud[10] ),
    .A2(_0215_),
    .B1(_0241_),
    .Y(_0243_));
 sky130_fd_sc_hd__nand2_2 _0670_ (.A(_0242_),
    .B(_0243_),
    .Y(_0244_));
 sky130_fd_sc_hd__xor2_2 _0671_ (.A(\core.baud[6] ),
    .B(\core.u_baud_timing.baud_count[6] ),
    .X(_0245_));
 sky130_fd_sc_hd__xnor2_2 _0672_ (.A(_0225_),
    .B(_0245_),
    .Y(_0246_));
 sky130_fd_sc_hd__nand3_2 _0673_ (.A(\core.baud[0] ),
    .B(_0193_),
    .C(_0202_),
    .Y(_0247_));
 sky130_fd_sc_hd__nand2_2 _0674_ (.A(_0223_),
    .B(_0247_),
    .Y(_0248_));
 sky130_fd_sc_hd__xnor2_2 _0675_ (.A(\core.u_baud_timing.baud_count[0] ),
    .B(_0248_),
    .Y(_0249_));
 sky130_fd_sc_hd__xnor2_2 _0676_ (.A(\core.u_baud_timing.baud_count[1] ),
    .B(_0224_),
    .Y(_0250_));
 sky130_fd_sc_hd__a21o_2 _0677_ (.A1(\core.u_baud_timing.baud_count[2] ),
    .A2(_0228_),
    .B1(_0240_),
    .X(_0251_));
 sky130_fd_sc_hd__or4_2 _0678_ (.A(_0236_),
    .B(_0238_),
    .C(_0250_),
    .D(_0251_),
    .X(_0252_));
 sky130_fd_sc_hd__xnor2_2 _0679_ (.A(\core.u_baud_timing.baud_count[8] ),
    .B(_0229_),
    .Y(_0253_));
 sky130_fd_sc_hd__or4_2 _0680_ (.A(_0231_),
    .B(_0244_),
    .C(_0252_),
    .D(_0253_),
    .X(_0254_));
 sky130_fd_sc_hd__or4b_2 _0681_ (.A(_0227_),
    .B(_0239_),
    .C(_0246_),
    .D_N(_0249_),
    .X(_0255_));
 sky130_fd_sc_hd__or4_2 _0682_ (.A(_0218_),
    .B(_0221_),
    .C(_0235_),
    .D(_0255_),
    .X(_0256_));
 sky130_fd_sc_hd__nor2_2 _0683_ (.A(_0254_),
    .B(_0256_),
    .Y(_0257_));
 sky130_fd_sc_hd__and3b_2 _0684_ (.A_N(_0180_),
    .B(_0181_),
    .C(_0184_),
    .X(_0258_));
 sky130_fd_sc_hd__or3b_2 _0685_ (.A(_0180_),
    .B(_0182_),
    .C_N(_0184_),
    .X(_0259_));
 sky130_fd_sc_hd__a2111oi_2 _0686_ (.A1(\core.u_baud_timing.baud_count[9] ),
    .A2(_0217_),
    .B1(_0244_),
    .C1(_0250_),
    .D1(_0253_),
    .Y(_0260_));
 sky130_fd_sc_hd__or2_2 _0687_ (.A(_0227_),
    .B(_0239_),
    .X(_0261_));
 sky130_fd_sc_hd__a2111oi_2 _0688_ (.A1(\core.u_baud_timing.baud_count[2] ),
    .A2(_0228_),
    .B1(_0246_),
    .C1(_0261_),
    .D1(_0221_),
    .Y(_0262_));
 sky130_fd_sc_hd__o21ba_2 _0689_ (.A1(\core.u_baud_timing.baud_count[2] ),
    .A2(_0228_),
    .B1_N(_0240_),
    .X(_0263_));
 sky130_fd_sc_hd__a2111oi_2 _0690_ (.A1(\core.u_baud_timing.baud_count[10] ),
    .A2(_0230_),
    .B1(_0233_),
    .C1(_0234_),
    .D1(_0238_),
    .Y(_0264_));
 sky130_fd_sc_hd__o2111a_2 _0691_ (.A1(\core.u_baud_timing.baud_count[10] ),
    .A2(_0230_),
    .B1(_0249_),
    .C1(_0263_),
    .D1(_0264_),
    .X(_0265_));
 sky130_fd_sc_hd__o2111a_2 _0692_ (.A1(\core.u_baud_timing.baud_count[9] ),
    .A2(_0217_),
    .B1(_0260_),
    .C1(_0262_),
    .D1(_0265_),
    .X(_0266_));
 sky130_fd_sc_hd__nand3_2 _0693_ (.A(\core.u_uart_tx.tx_phase[3] ),
    .B(_0190_),
    .C(net12),
    .Y(_0267_));
 sky130_fd_sc_hd__o211a_2 _0694_ (.A1(_0189_),
    .A2(_0267_),
    .B1(net22),
    .C1(\core.u_uart_tx.tx_state[5] ),
    .X(_0268_));
 sky130_fd_sc_hd__nor2_2 _0695_ (.A(net17),
    .B(_0267_),
    .Y(_0269_));
 sky130_fd_sc_hd__a21o_2 _0696_ (.A1(\core.u_uart_tx.tx_state[2] ),
    .A2(_0269_),
    .B1(_0268_),
    .X(_0005_));
 sky130_fd_sc_hd__a21oi_2 _0697_ (.A1(\core.cfg[2] ),
    .A2(_0178_),
    .B1(_0267_),
    .Y(_0270_));
 sky130_fd_sc_hd__and3b_2 _0698_ (.A_N(_0270_),
    .B(\core.u_uart_tx.tx_state[4] ),
    .C(net22),
    .X(_0271_));
 sky130_fd_sc_hd__nor2_2 _0699_ (.A(_0160_),
    .B(_0189_),
    .Y(_0272_));
 sky130_fd_sc_hd__a21o_2 _0700_ (.A1(_0161_),
    .A2(_0272_),
    .B1(\core.u_uart_tx.tx_state[1] ),
    .X(_0273_));
 sky130_fd_sc_hd__a21o_2 _0701_ (.A1(_0269_),
    .A2(_0273_),
    .B1(_0271_),
    .X(_0004_));
 sky130_fd_sc_hd__nand2_2 _0702_ (.A(\core.u_uart_tx.tx_state[3] ),
    .B(net22),
    .Y(_0274_));
 sky130_fd_sc_hd__a21o_2 _0703_ (.A1(_0177_),
    .A2(net12),
    .B1(_0274_),
    .X(_0275_));
 sky130_fd_sc_hd__and4bb_2 _0704_ (.A_N(\bridge.paddr[3] ),
    .B_N(\bridge.paddr[5] ),
    .C(\bridge.paddr[4] ),
    .D(net31),
    .X(_0276_));
 sky130_fd_sc_hd__or4bb_2 _0705_ (.A(\bridge.paddr[3] ),
    .B(\bridge.paddr[5] ),
    .C_N(\bridge.paddr[4] ),
    .D_N(net31),
    .X(_0277_));
 sky130_fd_sc_hd__nor2_4 _0706_ (.A(net31),
    .B(_0183_),
    .Y(_0278_));
 sky130_fd_sc_hd__or2_2 _0707_ (.A(net31),
    .B(_0183_),
    .X(_0279_));
 sky130_fd_sc_hd__nor2_2 _0708_ (.A(_0276_),
    .B(_0278_),
    .Y(_0280_));
 sky130_fd_sc_hd__nor2_2 _0709_ (.A(\core.u_uart_rx.rx_state[2] ),
    .B(\core.u_uart_rx.rx_state[0] ),
    .Y(_0281_));
 sky130_fd_sc_hd__or2_2 _0710_ (.A(\core.u_uart_rx.rx_state[2] ),
    .B(\core.u_uart_rx.rx_state[0] ),
    .X(_0282_));
 sky130_fd_sc_hd__nor4_4 _0711_ (.A(\bridge.paddr[3] ),
    .B(net100),
    .C(\bridge.paddr[5] ),
    .D(\bridge.paddr[4] ),
    .Y(_0283_));
 sky130_fd_sc_hd__inv_2 _0712_ (.A(net24),
    .Y(_0284_));
 sky130_fd_sc_hd__nor4b_4 _0713_ (.A(\bridge.paddr[3] ),
    .B(net100),
    .C(\bridge.paddr[5] ),
    .D_N(\bridge.paddr[4] ),
    .Y(sta11_buf_0713__input));
 sky130_fd_sc_hd__nor4_4 _0714_ (.A(\bridge.paddr[3] ),
    .B(_0159_),
    .C(\bridge.paddr[5] ),
    .D(\bridge.paddr[4] ),
    .Y(_0286_));
 sky130_fd_sc_hd__mux2_1 _0715_ (.A0(\core.baud[0] ),
    .A1(\bridge.pwdata[0] ),
    .S(net29),
    .X(_0287_));
 sky130_fd_sc_hd__mux2_1 _0716_ (.A0(\core.baud[8] ),
    .A1(\bridge.pwdata[8] ),
    .S(net29),
    .X(_0288_));
 sky130_fd_sc_hd__mux2_1 _0717_ (.A0(\core.baud[9] ),
    .A1(\bridge.pwdata[9] ),
    .S(net29),
    .X(_0289_));
 sky130_fd_sc_hd__mux2_1 _0718_ (.A0(\core.baud[2] ),
    .A1(\bridge.pwdata[2] ),
    .S(net29),
    .X(_0290_));
 sky130_fd_sc_hd__mux2_1 _0719_ (.A0(\core.baud[11] ),
    .A1(\bridge.pwdata[11] ),
    .S(net29),
    .X(_0291_));
 sky130_fd_sc_hd__mux2_1 _0720_ (.A0(\core.baud[10] ),
    .A1(\bridge.pwdata[10] ),
    .S(net29),
    .X(_0292_));
 sky130_fd_sc_hd__mux2_1 _0721_ (.A0(\core.baud[3] ),
    .A1(\bridge.pwdata[3] ),
    .S(net29),
    .X(_0293_));
 sky130_fd_sc_hd__mux2_1 _0722_ (.A0(\core.baud[7] ),
    .A1(\bridge.pwdata[7] ),
    .S(net29),
    .X(_0294_));
 sky130_fd_sc_hd__or4_2 _0723_ (.A(\bridge.pwdata[1] ),
    .B(\bridge.pwdata[4] ),
    .C(\bridge.pwdata[5] ),
    .D(\bridge.pwdata[6] ),
    .X(_0295_));
 sky130_fd_sc_hd__a31oi_2 _0724_ (.A1(\bridge.pwdata[0] ),
    .A2(_0184_),
    .A3(net22),
    .B1(_0283_),
    .Y(_0296_));
 sky130_fd_sc_hd__a21oi_2 _0725_ (.A1(\core.tx_done ),
    .A2(_0281_),
    .B1(_0280_),
    .Y(_0297_));
 sky130_fd_sc_hd__or4_2 _0726_ (.A(_0277_),
    .B(_0290_),
    .C(_0291_),
    .D(_0294_),
    .X(_0298_));
 sky130_fd_sc_hd__or4_2 _0727_ (.A(_0287_),
    .B(_0288_),
    .C(_0289_),
    .D(_0292_),
    .X(_0299_));
 sky130_fd_sc_hd__or4_2 _0728_ (.A(_0293_),
    .B(_0295_),
    .C(_0298_),
    .D(_0299_),
    .X(_0300_));
 sky130_fd_sc_hd__o21ai_2 _0729_ (.A1(\core.tx_done ),
    .A2(_0296_),
    .B1(_0300_),
    .Y(_0301_));
 sky130_fd_sc_hd__o41a_2 _0730_ (.A1(_0285_),
    .A2(_0286_),
    .A3(_0297_),
    .A4(_0301_),
    .B1(net30),
    .X(_0302_));
 sky130_fd_sc_hd__a311o_2 _0731_ (.A1(\bridge.paddr[3] ),
    .A2(net31),
    .A3(\bridge.paddr[4] ),
    .B1(_0302_),
    .C1(\bridge.paddr[5] ),
    .X(_0303_));
 sky130_fd_sc_hd__or3b_2 _0732_ (.A(_0157_),
    .B(\core.cfg[5] ),
    .C_N(\bridge.pwdata[0] ),
    .X(_0304_));
 sky130_fd_sc_hd__or3_2 _0733_ (.A(_0157_),
    .B(_0182_),
    .C(_0303_),
    .X(_0305_));
 sky130_fd_sc_hd__or4_2 _0734_ (.A(_0159_),
    .B(_0183_),
    .C(_0304_),
    .D(_0305_),
    .X(_0306_));
 sky130_fd_sc_hd__o21ai_2 _0735_ (.A1(net17),
    .A2(_0306_),
    .B1(_0275_),
    .Y(_0003_));
 sky130_fd_sc_hd__a21o_2 _0736_ (.A1(_0192_),
    .A2(net10),
    .B1(_0185_),
    .X(_0307_));
 sky130_fd_sc_hd__or3b_2 _0737_ (.A(_0274_),
    .B(\core.cts_sync ),
    .C_N(net12),
    .X(_0308_));
 sky130_fd_sc_hd__o21ai_2 _0738_ (.A1(_0176_),
    .A2(_0307_),
    .B1(_0308_),
    .Y(_0002_));
 sky130_fd_sc_hd__and3_2 _0739_ (.A(\core.u_uart_tx.tx_state[1] ),
    .B(net22),
    .C(_0267_),
    .X(_0309_));
 sky130_fd_sc_hd__a31o_2 _0740_ (.A1(\core.cfg[3] ),
    .A2(_0269_),
    .A3(_0272_),
    .B1(_0309_),
    .X(_0001_));
 sky130_fd_sc_hd__a22o_2 _0741_ (.A1(\core.u_uart_tx.tx_state[4] ),
    .A2(_0270_),
    .B1(_0306_),
    .B2(\core.tx_done ),
    .X(_0310_));
 sky130_fd_sc_hd__or2_2 _0742_ (.A(net17),
    .B(_0310_),
    .X(_0000_));
 sky130_fd_sc_hd__or3b_2 _0743_ (.A(\core.reset_hold ),
    .B(\core.cfg[6] ),
    .C_N(net105),
    .X(_0311_));
 sky130_fd_sc_hd__or3_2 _0744_ (.A(\core.rx_done ),
    .B(\core.u_rts_ctrl.reset_pending ),
    .C(_0311_),
    .X(\core.rts_n ));
 sky130_fd_sc_hd__and2_2 _0745_ (.A(_0165_),
    .B(\bridge.miso_bit ),
    .X(\bridge.spi_miso ));
 sky130_fd_sc_hd__o31a_2 _0746_ (.A1(\core.overrun ),
    .A2(\core.frame_err ),
    .A3(\core.parity_err ),
    .B1(\core.ier[2] ),
    .X(_0312_));
 sky130_fd_sc_hd__a221o_2 _0747_ (.A1(\core.tx_done ),
    .A2(\core.ier[0] ),
    .B1(\core.ier[1] ),
    .B2(\core.rx_done ),
    .C1(_0312_),
    .X(_0313_));
 sky130_fd_sc_hd__and2_2 _0748_ (.A(net22),
    .B(_0313_),
    .X(_0024_));
 sky130_fd_sc_hd__nor2_2 _0749_ (.A(_0277_),
    .B(_0305_),
    .Y(_0314_));
 sky130_fd_sc_hd__or2_2 _0750_ (.A(_0277_),
    .B(_0305_),
    .X(_0315_));
 sky130_fd_sc_hd__or2_2 _0751_ (.A(_0185_),
    .B(net10),
    .X(_0316_));
 sky130_fd_sc_hd__nor2_2 _0752_ (.A(net11),
    .B(_0316_),
    .Y(_0317_));
 sky130_fd_sc_hd__nor2_2 _0753_ (.A(net17),
    .B(net11),
    .Y(_0318_));
 sky130_fd_sc_hd__nand2_2 _0754_ (.A(net22),
    .B(_0315_),
    .Y(_0319_));
 sky130_fd_sc_hd__and2b_2 _0755_ (.A_N(\core.u_baud_timing.baud_count[0] ),
    .B(net7),
    .X(_0012_));
 sky130_fd_sc_hd__a21boi_2 _0756_ (.A1(\core.u_baud_timing.baud_count[0] ),
    .A2(\core.u_baud_timing.baud_count[1] ),
    .B1_N(net7),
    .Y(_0320_));
 sky130_fd_sc_hd__o21a_2 _0757_ (.A1(\core.u_baud_timing.baud_count[0] ),
    .A2(\core.u_baud_timing.baud_count[1] ),
    .B1(_0320_),
    .X(_0015_));
 sky130_fd_sc_hd__and3_2 _0758_ (.A(\core.u_baud_timing.baud_count[0] ),
    .B(\core.u_baud_timing.baud_count[1] ),
    .C(\core.u_baud_timing.baud_count[2] ),
    .X(_0321_));
 sky130_fd_sc_hd__a21o_2 _0759_ (.A1(\core.u_baud_timing.baud_count[0] ),
    .A2(\core.u_baud_timing.baud_count[1] ),
    .B1(\core.u_baud_timing.baud_count[2] ),
    .X(_0322_));
 sky130_fd_sc_hd__and3b_2 _0760_ (.A_N(_0321_),
    .B(_0322_),
    .C(net7),
    .X(_0016_));
 sky130_fd_sc_hd__and2_2 _0761_ (.A(\core.u_baud_timing.baud_count[3] ),
    .B(_0321_),
    .X(_0323_));
 sky130_fd_sc_hd__or2_2 _0762_ (.A(\core.u_baud_timing.baud_count[3] ),
    .B(_0321_),
    .X(_0324_));
 sky130_fd_sc_hd__and3b_2 _0763_ (.A_N(_0323_),
    .B(_0324_),
    .C(net7),
    .X(_0017_));
 sky130_fd_sc_hd__o21a_2 _0764_ (.A1(\core.u_baud_timing.baud_count[4] ),
    .A2(_0323_),
    .B1(net7),
    .X(_0325_));
 sky130_fd_sc_hd__a21boi_2 _0765_ (.A1(\core.u_baud_timing.baud_count[4] ),
    .A2(_0323_),
    .B1_N(_0325_),
    .Y(_0018_));
 sky130_fd_sc_hd__and3_2 _0766_ (.A(\core.u_baud_timing.baud_count[4] ),
    .B(\core.u_baud_timing.baud_count[5] ),
    .C(_0323_),
    .X(_0326_));
 sky130_fd_sc_hd__a31o_2 _0767_ (.A1(\core.u_baud_timing.baud_count[3] ),
    .A2(\core.u_baud_timing.baud_count[4] ),
    .A3(_0321_),
    .B1(\core.u_baud_timing.baud_count[5] ),
    .X(_0327_));
 sky130_fd_sc_hd__and3b_2 _0768_ (.A_N(_0326_),
    .B(_0327_),
    .C(net7),
    .X(_0019_));
 sky130_fd_sc_hd__and2_2 _0769_ (.A(\core.u_baud_timing.baud_count[6] ),
    .B(_0326_),
    .X(_0328_));
 sky130_fd_sc_hd__or2_2 _0770_ (.A(\core.u_baud_timing.baud_count[6] ),
    .B(_0326_),
    .X(_0329_));
 sky130_fd_sc_hd__and3b_2 _0771_ (.A_N(_0328_),
    .B(_0329_),
    .C(net7),
    .X(_0020_));
 sky130_fd_sc_hd__o21a_2 _0772_ (.A1(\core.u_baud_timing.baud_count[7] ),
    .A2(_0328_),
    .B1(net7),
    .X(_0330_));
 sky130_fd_sc_hd__a21boi_2 _0773_ (.A1(\core.u_baud_timing.baud_count[7] ),
    .A2(_0328_),
    .B1_N(_0330_),
    .Y(_0021_));
 sky130_fd_sc_hd__and3_2 _0774_ (.A(\core.u_baud_timing.baud_count[7] ),
    .B(\core.u_baud_timing.baud_count[8] ),
    .C(_0328_),
    .X(_0331_));
 sky130_fd_sc_hd__a31o_2 _0775_ (.A1(\core.u_baud_timing.baud_count[6] ),
    .A2(\core.u_baud_timing.baud_count[7] ),
    .A3(_0326_),
    .B1(\core.u_baud_timing.baud_count[8] ),
    .X(_0332_));
 sky130_fd_sc_hd__and3b_2 _0776_ (.A_N(_0331_),
    .B(_0332_),
    .C(net7),
    .X(_0022_));
 sky130_fd_sc_hd__and2_2 _0777_ (.A(\core.u_baud_timing.baud_count[9] ),
    .B(_0331_),
    .X(_0333_));
 sky130_fd_sc_hd__or2_2 _0778_ (.A(\core.u_baud_timing.baud_count[9] ),
    .B(_0331_),
    .X(_0334_));
 sky130_fd_sc_hd__and3b_2 _0779_ (.A_N(_0333_),
    .B(_0334_),
    .C(net7),
    .X(_0023_));
 sky130_fd_sc_hd__nand2_2 _0780_ (.A(\core.u_baud_timing.baud_count[10] ),
    .B(_0333_),
    .Y(_0335_));
 sky130_fd_sc_hd__or2_2 _0781_ (.A(\core.u_baud_timing.baud_count[10] ),
    .B(_0333_),
    .X(_0336_));
 sky130_fd_sc_hd__and3_2 _0782_ (.A(_0317_),
    .B(_0335_),
    .C(_0336_),
    .X(_0013_));
 sky130_fd_sc_hd__xnor2_2 _0783_ (.A(\core.u_baud_timing.baud_count[11] ),
    .B(_0335_),
    .Y(_0337_));
 sky130_fd_sc_hd__and2_2 _0784_ (.A(_0317_),
    .B(_0337_),
    .X(_0014_));
 sky130_fd_sc_hd__nand2b_2 _0785_ (.A_N(\core.u_uart_rx.rx_second_stop ),
    .B(\core.cfg[2] ),
    .Y(_0338_));
 sky130_fd_sc_hd__and3b_2 _0786_ (.A_N(\core.u_uart_rx.rx_state[1] ),
    .B(\core.u_uart_rx.rx_state[0] ),
    .C(\core.u_uart_rx.rx_state[2] ),
    .X(_0339_));
 sky130_fd_sc_hd__inv_2 _0787_ (.A(_0339_),
    .Y(_0340_));
 sky130_fd_sc_hd__nand3_2 _0788_ (.A(\core.u_uart_rx.rx_phase[0] ),
    .B(\core.u_uart_rx.rx_phase[1] ),
    .C(\core.u_uart_rx.rx_phase[2] ),
    .Y(_0341_));
 sky130_fd_sc_hd__nor2_2 _0789_ (.A(\core.u_uart_rx.rx_phase[3] ),
    .B(_0341_),
    .Y(_0342_));
 sky130_fd_sc_hd__and4_2 _0790_ (.A(net10),
    .B(_0338_),
    .C(_0339_),
    .D(_0342_),
    .X(_0343_));
 sky130_fd_sc_hd__a21o_2 _0791_ (.A1(\core.rx_done ),
    .A2(_0343_),
    .B1(\core.overrun ),
    .X(_0344_));
 sky130_fd_sc_hd__or3b_2 _0792_ (.A(net29),
    .B(_0182_),
    .C_N(net21),
    .X(_0345_));
 sky130_fd_sc_hd__and3_2 _0793_ (.A(net22),
    .B(_0344_),
    .C(_0345_),
    .X(_0009_));
 sky130_fd_sc_hd__and2_2 _0794_ (.A(\core.rx_done ),
    .B(_0345_),
    .X(_0346_));
 sky130_fd_sc_hd__nand2_2 _0795_ (.A(\core.rx_done ),
    .B(_0345_),
    .Y(_0347_));
 sky130_fd_sc_hd__or3b_2 _0796_ (.A(\core.u_uart_rx.rx_stop_bad ),
    .B(_0346_),
    .C_N(net26),
    .X(_0348_));
 sky130_fd_sc_hd__o21ai_2 _0797_ (.A1(\core.frame_err ),
    .A2(_0347_),
    .B1(_0348_),
    .Y(_0349_));
 sky130_fd_sc_hd__a21oi_2 _0798_ (.A1(\core.frame_err ),
    .A2(_0345_),
    .B1(_0343_),
    .Y(_0350_));
 sky130_fd_sc_hd__a211oi_2 _0799_ (.A1(_0343_),
    .A2(_0349_),
    .B1(_0350_),
    .C1(_0185_),
    .Y(_0008_));
 sky130_fd_sc_hd__a21oi_2 _0800_ (.A1(_0343_),
    .A2(_0347_),
    .B1(_0185_),
    .Y(_0351_));
 sky130_fd_sc_hd__and3_2 _0801_ (.A(\core.parity_err ),
    .B(_0345_),
    .C(_0351_),
    .X(_0352_));
 sky130_fd_sc_hd__and3_2 _0802_ (.A(_0186_),
    .B(_0343_),
    .C(_0347_),
    .X(_0353_));
 sky130_fd_sc_hd__a21o_2 _0803_ (.A1(net90),
    .A2(_0353_),
    .B1(_0352_),
    .X(_0010_));
 sky130_fd_sc_hd__o21a_2 _0804_ (.A1(_0343_),
    .A2(_0346_),
    .B1(_0259_),
    .X(_0011_));
 sky130_fd_sc_hd__or3_2 _0805_ (.A(\bridge.cs_sync ),
    .B(_0166_),
    .C(\bridge.sclk_prev ),
    .X(_0354_));
 sky130_fd_sc_hd__and2_2 _0806_ (.A(\bridge.bit_count[0] ),
    .B(\bridge.bit_count[1] ),
    .X(_0355_));
 sky130_fd_sc_hd__inv_2 _0807_ (.A(_0355_),
    .Y(_0356_));
 sky130_fd_sc_hd__nor2_2 _0808_ (.A(_0168_),
    .B(_0356_),
    .Y(_0357_));
 sky130_fd_sc_hd__nand2_1 _0809_ (.A(\bridge.bit_count[2] ),
    .B(_0355_),
    .Y(_0358_));
 sky130_fd_sc_hd__nor2_4 _0810_ (.A(_0164_),
    .B(_0358_),
    .Y(_0359_));
 sky130_fd_sc_hd__nor2_2 _0811_ (.A(\bridge.bit_count[4] ),
    .B(\bridge.cmd_error ),
    .Y(_0360_));
 sky130_fd_sc_hd__nand4_2 _0812_ (.A(net30),
    .B(\bridge.bit_count[5] ),
    .C(_0359_),
    .D(_0360_),
    .Y(_0361_));
 sky130_fd_sc_hd__or4_2 _0813_ (.A(\bridge.bit_count[3] ),
    .B(\bridge.bit_count[4] ),
    .C(\bridge.bit_count[5] ),
    .D(_0358_),
    .X(_0362_));
 sky130_fd_sc_hd__or3_2 _0814_ (.A(\bridge.command_bits[4] ),
    .B(\bridge.command_bits[3] ),
    .C(\bridge.command_bits[5] ),
    .X(_0363_));
 sky130_fd_sc_hd__or3_2 _0815_ (.A(\bridge.command_bits[6] ),
    .B(_0362_),
    .C(_0363_),
    .X(_0364_));
 sky130_fd_sc_hd__a21oi_2 _0816_ (.A1(_0361_),
    .A2(_0364_),
    .B1(_0354_),
    .Y(_0006_));
 sky130_fd_sc_hd__nor3_2 _0817_ (.A(_0158_),
    .B(net94),
    .C(_0006_),
    .Y(_0007_));
 sky130_fd_sc_hd__a21oi_2 _0818_ (.A1(_0158_),
    .A2(\bridge.bus_state[1] ),
    .B1(\bridge.cs_sync ),
    .Y(_0365_));
 sky130_fd_sc_hd__and3_2 _0819_ (.A(_0157_),
    .B(_0165_),
    .C(_0181_),
    .X(_0366_));
 sky130_fd_sc_hd__and4bb_2 _0820_ (.A_N(net31),
    .B_N(\bridge.paddr[5] ),
    .C(\bridge.paddr[4] ),
    .D(\bridge.paddr[3] ),
    .X(_0367_));
 sky130_fd_sc_hd__a22o_2 _0821_ (.A1(\core.cfg[0] ),
    .A2(_0278_),
    .B1(_0367_),
    .B2(\core.ier[0] ),
    .X(_0368_));
 sky130_fd_sc_hd__a22o_2 _0822_ (.A1(\core.tx_data[0] ),
    .A2(net25),
    .B1(_0285_),
    .B2(\core.tx_done ),
    .X(_0369_));
 sky130_fd_sc_hd__a22o_2 _0823_ (.A1(\core.baud[0] ),
    .A2(_0276_),
    .B1(net21),
    .B2(\core.u_apb_regs.rx_data[0] ),
    .X(_0370_));
 sky130_fd_sc_hd__or3_2 _0824_ (.A(_0368_),
    .B(_0369_),
    .C(_0370_),
    .X(_0371_));
 sky130_fd_sc_hd__a22o_2 _0825_ (.A1(\bridge.response[0] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0371_),
    .X(_0025_));
 sky130_fd_sc_hd__a22o_2 _0826_ (.A1(\core.u_apb_regs.rx_data[1] ),
    .A2(net20),
    .B1(_0367_),
    .B2(\core.ier[1] ),
    .X(_0372_));
 sky130_fd_sc_hd__a221o_2 _0827_ (.A1(\core.cfg[1] ),
    .A2(_0278_),
    .B1(_0285_),
    .B2(\core.rx_done ),
    .C1(_0372_),
    .X(_0373_));
 sky130_fd_sc_hd__a221o_2 _0828_ (.A1(\core.baud[1] ),
    .A2(_0276_),
    .B1(net25),
    .B2(\core.tx_data[1] ),
    .C1(_0373_),
    .X(_0374_));
 sky130_fd_sc_hd__a22o_2 _0829_ (.A1(\bridge.response[1] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0374_),
    .X(_0026_));
 sky130_fd_sc_hd__a22o_2 _0830_ (.A1(\core.cfg[2] ),
    .A2(_0278_),
    .B1(_0367_),
    .B2(\core.ier[2] ),
    .X(_0375_));
 sky130_fd_sc_hd__a22o_2 _0831_ (.A1(\core.tx_data[2] ),
    .A2(net25),
    .B1(_0285_),
    .B2(\core.parity_err ),
    .X(_0376_));
 sky130_fd_sc_hd__a22o_2 _0832_ (.A1(\core.baud[2] ),
    .A2(_0276_),
    .B1(net21),
    .B2(\core.u_apb_regs.rx_data[2] ),
    .X(_0377_));
 sky130_fd_sc_hd__or3_2 _0833_ (.A(_0375_),
    .B(_0376_),
    .C(_0377_),
    .X(_0378_));
 sky130_fd_sc_hd__a22o_2 _0834_ (.A1(\bridge.response[2] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0378_),
    .X(_0027_));
 sky130_fd_sc_hd__a22o_2 _0835_ (.A1(_0282_),
    .A2(net23),
    .B1(net20),
    .B2(\core.u_apb_regs.rx_data[3] ),
    .X(_0379_));
 sky130_fd_sc_hd__a221o_2 _0836_ (.A1(\core.cfg[3] ),
    .A2(_0278_),
    .B1(net24),
    .B2(\core.tx_data[3] ),
    .C1(_0379_),
    .X(_0380_));
 sky130_fd_sc_hd__a21o_2 _0837_ (.A1(\core.baud[3] ),
    .A2(_0276_),
    .B1(_0380_),
    .X(_0381_));
 sky130_fd_sc_hd__a22o_2 _0838_ (.A1(\bridge.response[3] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0381_),
    .X(_0028_));
 sky130_fd_sc_hd__a22o_2 _0839_ (.A1(\core.cfg[5] ),
    .A2(net23),
    .B1(net20),
    .B2(\core.u_apb_regs.rx_data[4] ),
    .X(_0382_));
 sky130_fd_sc_hd__a221o_2 _0840_ (.A1(\core.cfg[4] ),
    .A2(_0278_),
    .B1(net24),
    .B2(\core.tx_data[4] ),
    .C1(_0382_),
    .X(_0383_));
 sky130_fd_sc_hd__a21o_2 _0841_ (.A1(\core.baud[4] ),
    .A2(_0276_),
    .B1(_0383_),
    .X(_0384_));
 sky130_fd_sc_hd__a22o_2 _0842_ (.A1(\bridge.response[4] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0384_),
    .X(_0029_));
 sky130_fd_sc_hd__a22o_2 _0843_ (.A1(\core.cfg[5] ),
    .A2(_0278_),
    .B1(net23),
    .B2(\core.cfg[6] ),
    .X(_0385_));
 sky130_fd_sc_hd__a221o_2 _0844_ (.A1(\core.tx_data[5] ),
    .A2(net24),
    .B1(net21),
    .B2(\core.u_apb_regs.rx_data[5] ),
    .C1(_0385_),
    .X(_0386_));
 sky130_fd_sc_hd__a21o_2 _0845_ (.A1(\core.baud[5] ),
    .A2(_0276_),
    .B1(_0386_),
    .X(_0387_));
 sky130_fd_sc_hd__a22o_2 _0846_ (.A1(\bridge.response[5] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0387_),
    .X(_0030_));
 sky130_fd_sc_hd__a22o_2 _0847_ (.A1(\core.frame_err ),
    .A2(net23),
    .B1(net20),
    .B2(\core.u_apb_regs.rx_data[6] ),
    .X(_0388_));
 sky130_fd_sc_hd__a221o_2 _0848_ (.A1(\core.baud[6] ),
    .A2(_0276_),
    .B1(_0278_),
    .B2(\core.cfg[6] ),
    .C1(_0388_),
    .X(_0389_));
 sky130_fd_sc_hd__a21o_2 _0849_ (.A1(\core.tx_data[6] ),
    .A2(net25),
    .B1(_0389_),
    .X(_0390_));
 sky130_fd_sc_hd__a22o_2 _0850_ (.A1(\bridge.response[6] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0390_),
    .X(_0031_));
 sky130_fd_sc_hd__a22o_2 _0851_ (.A1(\core.baud[7] ),
    .A2(_0276_),
    .B1(net21),
    .B2(\core.u_apb_regs.rx_data[7] ),
    .X(_0391_));
 sky130_fd_sc_hd__a22o_2 _0852_ (.A1(\core.tx_data[7] ),
    .A2(net25),
    .B1(net23),
    .B2(\core.overrun ),
    .X(_0392_));
 sky130_fd_sc_hd__or2_2 _0853_ (.A(_0391_),
    .B(_0392_),
    .X(_0393_));
 sky130_fd_sc_hd__a22o_2 _0854_ (.A1(\bridge.response[7] ),
    .A2(net18),
    .B1(_0366_),
    .B2(_0393_),
    .X(_0032_));
 sky130_fd_sc_hd__and2_2 _0855_ (.A(_0276_),
    .B(_0366_),
    .X(_0394_));
 sky130_fd_sc_hd__a22o_2 _0856_ (.A1(\bridge.response[8] ),
    .A2(net18),
    .B1(_0394_),
    .B2(\core.baud[8] ),
    .X(_0033_));
 sky130_fd_sc_hd__a22o_2 _0857_ (.A1(\bridge.response[9] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[9] ),
    .X(_0034_));
 sky130_fd_sc_hd__a22o_2 _0858_ (.A1(\bridge.response[10] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[10] ),
    .X(_0035_));
 sky130_fd_sc_hd__a22o_2 _0859_ (.A1(\bridge.response[11] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[11] ),
    .X(_0036_));
 sky130_fd_sc_hd__a22o_2 _0860_ (.A1(\bridge.response[12] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[12] ),
    .X(_0037_));
 sky130_fd_sc_hd__a22o_2 _0861_ (.A1(\bridge.response[13] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[13] ),
    .X(_0038_));
 sky130_fd_sc_hd__a22o_2 _0862_ (.A1(\bridge.response[14] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[14] ),
    .X(_0039_));
 sky130_fd_sc_hd__a22o_2 _0863_ (.A1(\bridge.response[15] ),
    .A2(net19),
    .B1(_0394_),
    .B2(\core.baud[15] ),
    .X(_0040_));
 sky130_fd_sc_hd__nor4_4 _0864_ (.A(\bridge.bit_count[3] ),
    .B(\bridge.bit_count[4] ),
    .C(\bridge.bit_count[5] ),
    .D(_0354_),
    .Y(_0395_));
 sky130_fd_sc_hd__nand2_1 _0865_ (.A(_0357_),
    .B(_0395_),
    .Y(_0396_));
 sky130_fd_sc_hd__mux2_1 _0866_ (.A0(net88),
    .A1(\bridge.paddr[2] ),
    .S(_0396_),
    .X(_0041_));
 sky130_fd_sc_hd__mux2_1 _0867_ (.A0(net86),
    .A1(\bridge.paddr[3] ),
    .S(_0396_),
    .X(_0042_));
 sky130_fd_sc_hd__mux2_1 _0868_ (.A0(\bridge.command_bits[1] ),
    .A1(\bridge.paddr[4] ),
    .S(_0396_),
    .X(_0043_));
 sky130_fd_sc_hd__mux2_1 _0869_ (.A0(\bridge.command_bits[2] ),
    .A1(\bridge.paddr[5] ),
    .S(_0396_),
    .X(_0044_));
 sky130_fd_sc_hd__mux2_1 _0870_ (.A0(\bridge.command_bits[0] ),
    .A1(\bridge.mosi_sync ),
    .S(net16),
    .X(_0045_));
 sky130_fd_sc_hd__mux2_1 _0871_ (.A0(\bridge.command_bits[1] ),
    .A1(\bridge.command_bits[0] ),
    .S(net16),
    .X(_0046_));
 sky130_fd_sc_hd__mux2_1 _0872_ (.A0(\bridge.command_bits[2] ),
    .A1(net87),
    .S(net16),
    .X(_0047_));
 sky130_fd_sc_hd__mux2_1 _0873_ (.A0(\bridge.command_bits[3] ),
    .A1(\bridge.command_bits[2] ),
    .S(net16),
    .X(_0048_));
 sky130_fd_sc_hd__mux2_1 _0874_ (.A0(\bridge.command_bits[4] ),
    .A1(\bridge.command_bits[3] ),
    .S(net16),
    .X(_0049_));
 sky130_fd_sc_hd__mux2_1 _0875_ (.A0(\bridge.command_bits[5] ),
    .A1(\bridge.command_bits[4] ),
    .S(net98),
    .X(_0050_));
 sky130_fd_sc_hd__mux2_1 _0876_ (.A0(\bridge.command_bits[6] ),
    .A1(net93),
    .S(net98),
    .X(_0051_));
 sky130_fd_sc_hd__a311oi_4 _0877_ (.A1(\bridge.bit_count[3] ),
    .A2(\bridge.bit_count[4] ),
    .A3(\bridge.bit_count[5] ),
    .B1(_0166_),
    .C1(\bridge.sclk_prev ),
    .Y(sta11_buf_0877__input));
 sky130_fd_sc_hd__a311o_2 _0878_ (.A1(\bridge.bit_count[3] ),
    .A2(\bridge.bit_count[4] ),
    .A3(\bridge.bit_count[5] ),
    .B1(_0166_),
    .C1(\bridge.sclk_prev ),
    .X(_0398_));
 sky130_fd_sc_hd__o211a_2 _0879_ (.A1(_0362_),
    .A2(_0398_),
    .B1(_0165_),
    .C1(\bridge.cmd_error ),
    .X(_0399_));
 sky130_fd_sc_hd__a31o_2 _0880_ (.A1(_0357_),
    .A2(_0363_),
    .A3(net98),
    .B1(_0399_),
    .X(_0052_));
 sky130_fd_sc_hd__a32o_2 _0881_ (.A1(_0165_),
    .A2(_0181_),
    .A3(_0303_),
    .B1(net18),
    .B2(\bridge.apb_error ),
    .X(_0053_));
 sky130_fd_sc_hd__and2_2 _0882_ (.A(_0166_),
    .B(\bridge.sclk_prev ),
    .X(_0400_));
 sky130_fd_sc_hd__and2_2 _0883_ (.A(_0167_),
    .B(\bridge.bit_count[1] ),
    .X(_0401_));
 sky130_fd_sc_hd__or3b_2 _0884_ (.A(_0168_),
    .B(\bridge.cmd_error ),
    .C_N(_0401_),
    .X(_0402_));
 sky130_fd_sc_hd__o21ba_2 _0885_ (.A1(\bridge.bit_count[0] ),
    .A2(\bridge.response[15] ),
    .B1_N(\bridge.bit_count[1] ),
    .X(_0403_));
 sky130_fd_sc_hd__o21a_2 _0886_ (.A1(_0167_),
    .A2(\bridge.response[14] ),
    .B1(_0403_),
    .X(_0404_));
 sky130_fd_sc_hd__a221o_2 _0887_ (.A1(\bridge.response[12] ),
    .A2(_0355_),
    .B1(_0401_),
    .B2(\bridge.response[13] ),
    .C1(\bridge.bit_count[2] ),
    .X(_0405_));
 sky130_fd_sc_hd__o21ba_2 _0888_ (.A1(\bridge.bit_count[0] ),
    .A2(\bridge.response[11] ),
    .B1_N(\bridge.bit_count[1] ),
    .X(_0406_));
 sky130_fd_sc_hd__o21a_2 _0889_ (.A1(_0167_),
    .A2(\bridge.response[10] ),
    .B1(_0406_),
    .X(_0407_));
 sky130_fd_sc_hd__a221o_2 _0890_ (.A1(\bridge.response[8] ),
    .A2(_0355_),
    .B1(_0401_),
    .B2(\bridge.response[9] ),
    .C1(_0168_),
    .X(_0408_));
 sky130_fd_sc_hd__o21ba_2 _0891_ (.A1(\bridge.bit_count[0] ),
    .A2(\bridge.response[7] ),
    .B1_N(\bridge.bit_count[1] ),
    .X(_0409_));
 sky130_fd_sc_hd__o21a_2 _0892_ (.A1(_0167_),
    .A2(\bridge.response[6] ),
    .B1(_0409_),
    .X(_0410_));
 sky130_fd_sc_hd__a221o_2 _0893_ (.A1(\bridge.response[4] ),
    .A2(_0355_),
    .B1(_0401_),
    .B2(\bridge.response[5] ),
    .C1(\bridge.bit_count[2] ),
    .X(_0411_));
 sky130_fd_sc_hd__mux4_2 _0894_ (.A0(\bridge.response[3] ),
    .A1(\bridge.response[2] ),
    .A2(\bridge.response[1] ),
    .A3(\bridge.response[0] ),
    .S0(\bridge.bit_count[0] ),
    .S1(\bridge.bit_count[1] ),
    .X(_0412_));
 sky130_fd_sc_hd__o221a_2 _0895_ (.A1(_0410_),
    .A2(_0411_),
    .B1(_0412_),
    .B2(_0168_),
    .C1(\bridge.bit_count[3] ),
    .X(_0413_));
 sky130_fd_sc_hd__o221a_2 _0896_ (.A1(_0404_),
    .A2(_0405_),
    .B1(_0407_),
    .B2(_0408_),
    .C1(_0164_),
    .X(_0414_));
 sky130_fd_sc_hd__o2111a_2 _0897_ (.A1(_0413_),
    .A2(_0414_),
    .B1(_0157_),
    .C1(\bridge.bit_count[5] ),
    .D1(_0360_),
    .X(_0415_));
 sky130_fd_sc_hd__and4_2 _0898_ (.A(_0164_),
    .B(\bridge.bit_count[4] ),
    .C(\bridge.bit_count[5] ),
    .D(_0402_),
    .X(_0416_));
 sky130_fd_sc_hd__o2111a_2 _0899_ (.A1(_0167_),
    .A2(\bridge.apb_error ),
    .B1(_0416_),
    .C1(\bridge.bit_count[1] ),
    .D1(\bridge.bit_count[2] ),
    .X(_0417_));
 sky130_fd_sc_hd__or3b_2 _0900_ (.A(_0415_),
    .B(_0417_),
    .C_N(_0400_),
    .X(_0418_));
 sky130_fd_sc_hd__o211a_2 _0901_ (.A1(\bridge.miso_bit ),
    .A2(_0400_),
    .B1(_0418_),
    .C1(_0165_),
    .X(_0054_));
 sky130_fd_sc_hd__mux2_1 _0902_ (.A0(\bridge.command_bits[6] ),
    .A1(net30),
    .S(_0396_),
    .X(_0055_));
 sky130_fd_sc_hd__nor2_2 _0903_ (.A(\bridge.cs_sync ),
    .B(_0398_),
    .Y(_0419_));
 sky130_fd_sc_hd__o21ai_2 _0904_ (.A1(\bridge.bit_count[4] ),
    .A2(\bridge.bit_count[5] ),
    .B1(net30),
    .Y(_0420_));
 sky130_fd_sc_hd__a211o_2 _0905_ (.A1(\bridge.bit_count[4] ),
    .A2(\bridge.bit_count[5] ),
    .B1(_0354_),
    .C1(_0420_),
    .X(_0421_));
 sky130_fd_sc_hd__mux2_1 _0906_ (.A0(net88),
    .A1(\bridge.pwdata[0] ),
    .S(net14),
    .X(_0056_));
 sky130_fd_sc_hd__mux2_1 _0907_ (.A0(\bridge.pwdata[0] ),
    .A1(\bridge.pwdata[1] ),
    .S(net14),
    .X(_0057_));
 sky130_fd_sc_hd__mux2_1 _0908_ (.A0(\bridge.pwdata[1] ),
    .A1(\bridge.pwdata[2] ),
    .S(net14),
    .X(_0058_));
 sky130_fd_sc_hd__mux2_1 _0909_ (.A0(\bridge.pwdata[2] ),
    .A1(\bridge.pwdata[3] ),
    .S(net14),
    .X(_0059_));
 sky130_fd_sc_hd__mux2_1 _0910_ (.A0(\bridge.pwdata[3] ),
    .A1(\bridge.pwdata[4] ),
    .S(net14),
    .X(_0060_));
 sky130_fd_sc_hd__mux2_1 _0911_ (.A0(\bridge.pwdata[4] ),
    .A1(\bridge.pwdata[5] ),
    .S(net14),
    .X(_0061_));
 sky130_fd_sc_hd__mux2_1 _0912_ (.A0(\bridge.pwdata[5] ),
    .A1(\bridge.pwdata[6] ),
    .S(net14),
    .X(_0062_));
 sky130_fd_sc_hd__mux2_1 _0913_ (.A0(\bridge.pwdata[6] ),
    .A1(\bridge.pwdata[7] ),
    .S(net14),
    .X(_0063_));
 sky130_fd_sc_hd__mux2_1 _0914_ (.A0(net85),
    .A1(\bridge.pwdata[8] ),
    .S(net14),
    .X(_0064_));
 sky130_fd_sc_hd__mux2_1 _0915_ (.A0(\bridge.pwdata[8] ),
    .A1(\bridge.pwdata[9] ),
    .S(net14),
    .X(_0065_));
 sky130_fd_sc_hd__mux2_1 _0916_ (.A0(net95),
    .A1(\bridge.pwdata[10] ),
    .S(net15),
    .X(_0066_));
 sky130_fd_sc_hd__mux2_1 _0917_ (.A0(\bridge.pwdata[10] ),
    .A1(\bridge.pwdata[11] ),
    .S(net15),
    .X(_0067_));
 sky130_fd_sc_hd__mux2_1 _0918_ (.A0(\bridge.pwdata[11] ),
    .A1(\bridge.pwdata[12] ),
    .S(net15),
    .X(_0068_));
 sky130_fd_sc_hd__mux2_1 _0919_ (.A0(net91),
    .A1(\bridge.pwdata[13] ),
    .S(net15),
    .X(_0069_));
 sky130_fd_sc_hd__mux2_1 _0920_ (.A0(\bridge.pwdata[13] ),
    .A1(\bridge.pwdata[14] ),
    .S(net15),
    .X(_0070_));
 sky130_fd_sc_hd__mux2_1 _0921_ (.A0(\bridge.pwdata[14] ),
    .A1(\bridge.pwdata[15] ),
    .S(net15),
    .X(_0071_));
 sky130_fd_sc_hd__nor2_1 _0922_ (.A(\bridge.cs_sync ),
    .B(_0397_),
    .Y(_0422_));
 sky130_fd_sc_hd__mux2_1 _0923_ (.A0(_0419_),
    .A1(_0422_),
    .S(\bridge.bit_count[0] ),
    .X(_0072_));
 sky130_fd_sc_hd__or2_2 _0924_ (.A(\bridge.bit_count[0] ),
    .B(\bridge.bit_count[1] ),
    .X(_0423_));
 sky130_fd_sc_hd__a32o_2 _0925_ (.A1(_0356_),
    .A2(_0419_),
    .A3(_0423_),
    .B1(_0422_),
    .B2(\bridge.bit_count[1] ),
    .X(_0073_));
 sky130_fd_sc_hd__or2_2 _0926_ (.A(\bridge.bit_count[2] ),
    .B(_0355_),
    .X(_0424_));
 sky130_fd_sc_hd__a32o_2 _0927_ (.A1(_0358_),
    .A2(_0419_),
    .A3(_0424_),
    .B1(_0422_),
    .B2(\bridge.bit_count[2] ),
    .X(_0074_));
 sky130_fd_sc_hd__o21ai_2 _0928_ (.A1(\bridge.bit_count[3] ),
    .A2(_0357_),
    .B1(_0419_),
    .Y(_0425_));
 sky130_fd_sc_hd__a2bb2o_1 _0929_ (.A1_N(_0359_),
    .A2_N(_0425_),
    .B1(_0422_),
    .B2(\bridge.bit_count[3] ),
    .X(_0075_));
 sky130_fd_sc_hd__a21oi_2 _0930_ (.A1(_0359_),
    .A2(_0397_),
    .B1(\bridge.bit_count[4] ),
    .Y(_0426_));
 sky130_fd_sc_hd__and3_2 _0931_ (.A(\bridge.bit_count[4] ),
    .B(_0359_),
    .C(_0397_),
    .X(_0427_));
 sky130_fd_sc_hd__nor3_2 _0932_ (.A(\bridge.cs_sync ),
    .B(_0426_),
    .C(_0427_),
    .Y(_0076_));
 sky130_fd_sc_hd__o21a_2 _0933_ (.A1(\bridge.bit_count[5] ),
    .A2(_0427_),
    .B1(_0165_),
    .X(_0077_));
 sky130_fd_sc_hd__nor2_2 _0934_ (.A(_0284_),
    .B(_0305_),
    .Y(_0428_));
 sky130_fd_sc_hd__nor2_2 _0935_ (.A(net17),
    .B(_0428_),
    .Y(_0429_));
 sky130_fd_sc_hd__a22o_2 _0936_ (.A1(\bridge.pwdata[0] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[0] ),
    .X(_0078_));
 sky130_fd_sc_hd__a22o_2 _0937_ (.A1(\bridge.pwdata[1] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[1] ),
    .X(_0079_));
 sky130_fd_sc_hd__a22o_2 _0938_ (.A1(\bridge.pwdata[2] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[2] ),
    .X(_0080_));
 sky130_fd_sc_hd__a22o_2 _0939_ (.A1(\bridge.pwdata[3] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[3] ),
    .X(_0081_));
 sky130_fd_sc_hd__a22o_2 _0940_ (.A1(\bridge.pwdata[4] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[4] ),
    .X(_0082_));
 sky130_fd_sc_hd__a22o_2 _0941_ (.A1(\bridge.pwdata[5] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[5] ),
    .X(_0083_));
 sky130_fd_sc_hd__a22o_2 _0942_ (.A1(\bridge.pwdata[6] ),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[6] ),
    .X(_0084_));
 sky130_fd_sc_hd__a22o_2 _0943_ (.A1(_0294_),
    .A2(_0428_),
    .B1(_0429_),
    .B2(\core.tx_data[7] ),
    .X(_0085_));
 sky130_fd_sc_hd__nor2_4 _0944_ (.A(_0279_),
    .B(_0305_),
    .Y(_0430_));
 sky130_fd_sc_hd__or2_2 _0945_ (.A(_0279_),
    .B(_0305_),
    .X(_0431_));
 sky130_fd_sc_hd__nor2_2 _0946_ (.A(_0185_),
    .B(_0430_),
    .Y(_0432_));
 sky130_fd_sc_hd__a22o_2 _0947_ (.A1(\bridge.pwdata[0] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[0] ),
    .X(_0086_));
 sky130_fd_sc_hd__a22o_2 _0948_ (.A1(\bridge.pwdata[1] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[1] ),
    .X(_0087_));
 sky130_fd_sc_hd__a22o_2 _0949_ (.A1(\bridge.pwdata[2] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[2] ),
    .X(_0088_));
 sky130_fd_sc_hd__a22o_2 _0950_ (.A1(\bridge.pwdata[3] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[3] ),
    .X(_0089_));
 sky130_fd_sc_hd__a22o_2 _0951_ (.A1(\bridge.pwdata[4] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[4] ),
    .X(_0090_));
 sky130_fd_sc_hd__a22o_2 _0952_ (.A1(\bridge.pwdata[5] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[5] ),
    .X(_0091_));
 sky130_fd_sc_hd__a22o_2 _0953_ (.A1(\bridge.pwdata[6] ),
    .A2(_0430_),
    .B1(_0432_),
    .B2(\core.cfg[6] ),
    .X(_0092_));
 sky130_fd_sc_hd__nand2_2 _0954_ (.A(_0186_),
    .B(_0315_),
    .Y(_0433_));
 sky130_fd_sc_hd__o22a_2 _0955_ (.A1(\bridge.pwdata[12] ),
    .A2(_0315_),
    .B1(_0319_),
    .B2(\core.baud[12] ),
    .X(_0093_));
 sky130_fd_sc_hd__a22o_2 _0956_ (.A1(\bridge.pwdata[13] ),
    .A2(net11),
    .B1(net8),
    .B2(\core.baud[13] ),
    .X(_0094_));
 sky130_fd_sc_hd__a22o_2 _0957_ (.A1(\bridge.pwdata[14] ),
    .A2(net11),
    .B1(net8),
    .B2(\core.baud[14] ),
    .X(_0095_));
 sky130_fd_sc_hd__o22a_2 _0958_ (.A1(\bridge.pwdata[15] ),
    .A2(_0315_),
    .B1(_0319_),
    .B2(\core.baud[15] ),
    .X(_0096_));
 sky130_fd_sc_hd__o22a_2 _0959_ (.A1(_0287_),
    .A2(_0315_),
    .B1(_0319_),
    .B2(\core.baud[0] ),
    .X(_0097_));
 sky130_fd_sc_hd__a22o_2 _0960_ (.A1(\bridge.pwdata[1] ),
    .A2(net11),
    .B1(net8),
    .B2(\core.baud[1] ),
    .X(_0098_));
 sky130_fd_sc_hd__o22a_2 _0961_ (.A1(_0290_),
    .A2(_0315_),
    .B1(_0319_),
    .B2(\core.baud[2] ),
    .X(_0099_));
 sky130_fd_sc_hd__o22a_2 _0962_ (.A1(_0293_),
    .A2(_0315_),
    .B1(_0319_),
    .B2(\core.baud[3] ),
    .X(_0100_));
 sky130_fd_sc_hd__a22o_2 _0963_ (.A1(\bridge.pwdata[4] ),
    .A2(net11),
    .B1(net8),
    .B2(\core.baud[4] ),
    .X(_0101_));
 sky130_fd_sc_hd__a22o_2 _0964_ (.A1(\bridge.pwdata[5] ),
    .A2(net11),
    .B1(net8),
    .B2(\core.baud[5] ),
    .X(_0102_));
 sky130_fd_sc_hd__a22o_2 _0965_ (.A1(\bridge.pwdata[6] ),
    .A2(net11),
    .B1(net9),
    .B2(\core.baud[6] ),
    .X(_0103_));
 sky130_fd_sc_hd__a22o_2 _0966_ (.A1(_0294_),
    .A2(net11),
    .B1(net8),
    .B2(\core.baud[7] ),
    .X(_0104_));
 sky130_fd_sc_hd__a22o_2 _0967_ (.A1(_0288_),
    .A2(_0314_),
    .B1(net8),
    .B2(\core.baud[8] ),
    .X(_0105_));
 sky130_fd_sc_hd__a22o_2 _0968_ (.A1(_0289_),
    .A2(_0314_),
    .B1(net8),
    .B2(\core.baud[9] ),
    .X(_0106_));
 sky130_fd_sc_hd__a22o_2 _0969_ (.A1(_0292_),
    .A2(_0314_),
    .B1(net8),
    .B2(\core.baud[10] ),
    .X(_0107_));
 sky130_fd_sc_hd__a22o_2 _0970_ (.A1(_0291_),
    .A2(_0314_),
    .B1(net8),
    .B2(\core.baud[11] ),
    .X(_0108_));
 sky130_fd_sc_hd__and2b_2 _0971_ (.A_N(_0305_),
    .B(_0367_),
    .X(_0434_));
 sky130_fd_sc_hd__nor2_2 _0972_ (.A(\core.soft_reset ),
    .B(_0434_),
    .Y(_0435_));
 sky130_fd_sc_hd__a22o_2 _0973_ (.A1(\bridge.pwdata[0] ),
    .A2(_0434_),
    .B1(_0435_),
    .B2(\core.ier[0] ),
    .X(_0109_));
 sky130_fd_sc_hd__a22o_2 _0974_ (.A1(\bridge.pwdata[1] ),
    .A2(_0434_),
    .B1(_0435_),
    .B2(\core.ier[1] ),
    .X(_0110_));
 sky130_fd_sc_hd__a22o_2 _0975_ (.A1(\bridge.pwdata[2] ),
    .A2(_0434_),
    .B1(_0435_),
    .B2(\core.ier[2] ),
    .X(_0111_));
 sky130_fd_sc_hd__and2_2 _0976_ (.A(\core.u_apb_regs.rx_data[0] ),
    .B(_0351_),
    .X(_0436_));
 sky130_fd_sc_hd__a21o_2 _0977_ (.A1(\core.rx_shift[0] ),
    .A2(_0353_),
    .B1(_0436_),
    .X(_0112_));
 sky130_fd_sc_hd__and2_2 _0978_ (.A(\core.u_apb_regs.rx_data[1] ),
    .B(_0351_),
    .X(_0437_));
 sky130_fd_sc_hd__a21o_2 _0979_ (.A1(\core.rx_shift[1] ),
    .A2(_0353_),
    .B1(_0437_),
    .X(_0113_));
 sky130_fd_sc_hd__and2_2 _0980_ (.A(\core.u_apb_regs.rx_data[2] ),
    .B(_0351_),
    .X(_0438_));
 sky130_fd_sc_hd__a21o_2 _0981_ (.A1(\core.rx_shift[2] ),
    .A2(_0353_),
    .B1(_0438_),
    .X(_0114_));
 sky130_fd_sc_hd__and2_2 _0982_ (.A(\core.u_apb_regs.rx_data[3] ),
    .B(_0351_),
    .X(_0439_));
 sky130_fd_sc_hd__a21o_2 _0983_ (.A1(net96),
    .A2(_0353_),
    .B1(_0439_),
    .X(_0115_));
 sky130_fd_sc_hd__and2_2 _0984_ (.A(\core.u_apb_regs.rx_data[4] ),
    .B(_0351_),
    .X(_0440_));
 sky130_fd_sc_hd__a21o_2 _0985_ (.A1(net89),
    .A2(_0353_),
    .B1(_0440_),
    .X(_0116_));
 sky130_fd_sc_hd__and2_2 _0986_ (.A(\core.u_apb_regs.rx_data[5] ),
    .B(_0351_),
    .X(_0441_));
 sky130_fd_sc_hd__a21o_2 _0987_ (.A1(\core.rx_shift[5] ),
    .A2(_0353_),
    .B1(_0441_),
    .X(_0117_));
 sky130_fd_sc_hd__and2_2 _0988_ (.A(\core.u_apb_regs.rx_data[6] ),
    .B(_0351_),
    .X(_0442_));
 sky130_fd_sc_hd__a21o_2 _0989_ (.A1(net92),
    .A2(_0353_),
    .B1(_0442_),
    .X(_0118_));
 sky130_fd_sc_hd__and2_2 _0990_ (.A(\core.u_apb_regs.rx_data[7] ),
    .B(_0351_),
    .X(_0443_));
 sky130_fd_sc_hd__a21o_2 _0991_ (.A1(net97),
    .A2(_0353_),
    .B1(_0443_),
    .X(_0119_));
 sky130_fd_sc_hd__a21o_2 _0992_ (.A1(\core.baud[12] ),
    .A2(net12),
    .B1(\core.u_baud_timing.baud_acc[0] ),
    .X(_0444_));
 sky130_fd_sc_hd__nand3_2 _0993_ (.A(\core.u_baud_timing.baud_acc[0] ),
    .B(\core.baud[12] ),
    .C(net12),
    .Y(_0445_));
 sky130_fd_sc_hd__and3_2 _0994_ (.A(net9),
    .B(_0444_),
    .C(_0445_),
    .X(_0120_));
 sky130_fd_sc_hd__xnor2_2 _0995_ (.A(_0198_),
    .B(_0199_),
    .Y(_0446_));
 sky130_fd_sc_hd__a21oi_2 _0996_ (.A1(_0257_),
    .A2(_0446_),
    .B1(_0433_),
    .Y(_0447_));
 sky130_fd_sc_hd__o21a_2 _0997_ (.A1(\core.u_baud_timing.baud_acc[1] ),
    .A2(net12),
    .B1(_0447_),
    .X(_0121_));
 sky130_fd_sc_hd__xnor2_2 _0998_ (.A(_0196_),
    .B(_0200_),
    .Y(_0448_));
 sky130_fd_sc_hd__a21oi_2 _0999_ (.A1(_0257_),
    .A2(_0448_),
    .B1(_0433_),
    .Y(_0449_));
 sky130_fd_sc_hd__o21a_2 _1000_ (.A1(\core.u_baud_timing.baud_acc[2] ),
    .A2(net12),
    .B1(_0449_),
    .X(_0122_));
 sky130_fd_sc_hd__a21o_2 _1001_ (.A1(_0196_),
    .A2(_0200_),
    .B1(_0194_),
    .X(_0450_));
 sky130_fd_sc_hd__xnor2_2 _1002_ (.A(_0205_),
    .B(_0450_),
    .Y(_0451_));
 sky130_fd_sc_hd__or3b_2 _1003_ (.A(_0451_),
    .B(_0319_),
    .C_N(_0266_),
    .X(_0452_));
 sky130_fd_sc_hd__a21bo_2 _1004_ (.A1(\core.u_baud_timing.baud_acc[3] ),
    .A2(_0317_),
    .B1_N(_0452_),
    .X(_0123_));
 sky130_fd_sc_hd__nor2_2 _1005_ (.A(\core.u_uart_rx.rx_state[0] ),
    .B(\core.u_uart_rx.rx_state[1] ),
    .Y(_0453_));
 sky130_fd_sc_hd__nor2_2 _1006_ (.A(\core.u_uart_rx.rx_state[1] ),
    .B(_0282_),
    .Y(_0454_));
 sky130_fd_sc_hd__nor2_2 _1007_ (.A(net17),
    .B(_0454_),
    .Y(_0455_));
 sky130_fd_sc_hd__or2_2 _1008_ (.A(net17),
    .B(_0454_),
    .X(_0456_));
 sky130_fd_sc_hd__nand2_2 _1009_ (.A(\core.u_uart_rx.rx_state[0] ),
    .B(\core.u_uart_rx.rx_state[1] ),
    .Y(_0457_));
 sky130_fd_sc_hd__nor2_2 _1010_ (.A(\core.u_uart_rx.rx_state[2] ),
    .B(_0457_),
    .Y(_0458_));
 sky130_fd_sc_hd__inv_2 _1011_ (.A(_0458_),
    .Y(_0459_));
 sky130_fd_sc_hd__nand2_2 _1012_ (.A(net13),
    .B(_0459_),
    .Y(_0460_));
 sky130_fd_sc_hd__a21o_2 _1013_ (.A1(net12),
    .A2(_0342_),
    .B1(_0456_),
    .X(_0461_));
 sky130_fd_sc_hd__or3b_2 _1014_ (.A(net27),
    .B(\core.cfg[6] ),
    .C_N(\core.u_uart_rx.rx_prev ),
    .X(_0462_));
 sky130_fd_sc_hd__nand3_2 _1015_ (.A(net22),
    .B(_0454_),
    .C(_0462_),
    .Y(_0463_));
 sky130_fd_sc_hd__and2_2 _1016_ (.A(_0461_),
    .B(_0463_),
    .X(_0464_));
 sky130_fd_sc_hd__or2_2 _1017_ (.A(_0280_),
    .B(_0305_),
    .X(_0465_));
 sky130_fd_sc_hd__o21ai_2 _1018_ (.A1(_0185_),
    .A2(net10),
    .B1(_0465_),
    .Y(_0466_));
 sky130_fd_sc_hd__and3_2 _1019_ (.A(_0316_),
    .B(_0464_),
    .C(_0465_),
    .X(_0467_));
 sky130_fd_sc_hd__nand2_2 _1020_ (.A(_0460_),
    .B(_0467_),
    .Y(_0468_));
 sky130_fd_sc_hd__o211a_2 _1021_ (.A1(net17),
    .A2(net12),
    .B1(_0315_),
    .C1(_0431_),
    .X(_0469_));
 sky130_fd_sc_hd__nand2_2 _1022_ (.A(_0463_),
    .B(_0469_),
    .Y(_0470_));
 sky130_fd_sc_hd__or3_2 _1023_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(\core.u_uart_rx.rx_idx[1] ),
    .C(net28),
    .X(_0471_));
 sky130_fd_sc_hd__mux2_1 _1024_ (.A0(net27),
    .A1(\core.rx_shift[0] ),
    .S(_0471_),
    .X(_0472_));
 sky130_fd_sc_hd__and2_2 _1025_ (.A(net13),
    .B(_0472_),
    .X(_0473_));
 sky130_fd_sc_hd__mux2_1 _1026_ (.A0(_0473_),
    .A1(\core.rx_shift[0] ),
    .S(_0468_),
    .X(_0124_));
 sky130_fd_sc_hd__or3_2 _1027_ (.A(_0174_),
    .B(\core.u_uart_rx.rx_idx[1] ),
    .C(net28),
    .X(_0474_));
 sky130_fd_sc_hd__mux2_1 _1028_ (.A0(net26),
    .A1(\core.rx_shift[1] ),
    .S(_0474_),
    .X(_0475_));
 sky130_fd_sc_hd__and2_2 _1029_ (.A(net13),
    .B(_0475_),
    .X(_0476_));
 sky130_fd_sc_hd__mux2_1 _1030_ (.A0(_0476_),
    .A1(\core.rx_shift[1] ),
    .S(_0468_),
    .X(_0125_));
 sky130_fd_sc_hd__or3_2 _1031_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(_0175_),
    .C(net28),
    .X(_0477_));
 sky130_fd_sc_hd__mux2_1 _1032_ (.A0(net27),
    .A1(\core.rx_shift[2] ),
    .S(_0477_),
    .X(_0478_));
 sky130_fd_sc_hd__and2_2 _1033_ (.A(net13),
    .B(_0478_),
    .X(_0479_));
 sky130_fd_sc_hd__mux2_1 _1034_ (.A0(_0479_),
    .A1(\core.rx_shift[2] ),
    .S(_0468_),
    .X(_0126_));
 sky130_fd_sc_hd__nand2_2 _1035_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(\core.u_uart_rx.rx_idx[1] ),
    .Y(_0480_));
 sky130_fd_sc_hd__nor2_2 _1036_ (.A(net28),
    .B(_0480_),
    .Y(_0481_));
 sky130_fd_sc_hd__or3_2 _1037_ (.A(net26),
    .B(net28),
    .C(_0480_),
    .X(_0482_));
 sky130_fd_sc_hd__o211a_2 _1038_ (.A1(\core.rx_shift[3] ),
    .A2(_0481_),
    .B1(_0482_),
    .C1(net13),
    .X(_0483_));
 sky130_fd_sc_hd__mux2_1 _1039_ (.A0(_0483_),
    .A1(\core.rx_shift[3] ),
    .S(_0468_),
    .X(_0127_));
 sky130_fd_sc_hd__or3b_2 _1040_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(\core.u_uart_rx.rx_idx[1] ),
    .C_N(net28),
    .X(_0484_));
 sky130_fd_sc_hd__mux2_1 _1041_ (.A0(net27),
    .A1(\core.rx_shift[4] ),
    .S(_0484_),
    .X(_0485_));
 sky130_fd_sc_hd__and2_2 _1042_ (.A(net13),
    .B(_0485_),
    .X(_0486_));
 sky130_fd_sc_hd__mux2_1 _1043_ (.A0(_0486_),
    .A1(\core.rx_shift[4] ),
    .S(_0468_),
    .X(_0128_));
 sky130_fd_sc_hd__and3_2 _1044_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(_0175_),
    .C(net28),
    .X(_0487_));
 sky130_fd_sc_hd__mux2_1 _1045_ (.A0(\core.rx_shift[5] ),
    .A1(net27),
    .S(_0487_),
    .X(_0488_));
 sky130_fd_sc_hd__and2_2 _1046_ (.A(_0455_),
    .B(_0488_),
    .X(_0489_));
 sky130_fd_sc_hd__mux2_1 _1047_ (.A0(_0489_),
    .A1(\core.rx_shift[5] ),
    .S(_0468_),
    .X(_0129_));
 sky130_fd_sc_hd__and3_2 _1048_ (.A(_0174_),
    .B(\core.u_uart_rx.rx_idx[1] ),
    .C(net28),
    .X(_0490_));
 sky130_fd_sc_hd__mux2_1 _1049_ (.A0(\core.rx_shift[6] ),
    .A1(net26),
    .S(_0490_),
    .X(_0491_));
 sky130_fd_sc_hd__and2_2 _1050_ (.A(net13),
    .B(_0491_),
    .X(_0492_));
 sky130_fd_sc_hd__mux2_1 _1051_ (.A0(_0492_),
    .A1(\core.rx_shift[6] ),
    .S(_0468_),
    .X(_0130_));
 sky130_fd_sc_hd__or3b_2 _1052_ (.A(_0480_),
    .B(net27),
    .C_N(\core.u_uart_rx.rx_idx[2] ),
    .X(_0493_));
 sky130_fd_sc_hd__a31o_2 _1053_ (.A1(\core.u_uart_rx.rx_idx[0] ),
    .A2(\core.u_uart_rx.rx_idx[1] ),
    .A3(\core.u_uart_rx.rx_idx[2] ),
    .B1(\core.rx_shift[7] ),
    .X(_0494_));
 sky130_fd_sc_hd__and3_2 _1054_ (.A(_0455_),
    .B(_0493_),
    .C(_0494_),
    .X(_0495_));
 sky130_fd_sc_hd__mux2_1 _1055_ (.A0(_0495_),
    .A1(\core.rx_shift[7] ),
    .S(_0468_),
    .X(_0131_));
 sky130_fd_sc_hd__o21a_2 _1056_ (.A1(\core.soft_reset ),
    .A2(_0453_),
    .B1(_0467_),
    .X(_0496_));
 sky130_fd_sc_hd__or2_2 _1057_ (.A(net26),
    .B(\core.u_uart_rx.rx_parity ),
    .X(_0497_));
 sky130_fd_sc_hd__nand2_2 _1058_ (.A(net26),
    .B(\core.u_uart_rx.rx_parity ),
    .Y(_0498_));
 sky130_fd_sc_hd__and3_2 _1059_ (.A(net13),
    .B(_0497_),
    .C(_0498_),
    .X(_0499_));
 sky130_fd_sc_hd__inv_2 _1060_ (.A(_0499_),
    .Y(_0500_));
 sky130_fd_sc_hd__mux2_1 _1061_ (.A0(\core.rx_parity_bad ),
    .A1(_0499_),
    .S(_0496_),
    .X(_0132_));
 sky130_fd_sc_hd__nand2_2 _1062_ (.A(\core.cfg[1] ),
    .B(_0175_),
    .Y(_0501_));
 sky130_fd_sc_hd__nand2_2 _1063_ (.A(\core.cfg[0] ),
    .B(_0174_),
    .Y(_0502_));
 sky130_fd_sc_hd__o221a_2 _1064_ (.A1(\core.cfg[0] ),
    .A2(_0174_),
    .B1(_0175_),
    .B2(\core.cfg[1] ),
    .C1(net28),
    .X(_0503_));
 sky130_fd_sc_hd__a31o_2 _1065_ (.A1(_0501_),
    .A2(_0502_),
    .A3(_0503_),
    .B1(_0459_),
    .X(_0504_));
 sky130_fd_sc_hd__inv_2 _1066_ (.A(_0504_),
    .Y(_0505_));
 sky130_fd_sc_hd__o32a_2 _1067_ (.A1(_0338_),
    .A2(_0340_),
    .A3(_0456_),
    .B1(_0504_),
    .B2(net17),
    .X(_0506_));
 sky130_fd_sc_hd__nand2_2 _1068_ (.A(\core.u_uart_rx.rx_state[1] ),
    .B(_0281_),
    .Y(_0507_));
 sky130_fd_sc_hd__o221a_2 _1069_ (.A1(\core.cfg[3] ),
    .A2(_0457_),
    .B1(_0507_),
    .B2(net26),
    .C1(_0169_),
    .X(_0508_));
 sky130_fd_sc_hd__a21oi_2 _1070_ (.A1(\core.u_uart_rx.rx_state[2] ),
    .A2(_0453_),
    .B1(_0458_),
    .Y(_0509_));
 sky130_fd_sc_hd__a21oi_2 _1071_ (.A1(_0507_),
    .A2(_0509_),
    .B1(_0508_),
    .Y(_0510_));
 sky130_fd_sc_hd__and3_2 _1072_ (.A(net9),
    .B(_0431_),
    .C(_0510_),
    .X(_0511_));
 sky130_fd_sc_hd__or3b_2 _1073_ (.A(_0185_),
    .B(net10),
    .C_N(_0465_),
    .X(_0512_));
 sky130_fd_sc_hd__o311a_2 _1074_ (.A1(net11),
    .A2(_0430_),
    .A3(_0464_),
    .B1(_0506_),
    .C1(_0512_),
    .X(_0513_));
 sky130_fd_sc_hd__mux2_1 _1075_ (.A0(\core.u_uart_rx.rx_state[0] ),
    .A1(_0511_),
    .S(_0513_),
    .X(_0133_));
 sky130_fd_sc_hd__a21oi_2 _1076_ (.A1(net26),
    .A2(\core.u_uart_rx.rx_state[1] ),
    .B1(_0282_),
    .Y(_0514_));
 sky130_fd_sc_hd__and3_2 _1077_ (.A(net9),
    .B(_0431_),
    .C(_0514_),
    .X(_0515_));
 sky130_fd_sc_hd__mux2_1 _1078_ (.A0(\core.u_uart_rx.rx_state[1] ),
    .A1(_0515_),
    .S(_0513_),
    .X(_0134_));
 sky130_fd_sc_hd__nor2_2 _1079_ (.A(\core.soft_reset ),
    .B(_0509_),
    .Y(_0516_));
 sky130_fd_sc_hd__mux2_1 _1080_ (.A0(\core.u_uart_rx.rx_state[2] ),
    .A1(_0516_),
    .S(_0513_),
    .X(_0135_));
 sky130_fd_sc_hd__and3_2 _1081_ (.A(net10),
    .B(_0342_),
    .C(_0505_),
    .X(_0517_));
 sky130_fd_sc_hd__nand2b_2 _1082_ (.A_N(_0466_),
    .B(_0463_),
    .Y(_0518_));
 sky130_fd_sc_hd__o21bai_2 _1083_ (.A1(_0456_),
    .A2(_0517_),
    .B1_N(_0470_),
    .Y(_0519_));
 sky130_fd_sc_hd__nor2_2 _1084_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(_0456_),
    .Y(_0520_));
 sky130_fd_sc_hd__mux2_1 _1085_ (.A0(_0520_),
    .A1(\core.u_uart_rx.rx_idx[0] ),
    .S(_0519_),
    .X(_0136_));
 sky130_fd_sc_hd__o21a_2 _1086_ (.A1(_0519_),
    .A2(_0520_),
    .B1(\core.u_uart_rx.rx_idx[1] ),
    .X(_0521_));
 sky130_fd_sc_hd__nor2_2 _1087_ (.A(_0456_),
    .B(_0466_),
    .Y(_0522_));
 sky130_fd_sc_hd__and4_2 _1088_ (.A(\core.u_uart_rx.rx_idx[0] ),
    .B(_0175_),
    .C(_0517_),
    .D(_0522_),
    .X(_0523_));
 sky130_fd_sc_hd__or2_2 _1089_ (.A(_0521_),
    .B(_0523_),
    .X(_0137_));
 sky130_fd_sc_hd__and2_2 _1090_ (.A(net13),
    .B(_0480_),
    .X(_0524_));
 sky130_fd_sc_hd__o21a_2 _1091_ (.A1(_0519_),
    .A2(_0524_),
    .B1(net28),
    .X(_0525_));
 sky130_fd_sc_hd__a31o_2 _1092_ (.A1(_0481_),
    .A2(_0517_),
    .A3(_0522_),
    .B1(_0525_),
    .X(_0138_));
 sky130_fd_sc_hd__mux2_1 _1093_ (.A0(_0522_),
    .A1(_0470_),
    .S(\core.u_uart_rx.rx_phase[0] ),
    .X(_0139_));
 sky130_fd_sc_hd__o211a_2 _1094_ (.A1(\core.u_uart_rx.rx_phase[0] ),
    .A2(_0456_),
    .B1(_0463_),
    .C1(_0469_),
    .X(_0526_));
 sky130_fd_sc_hd__nor2_2 _1095_ (.A(_0173_),
    .B(_0526_),
    .Y(_0527_));
 sky130_fd_sc_hd__a31o_2 _1096_ (.A1(\core.u_uart_rx.rx_phase[0] ),
    .A2(_0173_),
    .A3(_0522_),
    .B1(_0527_),
    .X(_0140_));
 sky130_fd_sc_hd__and2_2 _1097_ (.A(_0341_),
    .B(_0455_),
    .X(_0528_));
 sky130_fd_sc_hd__a21o_2 _1098_ (.A1(\core.u_uart_rx.rx_phase[0] ),
    .A2(\core.u_uart_rx.rx_phase[1] ),
    .B1(\core.u_uart_rx.rx_phase[2] ),
    .X(_0529_));
 sky130_fd_sc_hd__and3_2 _1099_ (.A(_0469_),
    .B(_0528_),
    .C(_0529_),
    .X(_0530_));
 sky130_fd_sc_hd__a21o_2 _1100_ (.A1(\core.u_uart_rx.rx_phase[2] ),
    .A2(_0470_),
    .B1(_0530_),
    .X(_0141_));
 sky130_fd_sc_hd__o21a_2 _1101_ (.A1(_0470_),
    .A2(_0528_),
    .B1(\core.u_uart_rx.rx_phase[3] ),
    .X(_0531_));
 sky130_fd_sc_hd__a21o_2 _1102_ (.A1(_0342_),
    .A2(_0522_),
    .B1(_0531_),
    .X(_0142_));
 sky130_fd_sc_hd__or2_2 _1103_ (.A(net26),
    .B(\core.soft_reset ),
    .X(_0532_));
 sky130_fd_sc_hd__mux2_1 _1104_ (.A0(\core.u_uart_rx.rx_prev ),
    .A1(_0532_),
    .S(_0512_),
    .X(_0143_));
 sky130_fd_sc_hd__nor2_2 _1105_ (.A(\core.cfg[4] ),
    .B(\core.soft_reset ),
    .Y(_0533_));
 sky130_fd_sc_hd__nand2_2 _1106_ (.A(_0454_),
    .B(_0533_),
    .Y(_0534_));
 sky130_fd_sc_hd__and4_2 _1107_ (.A(_0460_),
    .B(_0467_),
    .C(_0500_),
    .D(_0534_),
    .X(_0535_));
 sky130_fd_sc_hd__a21oi_2 _1108_ (.A1(_0179_),
    .A2(_0468_),
    .B1(_0535_),
    .Y(_0144_));
 sky130_fd_sc_hd__and4b_2 _1109_ (.A_N(net26),
    .B(net10),
    .C(_0339_),
    .D(_0342_),
    .X(_0536_));
 sky130_fd_sc_hd__o22a_2 _1110_ (.A1(_0455_),
    .A2(_0518_),
    .B1(_0536_),
    .B2(\core.u_uart_rx.rx_stop_bad ),
    .X(_0145_));
 sky130_fd_sc_hd__a41o_2 _1111_ (.A1(\core.cfg[2] ),
    .A2(net10),
    .A3(_0339_),
    .A4(_0342_),
    .B1(\core.u_uart_rx.rx_second_stop ),
    .X(_0537_));
 sky130_fd_sc_hd__o21a_2 _1112_ (.A1(net13),
    .A2(_0518_),
    .B1(_0537_),
    .X(_0146_));
 sky130_fd_sc_hd__nor2_2 _1113_ (.A(\core.u_uart_tx.tx_state[3] ),
    .B(net17),
    .Y(_0538_));
 sky130_fd_sc_hd__or2_2 _1114_ (.A(\core.u_uart_tx.tx_state[3] ),
    .B(_0258_),
    .X(_0539_));
 sky130_fd_sc_hd__o2bb2a_2 _1115_ (.A1_N(\core.tx_done ),
    .A2_N(net22),
    .B1(net12),
    .B2(_0539_),
    .X(_0540_));
 sky130_fd_sc_hd__nand2_2 _1116_ (.A(_0275_),
    .B(_0540_),
    .Y(_0541_));
 sky130_fd_sc_hd__inv_2 _1117_ (.A(_0541_),
    .Y(_0542_));
 sky130_fd_sc_hd__nor2_2 _1118_ (.A(_0192_),
    .B(_0539_),
    .Y(_0543_));
 sky130_fd_sc_hd__nor2_2 _1119_ (.A(_0541_),
    .B(_0543_),
    .Y(_0544_));
 sky130_fd_sc_hd__o41a_2 _1120_ (.A1(\core.u_uart_tx.tx_state[1] ),
    .A2(\core.u_uart_tx.tx_state[5] ),
    .A3(\core.u_uart_tx.tx_state[2] ),
    .A4(_0539_),
    .B1(_0544_),
    .X(_0545_));
 sky130_fd_sc_hd__nand2_2 _1121_ (.A(\core.u_uart_tx.tx_idx[0] ),
    .B(\core.u_uart_tx.tx_idx[1] ),
    .Y(_0546_));
 sky130_fd_sc_hd__nand2_2 _1122_ (.A(\core.u_uart_tx.tx_idx[2] ),
    .B(_0546_),
    .Y(_0547_));
 sky130_fd_sc_hd__or2_2 _1123_ (.A(\core.u_uart_tx.tx_idx[2] ),
    .B(_0546_),
    .X(_0548_));
 sky130_fd_sc_hd__o21a_2 _1124_ (.A1(\core.tx_data[4] ),
    .A2(_0548_),
    .B1(_0547_),
    .X(_0549_));
 sky130_fd_sc_hd__or2_2 _1125_ (.A(\core.u_uart_tx.tx_idx[0] ),
    .B(\core.u_uart_tx.tx_idx[1] ),
    .X(_0550_));
 sky130_fd_sc_hd__nor2_2 _1126_ (.A(_0163_),
    .B(\core.tx_data[7] ),
    .Y(_0551_));
 sky130_fd_sc_hd__a2bb2o_2 _1127_ (.A1_N(\core.u_uart_tx.tx_idx[0] ),
    .A2_N(_0551_),
    .B1(\core.tx_data[6] ),
    .B2(_0163_),
    .X(_0552_));
 sky130_fd_sc_hd__o21a_2 _1128_ (.A1(\core.tx_data[5] ),
    .A2(_0550_),
    .B1(_0552_),
    .X(_0553_));
 sky130_fd_sc_hd__and2_2 _1129_ (.A(_0163_),
    .B(\core.tx_data[2] ),
    .X(_0554_));
 sky130_fd_sc_hd__o21ba_2 _1130_ (.A1(_0163_),
    .A2(\core.tx_data[3] ),
    .B1_N(\core.u_uart_tx.tx_idx[0] ),
    .X(_0555_));
 sky130_fd_sc_hd__o22a_2 _1131_ (.A1(\core.tx_data[1] ),
    .A2(_0550_),
    .B1(_0554_),
    .B2(_0555_),
    .X(_0556_));
 sky130_fd_sc_hd__nand2_2 _1132_ (.A(_0547_),
    .B(_0548_),
    .Y(_0557_));
 sky130_fd_sc_hd__a211o_2 _1133_ (.A1(\core.u_uart_tx.tx_idx[2] ),
    .A2(\core.tx_data[0] ),
    .B1(_0556_),
    .C1(_0557_),
    .X(_0558_));
 sky130_fd_sc_hd__o211a_2 _1134_ (.A1(_0549_),
    .A2(_0553_),
    .B1(_0558_),
    .C1(\core.u_uart_tx.tx_state[5] ),
    .X(_0559_));
 sky130_fd_sc_hd__o32a_2 _1135_ (.A1(\core.u_uart_tx.tx_parity ),
    .A2(_0161_),
    .A3(_0189_),
    .B1(_0272_),
    .B2(_0559_),
    .X(_0560_));
 sky130_fd_sc_hd__and2_2 _1136_ (.A(_0160_),
    .B(\core.tx_data[0] ),
    .X(_0561_));
 sky130_fd_sc_hd__or4_2 _1137_ (.A(\core.u_uart_tx.tx_state[1] ),
    .B(_0258_),
    .C(_0560_),
    .D(_0561_),
    .X(_0562_));
 sky130_fd_sc_hd__and2_2 _1138_ (.A(_0274_),
    .B(_0562_),
    .X(_0563_));
 sky130_fd_sc_hd__mux2_1 _1139_ (.A0(\core.tx ),
    .A1(_0563_),
    .S(_0545_),
    .X(_0147_));
 sky130_fd_sc_hd__and2_2 _1140_ (.A(_0272_),
    .B(_0538_),
    .X(_0564_));
 sky130_fd_sc_hd__inv_2 _1141_ (.A(_0564_),
    .Y(_0565_));
 sky130_fd_sc_hd__a2111o_2 _1142_ (.A1(_0160_),
    .A2(_0538_),
    .B1(_0541_),
    .C1(_0543_),
    .D1(_0564_),
    .X(_0566_));
 sky130_fd_sc_hd__nor2_2 _1143_ (.A(_0539_),
    .B(_0566_),
    .Y(_0567_));
 sky130_fd_sc_hd__mux2_1 _1144_ (.A0(_0567_),
    .A1(_0566_),
    .S(\core.u_uart_tx.tx_idx[0] ),
    .X(_0148_));
 sky130_fd_sc_hd__and3_2 _1145_ (.A(_0538_),
    .B(_0546_),
    .C(_0550_),
    .X(_0568_));
 sky130_fd_sc_hd__mux2_1 _1146_ (.A0(_0568_),
    .A1(\core.u_uart_tx.tx_idx[1] ),
    .S(_0566_),
    .X(_0149_));
 sky130_fd_sc_hd__and2b_2 _1147_ (.A_N(_0566_),
    .B(_0557_),
    .X(_0569_));
 sky130_fd_sc_hd__a22o_2 _1148_ (.A1(\core.u_uart_tx.tx_idx[2] ),
    .A2(_0566_),
    .B1(_0569_),
    .B2(_0538_),
    .X(_0150_));
 sky130_fd_sc_hd__o21ai_2 _1149_ (.A1(\core.u_uart_tx.tx_phase[0] ),
    .A2(_0539_),
    .B1(_0542_),
    .Y(_0570_));
 sky130_fd_sc_hd__o21a_2 _1150_ (.A1(\core.u_uart_tx.tx_phase[0] ),
    .A2(_0542_),
    .B1(_0570_),
    .X(_0151_));
 sky130_fd_sc_hd__and3_2 _1151_ (.A(\core.u_uart_tx.tx_phase[0] ),
    .B(_0538_),
    .C(_0540_),
    .X(_0571_));
 sky130_fd_sc_hd__mux2_1 _1152_ (.A0(_0571_),
    .A1(_0570_),
    .S(\core.u_uart_tx.tx_phase[1] ),
    .X(_0152_));
 sky130_fd_sc_hd__a21oi_2 _1153_ (.A1(\core.u_uart_tx.tx_phase[0] ),
    .A2(\core.u_uart_tx.tx_phase[1] ),
    .B1(\core.u_uart_tx.tx_phase[2] ),
    .Y(_0572_));
 sky130_fd_sc_hd__nor2_2 _1154_ (.A(_0190_),
    .B(_0572_),
    .Y(_0573_));
 sky130_fd_sc_hd__a32o_2 _1155_ (.A1(_0538_),
    .A2(_0540_),
    .A3(_0573_),
    .B1(_0541_),
    .B2(\core.u_uart_tx.tx_phase[2] ),
    .X(_0153_));
 sky130_fd_sc_hd__nor2_2 _1156_ (.A(_0191_),
    .B(_0541_),
    .Y(_0574_));
 sky130_fd_sc_hd__o21ba_2 _1157_ (.A1(\core.u_uart_tx.tx_phase[3] ),
    .A2(_0574_),
    .B1_N(_0544_),
    .X(_0154_));
 sky130_fd_sc_hd__o311a_2 _1158_ (.A1(\core.u_uart_tx.tx_state[5] ),
    .A2(\core.u_uart_tx.tx_state[2] ),
    .A3(_0539_),
    .B1(_0544_),
    .C1(_0565_),
    .X(_0575_));
 sky130_fd_sc_hd__or3_2 _1159_ (.A(\core.u_uart_tx.tx_parity ),
    .B(_0559_),
    .C(_0561_),
    .X(_0576_));
 sky130_fd_sc_hd__o21ai_2 _1160_ (.A1(_0559_),
    .A2(_0561_),
    .B1(\core.u_uart_tx.tx_parity ),
    .Y(_0577_));
 sky130_fd_sc_hd__a32o_2 _1161_ (.A1(_0538_),
    .A2(_0576_),
    .A3(_0577_),
    .B1(_0533_),
    .B2(\core.u_uart_tx.tx_state[3] ),
    .X(_0578_));
 sky130_fd_sc_hd__mux2_1 _1162_ (.A0(\core.u_uart_tx.tx_parity ),
    .A1(_0578_),
    .S(_0575_),
    .X(_0155_));
 sky130_fd_sc_hd__a31o_2 _1163_ (.A1(\core.cfg[2] ),
    .A2(_0178_),
    .A3(\core.u_uart_tx.tx_state[4] ),
    .B1(_0539_),
    .X(_0579_));
 sky130_fd_sc_hd__a21oi_2 _1164_ (.A1(_0544_),
    .A2(_0579_),
    .B1(\core.u_uart_tx.tx_second_stop ),
    .Y(_0580_));
 sky130_fd_sc_hd__a21oi_2 _1165_ (.A1(_0539_),
    .A2(_0542_),
    .B1(_0580_),
    .Y(_0156_));
 sky130_fd_sc_hd__dfrtp_2 _1166_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0025_),
    .RESET_B(net55),
    .Q(\bridge.response[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1167_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0026_),
    .RESET_B(net55),
    .Q(\bridge.response[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1168_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0027_),
    .RESET_B(net55),
    .Q(\bridge.response[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1169_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0028_),
    .RESET_B(net55),
    .Q(\bridge.response[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1170_ (.CLK(clknet_5_18__leaf_clk),
    .D(_0029_),
    .RESET_B(net101),
    .Q(\bridge.response[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1171_ (.CLK(clknet_5_18__leaf_clk),
    .D(_0030_),
    .RESET_B(net101),
    .Q(\bridge.response[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1172_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0031_),
    .RESET_B(net101),
    .Q(\bridge.response[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1173_ (.CLK(clknet_5_18__leaf_clk),
    .D(_0032_),
    .RESET_B(net55),
    .Q(\bridge.response[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1174_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0033_),
    .RESET_B(net101),
    .Q(\bridge.response[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1175_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0034_),
    .RESET_B(net101),
    .Q(\bridge.response[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1176_ (.CLK(clknet_5_28__leaf_clk),
    .D(_0035_),
    .RESET_B(net101),
    .Q(\bridge.response[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1177_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0036_),
    .RESET_B(net101),
    .Q(\bridge.response[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1178_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0037_),
    .RESET_B(net56),
    .Q(\bridge.response[12] ));
 sky130_fd_sc_hd__dfrtp_2 _1179_ (.CLK(clknet_5_28__leaf_clk),
    .D(_0038_),
    .RESET_B(net56),
    .Q(\bridge.response[13] ));
 sky130_fd_sc_hd__dfrtp_2 _1180_ (.CLK(clknet_5_28__leaf_clk),
    .D(_0039_),
    .RESET_B(net56),
    .Q(\bridge.response[14] ));
 sky130_fd_sc_hd__dfrtp_2 _1181_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0040_),
    .RESET_B(net59),
    .Q(\bridge.response[15] ));
 sky130_fd_sc_hd__dfrtp_2 _1182_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0041_),
    .RESET_B(net102),
    .Q(\bridge.paddr[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1183_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0042_),
    .RESET_B(net102),
    .Q(\bridge.paddr[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1184_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0043_),
    .RESET_B(net102),
    .Q(\bridge.paddr[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1185_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0044_),
    .RESET_B(net102),
    .Q(\bridge.paddr[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1186_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0045_),
    .RESET_B(net102),
    .Q(\bridge.command_bits[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1187_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0046_),
    .RESET_B(net102),
    .Q(\bridge.command_bits[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1188_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0047_),
    .RESET_B(net102),
    .Q(\bridge.command_bits[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1189_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0048_),
    .RESET_B(net53),
    .Q(\bridge.command_bits[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1190_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0049_),
    .RESET_B(net53),
    .Q(\bridge.command_bits[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1191_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0050_),
    .RESET_B(net53),
    .Q(\bridge.command_bits[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1192_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0051_),
    .RESET_B(net58),
    .Q(\bridge.command_bits[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1193_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0052_),
    .RESET_B(net58),
    .Q(\bridge.cmd_error ));
 sky130_fd_sc_hd__dfrtp_2 _1194_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0053_),
    .RESET_B(net53),
    .Q(\bridge.apb_error ));
 sky130_fd_sc_hd__dfrtp_2 _1195_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0054_),
    .RESET_B(net53),
    .Q(\bridge.miso_bit ));
 sky130_fd_sc_hd__dfrtp_2 _1196_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0055_),
    .RESET_B(net58),
    .Q(\bridge.pwrite ));
 sky130_fd_sc_hd__dfrtp_2 _1197_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0056_),
    .RESET_B(net52),
    .Q(\bridge.pwdata[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1198_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0057_),
    .RESET_B(net55),
    .Q(\bridge.pwdata[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1199_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0058_),
    .RESET_B(net55),
    .Q(\bridge.pwdata[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1200_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0059_),
    .RESET_B(net47),
    .Q(\bridge.pwdata[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1201_ (.CLK(clknet_5_18__leaf_clk),
    .D(_0060_),
    .RESET_B(net55),
    .Q(\bridge.pwdata[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1202_ (.CLK(clknet_5_18__leaf_clk),
    .D(_0061_),
    .RESET_B(net46),
    .Q(\bridge.pwdata[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1203_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0062_),
    .RESET_B(net37),
    .Q(\bridge.pwdata[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1204_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0063_),
    .RESET_B(net47),
    .Q(\bridge.pwdata[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1205_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0064_),
    .RESET_B(net47),
    .Q(\bridge.pwdata[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1206_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0065_),
    .RESET_B(net47),
    .Q(\bridge.pwdata[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1207_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0066_),
    .RESET_B(net50),
    .Q(\bridge.pwdata[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1208_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0067_),
    .RESET_B(net50),
    .Q(\bridge.pwdata[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1209_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0068_),
    .RESET_B(net50),
    .Q(\bridge.pwdata[12] ));
 sky130_fd_sc_hd__dfrtp_2 _1210_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0069_),
    .RESET_B(net50),
    .Q(\bridge.pwdata[13] ));
 sky130_fd_sc_hd__dfrtp_2 _1211_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0070_),
    .RESET_B(net50),
    .Q(\bridge.pwdata[14] ));
 sky130_fd_sc_hd__dfrtp_2 _1212_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0071_),
    .RESET_B(net49),
    .Q(\bridge.pwdata[15] ));
 sky130_fd_sc_hd__dfrtp_2 _1213_ (.CLK(clknet_5_28__leaf_clk),
    .D(_0072_),
    .RESET_B(net57),
    .Q(\bridge.bit_count[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1214_ (.CLK(clknet_5_28__leaf_clk),
    .D(_0073_),
    .RESET_B(net99),
    .Q(\bridge.bit_count[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1215_ (.CLK(clknet_5_28__leaf_clk),
    .D(_0074_),
    .RESET_B(net99),
    .Q(\bridge.bit_count[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1216_ (.CLK(clknet_5_29__leaf_clk),
    .D(_0075_),
    .RESET_B(net57),
    .Q(\bridge.bit_count[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1217_ (.CLK(clknet_5_29__leaf_clk),
    .D(_0076_),
    .RESET_B(net99),
    .Q(\bridge.bit_count[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1218_ (.CLK(clknet_5_29__leaf_clk),
    .D(_0077_),
    .RESET_B(net99),
    .Q(\bridge.bit_count[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1219_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0078_),
    .RESET_B(net45),
    .Q(\core.tx_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1220_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0079_),
    .RESET_B(net45),
    .Q(\core.tx_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1221_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0080_),
    .RESET_B(net45),
    .Q(\core.tx_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1222_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0081_),
    .RESET_B(net45),
    .Q(\core.tx_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1223_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0082_),
    .RESET_B(net45),
    .Q(\core.tx_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1224_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0083_),
    .RESET_B(net45),
    .Q(\core.tx_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1225_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0084_),
    .RESET_B(net45),
    .Q(\core.tx_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1226_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0085_),
    .RESET_B(net45),
    .Q(\core.tx_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1227_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0086_),
    .RESET_B(net41),
    .Q(\core.cfg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1228_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0087_),
    .RESET_B(net41),
    .Q(\core.cfg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1229_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0088_),
    .RESET_B(net41),
    .Q(\core.cfg[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1230_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0089_),
    .RESET_B(net34),
    .Q(\core.cfg[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1231_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0090_),
    .RESET_B(net38),
    .Q(\core.cfg[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1232_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0091_),
    .RESET_B(net38),
    .Q(\core.cfg[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1233_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0092_),
    .RESET_B(net38),
    .Q(\core.cfg[6] ));
 sky130_fd_sc_hd__dfstp_2 _1234_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0093_),
    .SET_B(net50),
    .Q(\core.baud[12] ));
 sky130_fd_sc_hd__dfrtp_2 _1235_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0094_),
    .RESET_B(net59),
    .Q(\core.baud[13] ));
 sky130_fd_sc_hd__dfrtp_2 _1236_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0095_),
    .RESET_B(net59),
    .Q(\core.baud[14] ));
 sky130_fd_sc_hd__dfstp_2 _1237_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0096_),
    .SET_B(net60),
    .Q(\core.baud[15] ));
 sky130_fd_sc_hd__dfstp_2 _1238_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0097_),
    .SET_B(net47),
    .Q(\core.baud[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1239_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0098_),
    .RESET_B(net55),
    .Q(\core.baud[1] ));
 sky130_fd_sc_hd__dfstp_2 _1240_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0099_),
    .SET_B(net47),
    .Q(\core.baud[2] ));
 sky130_fd_sc_hd__dfstp_2 _1241_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0100_),
    .SET_B(net47),
    .Q(\core.baud[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1242_ (.CLK(clknet_5_18__leaf_clk),
    .D(_0101_),
    .RESET_B(net47),
    .Q(\core.baud[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1243_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0102_),
    .RESET_B(net104),
    .Q(\core.baud[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1244_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0103_),
    .RESET_B(net38),
    .Q(\core.baud[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1245_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0104_),
    .RESET_B(net47),
    .Q(\core.baud[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1246_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0105_),
    .RESET_B(net104),
    .Q(\core.baud[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1247_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0106_),
    .RESET_B(net50),
    .Q(\core.baud[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1248_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0107_),
    .RESET_B(net50),
    .Q(\core.baud[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1249_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0108_),
    .RESET_B(net50),
    .Q(\core.baud[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1250_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0109_),
    .RESET_B(net41),
    .Q(\core.ier[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1251_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0110_),
    .RESET_B(net41),
    .Q(\core.ier[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1252_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0111_),
    .RESET_B(net41),
    .Q(\core.ier[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1253_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0112_),
    .RESET_B(net35),
    .Q(\core.u_apb_regs.rx_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1254_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0113_),
    .RESET_B(net33),
    .Q(\core.u_apb_regs.rx_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1255_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0114_),
    .RESET_B(net35),
    .Q(\core.u_apb_regs.rx_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1256_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0115_),
    .RESET_B(net33),
    .Q(\core.u_apb_regs.rx_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1257_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0116_),
    .RESET_B(net36),
    .Q(\core.u_apb_regs.rx_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1258_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0117_),
    .RESET_B(net36),
    .Q(\core.u_apb_regs.rx_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1259_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0118_),
    .RESET_B(net33),
    .Q(\core.u_apb_regs.rx_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1260_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0119_),
    .RESET_B(net36),
    .Q(\core.u_apb_regs.rx_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1261_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0120_),
    .RESET_B(net60),
    .Q(\core.u_baud_timing.baud_acc[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1262_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0121_),
    .RESET_B(net51),
    .Q(\core.u_baud_timing.baud_acc[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1263_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0122_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_acc[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1264_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0123_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_acc[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1265_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0124_),
    .RESET_B(net38),
    .Q(\core.rx_shift[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1266_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0125_),
    .RESET_B(net33),
    .Q(\core.rx_shift[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1267_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0126_),
    .RESET_B(net38),
    .Q(\core.rx_shift[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1268_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0127_),
    .RESET_B(net33),
    .Q(\core.rx_shift[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1269_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0128_),
    .RESET_B(net36),
    .Q(\core.rx_shift[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1270_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0129_),
    .RESET_B(net38),
    .Q(\core.rx_shift[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1271_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0130_),
    .RESET_B(net33),
    .Q(\core.rx_shift[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1272_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0131_),
    .RESET_B(net38),
    .Q(\core.rx_shift[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1273_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0132_),
    .RESET_B(net106),
    .Q(\core.rx_parity_bad ));
 sky130_fd_sc_hd__dfrtp_2 _1274_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0133_),
    .RESET_B(net106),
    .Q(\core.u_uart_rx.rx_state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1275_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0134_),
    .RESET_B(net106),
    .Q(\core.u_uart_rx.rx_state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1276_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0135_),
    .RESET_B(net106),
    .Q(\core.u_uart_rx.rx_state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1277_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0136_),
    .RESET_B(net33),
    .Q(\core.u_uart_rx.rx_idx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1278_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0137_),
    .RESET_B(net33),
    .Q(\core.u_uart_rx.rx_idx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1279_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0138_),
    .RESET_B(net33),
    .Q(\core.u_uart_rx.rx_idx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1280_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0139_),
    .RESET_B(net36),
    .Q(\core.u_uart_rx.rx_phase[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1281_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0140_),
    .RESET_B(net36),
    .Q(\core.u_uart_rx.rx_phase[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1282_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0141_),
    .RESET_B(net36),
    .Q(\core.u_uart_rx.rx_phase[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1283_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0142_),
    .RESET_B(net32),
    .Q(\core.u_uart_rx.rx_phase[3] ));
 sky130_fd_sc_hd__dfstp_2 _1284_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0143_),
    .SET_B(net106),
    .Q(\core.u_uart_rx.rx_prev ));
 sky130_fd_sc_hd__dfrtp_2 _1285_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0144_),
    .RESET_B(net106),
    .Q(\core.u_uart_rx.rx_parity ));
 sky130_fd_sc_hd__dfrtp_2 _1286_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0145_),
    .RESET_B(net36),
    .Q(\core.u_uart_rx.rx_stop_bad ));
 sky130_fd_sc_hd__dfrtp_2 _1287_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0146_),
    .RESET_B(net106),
    .Q(\core.u_uart_rx.rx_second_stop ));
 sky130_fd_sc_hd__dfstp_2 _1288_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0147_),
    .SET_B(net105),
    .Q(\core.tx ));
 sky130_fd_sc_hd__dfrtp_2 _1289_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0148_),
    .RESET_B(net105),
    .Q(\core.u_uart_tx.tx_idx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1290_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0149_),
    .RESET_B(net105),
    .Q(\core.u_uart_tx.tx_idx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1291_ (.CLK(clknet_5_15__leaf_clk),
    .D(_0150_),
    .RESET_B(net105),
    .Q(\core.u_uart_tx.tx_idx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1292_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0151_),
    .RESET_B(net41),
    .Q(\core.u_uart_tx.tx_phase[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1293_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0152_),
    .RESET_B(net41),
    .Q(\core.u_uart_tx.tx_phase[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1294_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0153_),
    .RESET_B(net40),
    .Q(\core.u_uart_tx.tx_phase[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1295_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0154_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_phase[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1296_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0155_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_parity ));
 sky130_fd_sc_hd__dfrtp_2 _1297_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0156_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_second_stop ));
 sky130_fd_sc_hd__dfstp_2 _1298_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0000_),
    .SET_B(net41),
    .Q(\core.tx_done ));
 sky130_fd_sc_hd__dfrtp_2 _1299_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0001_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1300_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0002_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1301_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0003_),
    .RESET_B(net105),
    .Q(\core.u_uart_tx.tx_state[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1302_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0004_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_state[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1303_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0005_),
    .RESET_B(net42),
    .Q(\core.u_uart_tx.tx_state[5] ));
 sky130_fd_sc_hd__dfstp_2 _1304_ (.CLK(clknet_5_15__leaf_clk),
    .D(net),
    .SET_B(net43),
    .Q(\core.u_rts_ctrl.reset_pending ));
 sky130_fd_sc_hd__conb_1 _1304__62 (.LO(net));
 sky130_fd_sc_hd__dfrtp_2 _1305_ (.CLK(clknet_5_15__leaf_clk),
    .D(_0024_),
    .RESET_B(net105),
    .Q(\core.irq ));
 sky130_fd_sc_hd__dfrtp_2 _1306_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0012_),
    .RESET_B(net104),
    .Q(\core.u_baud_timing.baud_count[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1307_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0015_),
    .RESET_B(net104),
    .Q(\core.u_baud_timing.baud_count[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1308_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0016_),
    .RESET_B(net104),
    .Q(\core.u_baud_timing.baud_count[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1309_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0017_),
    .RESET_B(net104),
    .Q(\core.u_baud_timing.baud_count[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1310_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0018_),
    .RESET_B(net104),
    .Q(\core.u_baud_timing.baud_count[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1311_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0019_),
    .RESET_B(net104),
    .Q(\core.u_baud_timing.baud_count[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1312_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0020_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_count[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1313_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0021_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_count[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1314_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0022_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_count[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1315_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0023_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_count[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1316_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0013_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_count[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1317_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0014_),
    .RESET_B(net103),
    .Q(\core.u_baud_timing.baud_count[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1318_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0008_),
    .RESET_B(net39),
    .Q(\core.frame_err ));
 sky130_fd_sc_hd__dfrtp_2 _1319_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0011_),
    .RESET_B(net39),
    .Q(\core.rx_done ));
 sky130_fd_sc_hd__dfrtp_2 _1320_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0010_),
    .RESET_B(net39),
    .Q(\core.parity_err ));
 sky130_fd_sc_hd__dfrtp_2 _1321_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0009_),
    .RESET_B(net39),
    .Q(\core.overrun ));
 sky130_fd_sc_hd__dfrtp_2 _1322_ (.CLK(clknet_5_15__leaf_clk),
    .D(\core.soft_reset ),
    .RESET_B(net105),
    .Q(\core.reset_hold ));
 sky130_fd_sc_hd__dfstp_2 _1323_ (.CLK(clknet_5_31__leaf_clk),
    .D(net3),
    .SET_B(net58),
    .Q(\core.u_cts_sync.meta ));
 sky130_fd_sc_hd__dfstp_2 _1324_ (.CLK(clknet_5_15__leaf_clk),
    .D(net80),
    .SET_B(net43),
    .Q(\core.cts_sync ));
 sky130_fd_sc_hd__dfstp_2 _1325_ (.CLK(clknet_5_31__leaf_clk),
    .D(net2),
    .SET_B(net99),
    .Q(\core.u_rx_sync.meta ));
 sky130_fd_sc_hd__dfstp_2 _1326_ (.CLK(clknet_5_26__leaf_clk),
    .D(net82),
    .SET_B(net44),
    .Q(\core.rx_sync ));
 sky130_fd_sc_hd__dfstp_2 _1327_ (.CLK(clknet_5_31__leaf_clk),
    .D(net4),
    .SET_B(net99),
    .Q(\bridge.cs_meta ));
 sky130_fd_sc_hd__dfrtp_2 _1328_ (.CLK(clknet_5_29__leaf_clk),
    .D(net81),
    .RESET_B(net99),
    .Q(\bridge.sclk_prev ));
 sky130_fd_sc_hd__dfrtp_2 _1329_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0006_),
    .RESET_B(net53),
    .Q(\bridge.bus_state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1330_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0007_),
    .RESET_B(net53),
    .Q(\bridge.bus_state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1331_ (.CLK(clknet_5_31__leaf_clk),
    .D(net84),
    .RESET_B(net99),
    .Q(\bridge.sclk_sync ));
 sky130_fd_sc_hd__dfrtp_2 _1332_ (.CLK(clknet_5_30__leaf_clk),
    .D(net6),
    .RESET_B(net58),
    .Q(\bridge.mosi_meta ));
 sky130_fd_sc_hd__dfrtp_2 _1333_ (.CLK(clknet_5_31__leaf_clk),
    .D(net5),
    .RESET_B(net58),
    .Q(\bridge.sclk_meta ));
 sky130_fd_sc_hd__dfrtp_2 _1334_ (.CLK(clknet_5_27__leaf_clk),
    .D(net83),
    .RESET_B(net53),
    .Q(\bridge.mosi_sync ));
 sky130_fd_sc_hd__dfstp_2 _1335_ (.CLK(clknet_5_29__leaf_clk),
    .D(net79),
    .SET_B(net58),
    .Q(\bridge.cs_sync ));
 sky130_fd_sc_hd__buf_2 _1354_ (.A(\core.tx ),
    .X(uo_out[0]));
 sky130_fd_sc_hd__buf_2 _1355_ (.A(\core.rts_n ),
    .X(uo_out[1]));
 sky130_fd_sc_hd__buf_2 _1356_ (.A(\bridge.spi_miso ),
    .X(uo_out[2]));
 sky130_fd_sc_hd__buf_2 _1357_ (.A(\core.tx_done ),
    .X(uo_out[3]));
 sky130_fd_sc_hd__buf_2 _1358_ (.A(\core.rx_done ),
    .X(uo_out[4]));
 sky130_fd_sc_hd__buf_2 _1359_ (.A(\core.parity_err ),
    .X(uo_out[5]));
 sky130_fd_sc_hd__buf_2 _1360_ (.A(\core.irq ),
    .X(uo_out[6]));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_0_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_0_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_10_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_10_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_11_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_11_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_12_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_12_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_13_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_13_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_14_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_14_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_15_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_15_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_1_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_1_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_2_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_2_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_3_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_3_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_4_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_4_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_5_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_5_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_6_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_6_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_7_0_clk (.A(sta08_clk_0_net),
    .X(clknet_4_7_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_8_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_8_0_clk));
 sky130_fd_sc_hd__clkbuf_2 clkbuf_4_9_0_clk (.A(sta08_clk_1_net),
    .X(clknet_4_9_0_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_0__f_clk (.A(clknet_4_0_0_clk),
    .X(clknet_5_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_10__f_clk (.A(clknet_4_5_0_clk),
    .X(clknet_5_10__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_11__f_clk (.A(clknet_4_5_0_clk),
    .X(clknet_5_11__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_12__f_clk (.A(clknet_4_6_0_clk),
    .X(clknet_5_12__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_13__f_clk (.A(clknet_4_6_0_clk),
    .X(clknet_5_13__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_14__f_clk (.A(clknet_4_7_0_clk),
    .X(clknet_5_14__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_15__f_clk (.A(clknet_4_7_0_clk),
    .X(clknet_5_15__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_16__f_clk (.A(clknet_4_8_0_clk),
    .X(clknet_5_16__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_17__f_clk (.A(clknet_4_8_0_clk),
    .X(clknet_5_17__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_18__f_clk (.A(clknet_4_9_0_clk),
    .X(clknet_5_18__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_19__f_clk (.A(clknet_4_9_0_clk),
    .X(clknet_5_19__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_1__f_clk (.A(clknet_4_0_0_clk),
    .X(clknet_5_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_20__f_clk (.A(clknet_4_10_0_clk),
    .X(clknet_5_20__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_21__f_clk (.A(clknet_4_10_0_clk),
    .X(clknet_5_21__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_22__f_clk (.A(clknet_4_11_0_clk),
    .X(clknet_5_22__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_23__f_clk (.A(clknet_4_11_0_clk),
    .X(clknet_5_23__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_24__f_clk (.A(clknet_4_12_0_clk),
    .X(clknet_5_24__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_25__f_clk (.A(clknet_4_12_0_clk),
    .X(clknet_5_25__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_26__f_clk (.A(clknet_4_13_0_clk),
    .X(clknet_5_26__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_27__f_clk (.A(clknet_4_13_0_clk),
    .X(clknet_5_27__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_28__f_clk (.A(clknet_4_14_0_clk),
    .X(clknet_5_28__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_29__f_clk (.A(clknet_4_14_0_clk),
    .X(clknet_5_29__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_2__f_clk (.A(clknet_4_1_0_clk),
    .X(clknet_5_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_30__f_clk (.A(clknet_4_15_0_clk),
    .X(clknet_5_30__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_31__f_clk (.A(clknet_4_15_0_clk),
    .X(clknet_5_31__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_3__f_clk (.A(clknet_4_1_0_clk),
    .X(clknet_5_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_4__f_clk (.A(clknet_4_2_0_clk),
    .X(clknet_5_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_5__f_clk (.A(clknet_4_2_0_clk),
    .X(clknet_5_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_6__f_clk (.A(clknet_4_3_0_clk),
    .X(clknet_5_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_7__f_clk (.A(clknet_4_3_0_clk),
    .X(clknet_5_7__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_8__f_clk (.A(clknet_4_4_0_clk),
    .X(clknet_5_8__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkbuf_5_9__f_clk (.A(clknet_4_4_0_clk),
    .X(clknet_5_9__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_5_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload1 (.A(clknet_5_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload10 (.A(clknet_5_21__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload11 (.A(clknet_5_22__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload12 (.A(clknet_5_25__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload13 (.A(clknet_5_27__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload14 (.A(clknet_5_29__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload15 (.A(clknet_5_30__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload2 (.A(clknet_5_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload3 (.A(clknet_5_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload4 (.A(clknet_5_9__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload5 (.A(clknet_5_10__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload6 (.A(clknet_5_13__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload7 (.A(clknet_5_14__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload8 (.A(clknet_5_17__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload9 (.A(clknet_5_19__leaf_clk));
 sky130_fd_sc_hd__buf_2 fanout11 (.A(_0314_),
    .X(net11));
 sky130_fd_sc_hd__buf_2 fanout12 (.A(_0266_),
    .X(net12));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout13 (.A(_0455_),
    .X(net13));
 sky130_fd_sc_hd__buf_2 fanout14 (.A(_0421_),
    .X(net14));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout15 (.A(_0421_),
    .X(net15));
 sky130_fd_sc_hd__clkbuf_2 fanout17 (.A(_0258_),
    .X(net17));
 sky130_fd_sc_hd__clkbuf_2 fanout18 (.A(_0365_),
    .X(net18));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout19 (.A(_0365_),
    .X(net19));
 sky130_fd_sc_hd__buf_2 fanout22 (.A(_0259_),
    .X(net22));
 sky130_fd_sc_hd__clkbuf_2 fanout26 (.A(\core.rx_sync ),
    .X(net26));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout27 (.A(\core.rx_sync ),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout28 (.A(\core.u_uart_rx.rx_idx[2] ),
    .X(net28));
 sky130_fd_sc_hd__buf_2 fanout29 (.A(\bridge.pwrite ),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout30 (.A(\bridge.pwrite ),
    .X(net30));
 sky130_fd_sc_hd__clkbuf_1 fanout31 (.A(\bridge.paddr[2] ),
    .X(net31));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout32 (.A(net106),
    .X(net32));
 sky130_fd_sc_hd__clkbuf_1 fanout34 (.A(net39),
    .X(net34));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout35 (.A(net38),
    .X(net35));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout37 (.A(net39),
    .X(net37));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout39 (.A(net61),
    .X(net39));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout40 (.A(net61),
    .X(net40));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout42 (.A(net61),
    .X(net42));
 sky130_fd_sc_hd__clkbuf_1 fanout43 (.A(net44),
    .X(net43));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout44 (.A(net61),
    .X(net44));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout46 (.A(net48),
    .X(net46));
 sky130_fd_sc_hd__clkbuf_1 fanout48 (.A(net60),
    .X(net48));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout49 (.A(net51),
    .X(net49));
 sky130_fd_sc_hd__clkbuf_1 fanout51 (.A(net60),
    .X(net51));
 sky130_fd_sc_hd__clkbuf_1 fanout52 (.A(net60),
    .X(net52));
 sky130_fd_sc_hd__clkbuf_2 fanout53 (.A(net54),
    .X(net53));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout54 (.A(net60),
    .X(net54));
 sky130_fd_sc_hd__clkbuf_1 fanout56 (.A(net59),
    .X(net56));
 sky130_fd_sc_hd__clkbuf_1 fanout57 (.A(net58),
    .X(net57));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout58 (.A(net59),
    .X(net58));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout59 (.A(net60),
    .X(net59));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout60 (.A(net61),
    .X(net60));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout61 (.A(net1),
    .X(sta11_buffanout61_input));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout7 (.A(_0317_),
    .X(net7));
 sky130_fd_sc_hd__clkbuf_2 fanout8 (.A(net9),
    .X(net8));
 sky130_fd_sc_hd__dlygate4sd3_1 fanout9 (.A(_0318_),
    .X(net9));
 sky130_fd_sc_hd__dlygate4sd3_1 hold79 (.A(\bridge.cs_meta ),
    .X(net79));
 sky130_fd_sc_hd__dlygate4sd3_1 hold80 (.A(\core.u_cts_sync.meta ),
    .X(net80));
 sky130_fd_sc_hd__dlygate4sd3_1 hold81 (.A(\bridge.sclk_sync ),
    .X(net81));
 sky130_fd_sc_hd__dlygate4sd3_1 hold82 (.A(\core.u_rx_sync.meta ),
    .X(net82));
 sky130_fd_sc_hd__dlygate4sd3_1 hold83 (.A(\bridge.mosi_meta ),
    .X(net83));
 sky130_fd_sc_hd__dlygate4sd3_1 hold84 (.A(\bridge.sclk_meta ),
    .X(net84));
 sky130_fd_sc_hd__dlygate4sd3_1 hold85 (.A(\bridge.pwdata[7] ),
    .X(net85));
 sky130_fd_sc_hd__dlygate4sd3_1 hold86 (.A(\bridge.command_bits[0] ),
    .X(net86));
 sky130_fd_sc_hd__dlygate4sd3_1 hold87 (.A(\bridge.command_bits[1] ),
    .X(net87));
 sky130_fd_sc_hd__dlygate4sd3_1 hold88 (.A(\bridge.mosi_sync ),
    .X(net88));
 sky130_fd_sc_hd__dlygate4sd3_1 hold89 (.A(\core.rx_shift[4] ),
    .X(net89));
 sky130_fd_sc_hd__dlygate4sd3_1 hold90 (.A(\core.rx_parity_bad ),
    .X(net90));
 sky130_fd_sc_hd__dlygate4sd3_1 hold91 (.A(\bridge.pwdata[12] ),
    .X(net91));
 sky130_fd_sc_hd__dlygate4sd3_1 hold92 (.A(\core.rx_shift[6] ),
    .X(net92));
 sky130_fd_sc_hd__dlygate4sd3_1 hold93 (.A(\bridge.command_bits[5] ),
    .X(net93));
 sky130_fd_sc_hd__dlygate4sd3_1 hold94 (.A(\bridge.bus_state[1] ),
    .X(net94));
 sky130_fd_sc_hd__dlygate4sd3_1 hold95 (.A(\bridge.pwdata[9] ),
    .X(net95));
 sky130_fd_sc_hd__dlygate4sd3_1 hold96 (.A(\core.rx_shift[3] ),
    .X(net96));
 sky130_fd_sc_hd__dlygate4sd3_1 hold97 (.A(\core.rx_shift[7] ),
    .X(net97));
 sky130_fd_sc_hd__dlygate4sd3_1 input1 (.A(rst_n),
    .X(net1));
 sky130_fd_sc_hd__dlygate4sd3_1 input2 (.A(ui_in[0]),
    .X(net2));
 sky130_fd_sc_hd__dlygate4sd3_1 input3 (.A(ui_in[1]),
    .X(net3));
 sky130_fd_sc_hd__dlygate4sd3_1 input4 (.A(ui_in[2]),
    .X(net4));
 sky130_fd_sc_hd__dlygate4sd3_1 input5 (.A(ui_in[3]),
    .X(net5));
 sky130_fd_sc_hd__dlygate4sd3_1 input6 (.A(ui_in[4]),
    .X(net6));
 sky130_fd_sc_hd__buf_4 load_slew33 (.A(net32),
    .X(net33));
 sky130_fd_sc_hd__buf_4 load_slew36 (.A(net35),
    .X(net36));
 sky130_fd_sc_hd__buf_4 load_slew38 (.A(net37),
    .X(net38));
 sky130_fd_sc_hd__buf_4 load_slew41 (.A(net40),
    .X(net41));
 sky130_fd_sc_hd__buf_4 load_slew45 (.A(net44),
    .X(net45));
 sky130_fd_sc_hd__buf_4 load_slew47 (.A(net46),
    .X(net47));
 sky130_fd_sc_hd__buf_4 load_slew50 (.A(net49),
    .X(net50));
 sky130_fd_sc_hd__buf_4 load_slew55 (.A(net54),
    .X(net55));
 sky130_fd_sc_hd__buf_4 max_cap10 (.A(_0257_),
    .X(net10));
 sky130_fd_sc_hd__clkbuf_2 max_cap100 (.A(net31),
    .X(net100));
 sky130_fd_sc_hd__clkbuf_4 max_cap101 (.A(net56),
    .X(net101));
 sky130_fd_sc_hd__clkbuf_4 max_cap102 (.A(net52),
    .X(net102));
 sky130_fd_sc_hd__clkbuf_4 max_cap103 (.A(net51),
    .X(net103));
 sky130_fd_sc_hd__buf_4 max_cap104 (.A(net48),
    .X(net104));
 sky130_fd_sc_hd__clkbuf_4 max_cap105 (.A(net43),
    .X(net105));
 sky130_fd_sc_hd__clkbuf_4 max_cap106 (.A(net34),
    .X(net106));
 sky130_fd_sc_hd__clkbuf_2 max_cap20 (.A(net21),
    .X(net20));
 sky130_fd_sc_hd__clkbuf_2 max_cap21 (.A(_0286_),
    .X(net21));
 sky130_fd_sc_hd__clkbuf_2 max_cap23 (.A(_0285_),
    .X(net23));
 sky130_fd_sc_hd__clkbuf_2 max_cap24 (.A(net25),
    .X(net24));
 sky130_fd_sc_hd__clkbuf_2 max_cap25 (.A(_0283_),
    .X(net25));
 sky130_fd_sc_hd__clkbuf_2 max_cap98 (.A(_0395_),
    .X(net98));
 sky130_fd_sc_hd__clkbuf_4 max_cap99 (.A(net57),
    .X(net99));
 sky130_fd_sc_hd__clkbuf_4 sta08_clk_0 (.A(clknet_0_clk),
    .X(sta08_clk_0_net));
 sky130_fd_sc_hd__clkbuf_4 sta08_clk_1 (.A(clknet_0_clk),
    .X(sta08_clk_1_net));
 sky130_fd_sc_hd__buf_4 sta11_buf_0713_ (.A(sta11_buf_0713__input),
    .X(_0285_));
 sky130_fd_sc_hd__buf_4 sta11_buf_0877_ (.A(sta11_buf_0877__input),
    .X(_0397_));
 sky130_fd_sc_hd__buf_4 sta11_buffanout61 (.A(sta11_buffanout61_input),
    .X(net61));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart (.LO(net62));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_63 (.LO(net63));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_64 (.LO(net64));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_65 (.LO(net65));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_66 (.LO(net66));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_67 (.LO(net67));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_68 (.LO(net68));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_69 (.LO(net69));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_70 (.LO(net70));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_71 (.LO(net71));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_72 (.LO(net72));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_73 (.LO(net73));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_74 (.LO(net74));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_75 (.LO(net75));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_76 (.LO(net76));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_77 (.LO(net77));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_78 (.LO(net78));
 sky130_fd_sc_hd__clkbuf_2 wire16 (.A(net98),
    .X(net16));
 assign uio_oe[0] = net62;
 assign uio_oe[1] = net63;
 assign uio_oe[2] = net64;
 assign uio_oe[3] = net65;
 assign uio_oe[4] = net66;
 assign uio_oe[5] = net67;
 assign uio_oe[6] = net68;
 assign uio_oe[7] = net69;
 assign uio_out[0] = net70;
 assign uio_out[1] = net71;
 assign uio_out[2] = net72;
 assign uio_out[3] = net73;
 assign uio_out[4] = net74;
 assign uio_out[5] = net75;
 assign uio_out[6] = net76;
 assign uio_out[7] = net77;
 assign uo_out[7] = net78;
endmodule
