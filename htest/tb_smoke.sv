`timescale 1ns/1ps
module tb_ibex;
  import ibex_pkg::*;
  logic clk = 0; always #5 clk = ~clk;
  logic rst_n = 0;

  logic        instr_req_o, instr_gnt_i = 1, instr_rvalid_i = 0;
  logic [31:0] instr_addr_o, instr_rdata_i = 32'h0000_0013;

  logic        data_req_o, data_gnt_i = 1, data_rvalid_i = 0, data_we_o;
  logic [3:0]  data_be_o;
  logic [31:0] data_addr_o, data_wdata_o, data_rdata_i = 32'd0;

  ibex_top #(
    .PMPEnable(1'b0), .ICache(1'b0), .SecureIbex(1'b0), .WritebackStage(1'b0),
    .RV32E(1'b0), .RV32M(RV32MFast), .RV32B(RV32BNone), .RegFile(RegFileFF)
  ) dut (
    .clk_i(clk), .rst_ni(rst_n), .test_en_i(1'b0),
    .ram_cfg_icache_tag_i('0), .ram_cfg_icache_tag_o(),
    .ram_cfg_icache_data_i('0), .ram_cfg_icache_data_o(),
    .cheriot_enable_i(IbexMuBiOff), .cheriot_enable_shadow_i(IbexMuBiOff), .cheriot_enable_cmp_i(IbexMuBiOff),
    .hart_id_i(32'd0), .boot_addr_i(32'h0000_0080), .trvk_heap_base_addr_i(32'd0),
    .instr_req_o(instr_req_o), .instr_gnt_i(instr_gnt_i), .instr_rvalid_i(instr_rvalid_i),
    .instr_addr_o(instr_addr_o), .instr_rdata_i(instr_rdata_i), .instr_rdata_intg_i(7'd0), .instr_err_i(1'b0),
    .data_req_o(data_req_o), .data_gnt_i(data_gnt_i), .data_rvalid_i(data_rvalid_i),
    .data_we_o(data_we_o), .data_be_o(data_be_o), .data_addr_o(data_addr_o),
    .data_wdata_o(data_wdata_o), .data_wdata_intg_o(), .data_tag_o(),
    .data_rdata_i(data_rdata_i), .data_rdata_intg_i(7'd0), .data_tag_i(IbexMuBiOff), .data_err_i(1'b0),
    .trvk_revbm_req_o(), .trvk_revbm_gnt_i(1'b0), .trvk_revbm_rvalid_i(1'b0),
    .trvk_revbm_addr_o(), .trvk_revbm_rdata_i(32'd0), .trvk_revbm_rdata_intg_i(7'd0), .trvk_revbm_err_i(1'b0),
    .irq_software_i(1'b0), .irq_timer_i(1'b0), .irq_external_i(1'b0), .irq_fast_i(15'd0), .irq_nm_i(1'b0),
    .scramble_key_valid_i(1'b0), .scramble_key_i('0), .scramble_nonce_i('0), .scramble_req_o(),
    .debug_req_i(1'b0), .crash_dump_o(), .double_fault_seen_o(),
    .fetch_enable_i(IbexMuBiOn), .mcounteren_writable_i(IbexMuBiOn),
    .alert_minor_o(), .alert_major_internal_o(), .alert_major_bus_o(), .core_sleep_o(),
    .scan_rst_ni(1'b1), .lockstep_cmp_en_o(),
    .data_req_shadow_o(), .data_we_shadow_o(), .data_be_shadow_o(),
    .data_addr_shadow_o(), .data_wdata_shadow_o(), .data_wdata_intg_shadow_o(),
    .instr_req_shadow_o(), .instr_addr_shadow_o(), .trvk_revbm_req_shadow_o(), .trvk_revbm_addr_shadow_o()
  );

  function automatic logic [31:0] rom(input logic [31:0] addr);
    case (addr[5:2])
      4'd0: return 32'h0420_0093; // addi x1, x0, 0x42
      4'd1: return 32'h0010_2023; // sw x1, 0(x0)
      default: return 32'h0000_006f; // j .
    endcase
  endfunction

  always @(posedge clk) begin
    instr_rvalid_i <= instr_req_o && instr_gnt_i;
    if (instr_req_o && instr_gnt_i) instr_rdata_i <= rom(instr_addr_o);
    data_rvalid_i  <= data_req_o && data_gnt_i;
  end

  logic saw_store = 0;
  always @(posedge clk) begin
    if (rst_n && data_req_o && data_we_o && data_wdata_o == 32'h0000_0042)
      saw_store <= 1'b1;
  end

  initial begin
    repeat (5) @(posedge clk);
    rst_n = 1;
    repeat (200) begin
      @(posedge clk);
      if (saw_store) begin
        $display("IBEX_SMOKE_OK");
        $finish;
      end
    end
    $fatal(1, "IBEX_SMOKE_TIMEOUT");
  end
endmodule
