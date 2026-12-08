`timescale 1ns/1ps

module or1200_tb;

reg clk_i, rst_i;
reg [1:0] clmode_i;
reg [19:0] pic_ints_i;

reg iwb_clk_i, iwb_rst_i;
reg iwb_ack_i, iwb_err_i, iwb_rty_i;
reg [31:0] iwb_dat_i;

wire iwb_cyc_o, iwb_stb_o, iwb_we_o;
wire [31:0] iwb_adr_o, iwb_dat_o;
wire [3:0] iwb_sel_o;

reg dwb_clk_i, dwb_rst_i;
reg dwb_ack_i, dwb_err_i, dwb_rty_i;
reg [31:0] dwb_dat_i;

wire dwb_cyc_o, dwb_stb_o, dwb_we_o;
wire [31:0] dwb_adr_o, dwb_dat_o;
wire [3:0] dwb_sel_o;

reg dbg_stall_i, dbg_ewt_i;
reg dbg_stb_i, dbg_we_i;
reg [31:0] dbg_adr_i, dbg_dat_i;

wire [31:0] dbg_dat_o;
wire dbg_ack_o;
wire [3:0] dbg_lss_o;
wire [1:0] dbg_is_o;
wire [10:0] dbg_wp_o;
wire dbg_bp_o;

reg pm_cpustall_i;
wire [3:0] pm_clksd_o;
wire pm_dc_gate_o, pm_ic_gate_o;
wire pm_dmmu_gate_o, pm_immu_gate_o;
wire pm_tt_gate_o, pm_cpu_gate_o;
wire pm_wakeup_o, pm_lvolt_o;
wire sig_tick;

or1200_top uut (
.clk_i(clk_i), .rst_i(rst_i),
.pic_ints_i(pic_ints_i), .clmode_i(clmode_i),

.iwb_clk_i(iwb_clk_i), .iwb_rst_i(iwb_rst_i),
.iwb_ack_i(iwb_ack_i), .iwb_err_i(iwb_err_i),
.iwb_rty_i(iwb_rty_i), .iwb_dat_i(iwb_dat_i),
.iwb_cyc_o(iwb_cyc_o), .iwb_adr_o(iwb_adr_o),
.iwb_stb_o(iwb_stb_o), .iwb_we_o(iwb_we_o),
.iwb_sel_o(iwb_sel_o), .iwb_dat_o(iwb_dat_o),

.dwb_clk_i(dwb_clk_i), .dwb_rst_i(dwb_rst_i),
.dwb_ack_i(dwb_ack_i), .dwb_err_i(dwb_err_i),
.dwb_rty_i(dwb_rty_i), .dwb_dat_i(dwb_dat_i),
.dwb_cyc_o(dwb_cyc_o), .dwb_adr_o(dwb_adr_o),
.dwb_stb_o(dwb_stb_o), .dwb_we_o(dwb_we_o),
.dwb_sel_o(dwb_sel_o), .dwb_dat_o(dwb_dat_o),

.dbg_stall_i(dbg_stall_i), .dbg_ewt_i(dbg_ewt_i),
.dbg_lss_o(dbg_lss_o), .dbg_is_o(dbg_is_o),
.dbg_wp_o(dbg_wp_o), .dbg_bp_o(dbg_bp_o),
.dbg_stb_i(dbg_stb_i), .dbg_we_i(dbg_we_i),
.dbg_adr_i(dbg_adr_i), .dbg_dat_i(dbg_dat_i),
.dbg_dat_o(dbg_dat_o), .dbg_ack_o(dbg_ack_o),

.pm_cpustall_i(pm_cpustall_i),
.pm_clksd_o(pm_clksd_o),
.pm_dc_gate_o(pm_dc_gate_o),
.pm_ic_gate_o(pm_ic_gate_o),
.pm_dmmu_gate_o(pm_dmmu_gate_o),
.pm_immu_gate_o(pm_immu_gate_o),
.pm_tt_gate_o(pm_tt_gate_o),
.pm_cpu_gate_o(pm_cpu_gate_o),
.pm_wakeup_o(pm_wakeup_o),
.pm_lvolt_o(pm_lvolt_o),
.sig_tick(sig_tick)
);

always #5 clk_i = ~clk_i;
always #5 iwb_clk_i = ~iwb_clk_i;
always #5 dwb_clk_i = ~dwb_clk_i;

initial begin
    $dumpfile("or1200_wave.vcd");
    $dumpvars(0, or1200_tb);

    clk_i = 0;
    iwb_clk_i = 0;
    dwb_clk_i = 0;
    rst_i = 1;
    iwb_rst_i = 1;
    dwb_rst_i = 1;

    clmode_i = 0;
    pic_ints_i = 0;
    iwb_ack_i = 0;
    iwb_err_i = 0;
    iwb_rty_i = 0;
    iwb_dat_i = 0;
    dwb_ack_i = 0;
    dwb_err_i = 0;
    dwb_rty_i = 0;
    dwb_dat_i = 0;
    dbg_stall_i = 0;
    dbg_ewt_i = 0;
    dbg_stb_i = 0;
    dbg_we_i = 0;
    dbg_adr_i = 0;
    dbg_dat_i = 0;
    pm_cpustall_i = 0;

    #100;
    rst_i = 0;
    iwb_rst_i = 0;
    dwb_rst_i = 0;

    #500;
    $display("OR1200 Simulation Completed");
    $finish;
end

endmodule
