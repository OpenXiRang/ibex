#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-/tmp/ibex_rtos}"
rm -rf "$OUT" && mkdir -p "$OUT"

FK="${FREERTOS_KERNEL:-/tmp/os-cache/FreeRTOS-Kernel}"
if [ ! -d "$FK/portable/GCC/RISC-V" ]; then
  mkdir -p "$(dirname "$FK")"
  git clone --depth=1 https://github.com/FreeRTOS/FreeRTOS-Kernel.git "$FK"
fi

riscv64-unknown-elf-gcc -march=rv32im_zicsr -mabi=ilp32 -Os -ffreestanding -nostdlib \
  -DportasmHANDLE_INTERRUPT=0 -I"$ROOT/htest" -I"$FK/include" \
  -I"$FK/portable/GCC/RISC-V" \
  -I"$ROOT/htest/include" \
  -I"$FK/portable/GCC/RISC-V/chip_specific_extensions/RV32I_CLINT_no_extensions" \
  -T "$ROOT/htest/rtos.ld" \
  "$ROOT/htest/rtos_start.S" "$ROOT/htest/rtos_app.c" \
  "$FK/tasks.c" "$FK/queue.c" "$FK/list.c" \
  "$FK/portable/MemMang/heap_4.c" \
  "$FK/portable/GCC/RISC-V/port.c" \
  "$FK/portable/GCC/RISC-V/portASM.S" \
  -lgcc -o "$OUT/rtos.elf"

riscv64-unknown-elf-objcopy -O binary "$OUT/rtos.elf" "$OUT/rtos.bin"
python3 - "$OUT/rtos.bin" "$OUT/rtos.hex" <<'PY'
import sys
b = open(sys.argv[1], "rb").read()
b += b"\x00" * ((-len(b)) % 4)
with open(sys.argv[2], "w") as out:
    for i in range(0, len(b), 4):
        out.write(f"{int.from_bytes(b[i:i+4], 'little'):08x}\n")
PY

verilator --binary -Wno-fatal -DSYNTHESIS -I"$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl" -I"$ROOT/third_party/ibex/vendor/lowrisc_ip/dv/sv/dv_utils" \
  -Mdir "$OUT/obj" --top-module tb_rtos \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_ram_1p_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_count_pkg.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_cheriot_pkg.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_cipher_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_util_pkg.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_alu.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_branch_predict.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_cheriot_ex.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_compressed_decoder.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_controller.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_core.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_counter.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_cs_registers.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_csr.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_decoder.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_dummy_instr.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_ex_block.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_fetch_fifo.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_icache.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_id_stage.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_if_stage.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_load_store_unit.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_lockstep.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_multdiv_fast.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_multdiv_slow.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_pmp.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_prefetch_buffer.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_register_file_ff.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_register_file_fpga.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_register_file_latch.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_top.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_trvk.sv" \
  "$ROOT/third_party/ibex/rtl/ibex_wb_stage.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_assert.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_flop_macros.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_lfsr.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi12_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi12_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi12_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi16_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi16_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi16_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi20_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi20_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi20_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi24_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi24_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi24_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi28_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi28_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi28_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi32_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi32_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi32_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi4_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi4_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi4_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi8_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi8_sender.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi8_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_ram_1p_adv.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_ram_1p_scr.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_22_16_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_22_16_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_28_22_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_28_22_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_39_32_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_39_32_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_64_57_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_64_57_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_72_64_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_72_64_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_22_16_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_22_16_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_39_32_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_39_32_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_72_64_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_72_64_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_76_68_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_hamming_76_68_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_22_16_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_22_16_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_28_22_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_28_22_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_39_32_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_39_32_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_64_57_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_64_57_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_72_64_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_72_64_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_22_16_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_22_16_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_39_32_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_39_32_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_72_64_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_72_64_enc.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_76_68_dec.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_hamming_76_68_enc.sv" \
  "$ROOT/third_party/ibex/vendor/pulp_common_cells/rtl/stream_fork.sv" \
  "$ROOT/third_party/ibex/vendor/pulp_common_cells/rtl/stream_join_dynamic.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_buf.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_sec_anchor_buf.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_clock_gating.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_ram_1p_pkg.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_clock_mux2.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_fifo_sync.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_flop.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_prince.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_ram_1p.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_subst_perm.sv" \
  "$ROOT/third_party/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_fifo_sync_cnt.sv" \
  "$ROOT/htest/tb_rtos.sv"
riscv64-unknown-elf-size "$OUT/rtos.elf"
(cd "$OUT" && "$OUT/obj/Vtb_rtos") | tee "$OUT/sim.log"
grep -q "FREERTOS_IBEX_RTL_PASS" "$OUT/sim.log"
