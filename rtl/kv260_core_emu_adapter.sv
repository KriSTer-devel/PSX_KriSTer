`timescale 1ns / 1ps
// Auto-generated KV260 emu adapter for MiSTer core: psx
/* verilator lint_off UNUSEDSIGNAL */
module kv260_core_emu_adapter (
	input wire CLK_50M, input wire RESET, inout wire [48:0] HPS_BUS,
	input kv260_hps_pkg::kv260_hps_to_core_t kv260_hps_in,
	output kv260_hps_pkg::kv260_core_to_hps_t kv260_hps_out,
	output wire CLK_VIDEO, output wire CE_PIXEL,
	output wire [12:0] VIDEO_ARX, output wire [12:0] VIDEO_ARY,
	output wire [7:0] VGA_R, output wire [7:0] VGA_G, output wire [7:0] VGA_B,
	output wire VGA_HS, output wire VGA_VS, output wire VGA_DE, output wire [1:0] VIDEO_ROTATE,
	output wire signed [15:0] AUDIO_L, output wire signed [15:0] AUDIO_R,
	output wire DDRAM_CLK, input wire DDRAM_BUSY, output wire [7:0] DDRAM_BURSTCNT,
	output wire [28:0] DDRAM_ADDR, input wire [63:0] DDRAM_DOUT, input wire DDRAM_DOUT_READY,
	output wire DDRAM_RD, output wire [63:0] DDRAM_DIN, output wire [7:0] DDRAM_BE, output wire DDRAM_WE,
	output wire [25:0] SDRAM_ADDR, output wire [15:0] SDRAM_DIN, input wire [15:0] SDRAM_DOUT,
	output wire SDRAM_RD, output wire SDRAM_WR, output wire [1:0] SDRAM_DS,
	input wire SDRAM_READY, input wire SDRAM_ACK, output wire [31:0] DIAG_OUT
);
	wire [45:0] emu_hps_bus = HPS_BUS[45:0];
	wire [12:0] emu_arx; wire [12:0] emu_ary;
	assign VIDEO_ARX = emu_arx[12:0];
	assign VIDEO_ARY = emu_ary[12:0];
	assign VIDEO_ROTATE = 2'b00;
	reg [7:0] diag_ddram_we = 8'd0, diag_ddram_rd = 8'd0, diag_sdram_ack = 8'd0;
	always @(posedge DDRAM_CLK) begin
		if (DDRAM_WE && !DDRAM_BUSY) diag_ddram_we <= diag_ddram_we + 8'd1;
		if (DDRAM_DOUT_READY)        diag_ddram_rd <= diag_ddram_rd + 8'd1;
	end
	always @(posedge CLK_50M) begin
		if (SDRAM_ACK) diag_sdram_ack <= diag_sdram_ack + 8'd1;
	end
	assign DIAG_OUT = {diag_ddram_we, diag_ddram_rd, diag_sdram_ack, DDRAM_BUSY, DDRAM_WE, DDRAM_RD, DDRAM_DOUT_READY, VGA_DE, VGA_VS, VGA_HS, SDRAM_READY};


	wire phy_sdram_clk, phy_sdram_cke, phy_sdram_ncs, phy_sdram_nras, phy_sdram_ncas, phy_sdram_nwe, phy_sdram_dqml, phy_sdram_dqmh;
	wire [1:0] phy_sdram_ba; wire [12:0] phy_sdram_a; wire [15:0] phy_sdram_dq; wire [15:0] phy_dq_out; wire phy_dq_oe;
	emu u_core_emu (
		.CLK_50M(CLK_50M),
		.RESET(RESET),
		.HPS_BUS(emu_hps_bus),
		.kv260_hps_in(kv260_hps_in),
		.kv260_hps_out(kv260_hps_out),
		.CLK_VIDEO(CLK_VIDEO),
		.CE_PIXEL(CE_PIXEL),
		.VIDEO_ARX(emu_arx),
		.VIDEO_ARY(emu_ary),
		.VGA_R(VGA_R),
		.VGA_G(VGA_G),
		.VGA_B(VGA_B),
		.VGA_HS(VGA_HS),
		.VGA_VS(VGA_VS),
		.VGA_DE(VGA_DE),
		.AUDIO_L(AUDIO_L),
		.AUDIO_R(AUDIO_R),
		.DDRAM_CLK(DDRAM_CLK),
		.DDRAM_BUSY(DDRAM_BUSY),
		.DDRAM_BURSTCNT(DDRAM_BURSTCNT),
		.DDRAM_ADDR(DDRAM_ADDR),
		.DDRAM_DOUT(DDRAM_DOUT),
		.DDRAM_DOUT_READY(DDRAM_DOUT_READY),
		.DDRAM_RD(DDRAM_RD),
		.DDRAM_DIN(DDRAM_DIN),
		.DDRAM_BE(DDRAM_BE),
		.DDRAM_WE(DDRAM_WE),
		.SDRAM_CLK(phy_sdram_clk),
		.SDRAM_CKE(phy_sdram_cke),
		.SDRAM_A(phy_sdram_a),
		.SDRAM_BA(phy_sdram_ba),
		.SDRAM_DQ(phy_sdram_dq),
		.SDRAM_DQML(phy_sdram_dqml),
		.SDRAM_DQMH(phy_sdram_dqmh),
		.SDRAM_nCS(phy_sdram_ncs),
		.SDRAM_nCAS(phy_sdram_ncas),
		.SDRAM_nRAS(phy_sdram_nras),
		.SDRAM_nWE(phy_sdram_nwe),
		.B_SDRAM_ADDR(SDRAM_ADDR),
		.B_SDRAM_DIN(SDRAM_DIN),
		.B_SDRAM_DOUT(SDRAM_DOUT),
		.B_SDRAM_RD(SDRAM_RD),
		.B_SDRAM_WR(SDRAM_WR),
		.B_SDRAM_DS(SDRAM_DS),
		.B_SDRAM_READY(SDRAM_READY),
		.B_SDRAM_ACK(SDRAM_ACK),
		.UART_RXD(1'b1),
		.UART_CTS(1'b0),
		.UART_DSR(1'b0),
		.OSD_STATUS(1'b0),
		.USER_IN(7'd0),
		.CLK_AUDIO(CLK_50M),
		.ADC_BUS(4'd0),
		.SD_MISO(1'b1),
		.SD_CD(1'b1)
	);
endmodule
/* verilator lint_on UNUSEDSIGNAL */
