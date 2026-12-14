`timescale 1ns/1ps
module tb_rtos;
  import ibex_pkg::*;
  logic clk = 0; always #5 clk = ~clk;
  logic rst_n = 1;

  logic        instr_req_o, instr_gnt_i, instr_rvalid_i = 0;
  logic [31:0] instr_addr_o, instr_rdata_i = 32'h0000_0013;

  logic        data_req_o, data_gnt_i, data_rvalid_i = 0, data_we_o;
  logic [3:0]  data_be_o;
  logic [31:0] data_addr_o, data_wdata_o, data_rdata_i = 32'd0;

  reg [31:0] ram [0:16383];
  reg [63:0] mtime = 64'd0;
  reg [63:0] mtimecmp = 64'hFFFF_FFFF_FFFF_FFFF;
  wire irq_timer = (mtime >= mtimecmp);

  assign instr_gnt_i = instr_req_o;
  assign data_gnt_i  = data_req_o;

  ibex_top #(
    .PMPEnable(1'b0), .ICache(1'b0), .SecureIbex(1'b0), .WritebackStage(1'b0),
    .RV32E(1'b0), .RV32M(RV32MFast), .RV32B(RV32BNone), .RegFile(RegFileFF)
  ) dut (
    .clk_i(clk), .rst_ni(rst_n), .test_en_i(1'b0),
    .ram_cfg_icache_tag_i('0), .ram_cfg_icache_tag_o(),
    .ram_cfg_icache_data_i('0), .ram_cfg_icache_data_o(),
    .cheriot_enable_i(IbexMuBiOff), .cheriot_enable_shadow_i(IbexMuBiOff), .cheriot_enable_cmp_i(IbexMuBiOff),
    .hart_id_i(32'd0), .boot_addr_i(32'h0000_0000), .trvk_heap_base_addr_i(32'd0),
    .instr_req_o(instr_req_o), .instr_gnt_i(instr_gnt_i), .instr_rvalid_i(instr_rvalid_i),
    .instr_addr_o(instr_addr_o), .instr_rdata_i(instr_rdata_i), .instr_rdata_intg_i(7'd0), .instr_err_i(1'b0),
    .data_req_o(data_req_o), .data_gnt_i(data_gnt_i), .data_rvalid_i(data_rvalid_i),
    .data_we_o(data_we_o), .data_be_o(data_be_o), .data_addr_o(data_addr_o),
    .data_wdata_o(data_wdata_o), .data_wdata_intg_o(), .data_tag_o(),
    .data_rdata_i(data_rdata_i), .data_rdata_intg_i(7'd0), .data_tag_i(IbexMuBiOff), .data_err_i(1'b0),
    .trvk_revbm_req_o(), .trvk_revbm_gnt_i(1'b0), .trvk_revbm_rvalid_i(1'b0),
    .trvk_revbm_addr_o(), .trvk_revbm_rdata_i(32'd0), .trvk_revbm_rdata_intg_i(7'd0), .trvk_revbm_err_i(1'b0),
    .irq_software_i(1'b0), .irq_timer_i(irq_timer), .irq_external_i(1'b0), .irq_fast_i(15'd0), .irq_nm_i(1'b0),
    .scramble_key_valid_i(1'b0), .scramble_key_i('0), .scramble_nonce_i('0), .scramble_req_o(),
    .debug_req_i(1'b0), .crash_dump_o(), .double_fault_seen_o(),
    .fetch_enable_i(IbexMuBiOn), .mcounteren_writable_i(IbexMuBiOn),
    .alert_minor_o(), .alert_major_internal_o(), .alert_major_bus_o(), .core_sleep_o(),
    .scan_rst_ni(1'b1), .lockstep_cmp_en_o(),
    .data_req_shadow_o(), .data_we_shadow_o(), .data_be_shadow_o(),
    .data_addr_shadow_o(), .data_wdata_shadow_o(), .data_wdata_intg_shadow_o(),
    .instr_req_shadow_o(), .instr_addr_shadow_o(), .trvk_revbm_req_shadow_o(), .trvk_revbm_addr_shadow_o()
  );

  initial begin
    for (int i = 0; i < 16384; i++) ram[i] = 32'd0;
    $readmemh("rtos.hex", ram);
  end

  always @(posedge clk) begin
    if (rst_n) mtime <= mtime + 64'd1;
    instr_rvalid_i <= instr_req_o;
    if (instr_req_o) begin
      instr_rdata_i <= ram[instr_addr_o[15:2]];
    end

    data_rvalid_i <= data_req_o;
    if (data_req_o) begin
      if (data_we_o) begin
        if (data_addr_o == 32'h1000_0000) begin
          $write("%c", data_wdata_o[7:0]);
          $fflush();
        end else if (data_addr_o == 32'h1000_0004) begin
          $finish;
        end else if (data_addr_o == 32'h0200_4000) begin
          mtimecmp[31:0] <= data_wdata_o;
        end else if (data_addr_o == 32'h0200_4004) begin
          mtimecmp[63:32] <= data_wdata_o;
        end else if (data_addr_o[31:16] == 16'h0000) begin
          logic [31:0] cur;
          cur = ram[data_addr_o[15:2]];
          if (data_be_o[0]) cur[7:0]   = data_wdata_o[7:0];
          if (data_be_o[1]) cur[15:8]  = data_wdata_o[15:8];
          if (data_be_o[2]) cur[23:16] = data_wdata_o[23:16];
          if (data_be_o[3]) cur[31:24] = data_wdata_o[31:24];
          ram[data_addr_o[15:2]] <= cur;
        end
      end else begin
        if (data_addr_o == 32'h0200_BFF8)      data_rdata_i <= mtime[31:0];
        else if (data_addr_o == 32'h0200_BFFC) data_rdata_i <= mtime[63:32];
        else if (data_addr_o == 32'h0200_4000) data_rdata_i <= mtimecmp[31:0];
        else if (data_addr_o == 32'h0200_4004) data_rdata_i <= mtimecmp[63:32];
        else if (data_addr_o[31:16] == 16'h0000) data_rdata_i <= ram[data_addr_o[15:2]];
        else data_rdata_i <= 32'd0;
      end
    end
  end

  initial begin
    #1; rst_n = 0;
    repeat (5) @(posedge clk);
    rst_n = 1;
    repeat (250000) @(posedge clk);
    $fatal(1, "IBEX_RTOS_TIMEOUT");
  end
endmodule
