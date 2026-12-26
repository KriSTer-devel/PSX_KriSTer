# Sony PlayStation (PSX) for KriSTer (AMD Kria KV260)

KV260 port of **Sony PlayStation (PSX)** (`psx`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Console
- **Status:** **BUILT — BITSTREAM v4 READY (AWAITING LIVE HDMI TEST)**
- **Live HDMI Output:** SDRAM_BASE_ADDR=0x50000000 + 64MB DDRAM aperture + linear cache burst; pending live HDMI capture
- **Test Media:** Pending live KV260 BIOS/game verification *(no ROMs or BIOS files are included in this repository)*
- **PLL:** VCO `1000.000 MHz` (err `0.0035%`)

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/PSX_MiSTer](https://github.com/MiSTer-devel/PSX_MiSTer)
- **Upstream Commit:** `63e2dd67b952`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_psx_kv260.tcl`), clock-domain constraints (`core_async_clks.xdc`), drop-in core manifest (`psx.kvcore`), and `manifest.json`

## Building & Deploying

1. Clone the shared KriSTer base repositories alongside this core:
   ```bash
   git clone https://github.com/KriSTer-devel/Template_KriSTer.git
   git clone https://github.com/KriSTer-devel/Main_KriSTer.git
   git clone https://github.com/KriSTer-devel/PSX_KriSTer.git
   ```
2. Clone the upstream MiSTer core at commit `63e2dd67b952`:
   ```bash
   git clone https://github.com/MiSTer-devel/PSX_MiSTer.git PSX_KriSTer/upstream
   git -C PSX_KriSTer/upstream checkout 63e2dd67b952
   ```
3. Run Vivado 2024.1 in batch mode:
   ```bash
   export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
   export UPSTREAM_CORE_DIR="$(pwd)/PSX_KriSTer/upstream"
   vivado -mode batch -source PSX_KriSTer/kv260/build_psx_kv260.tcl
   ```
4. Deploy the generated `.bit.bin` and `kv260/psx.kvcore` using `Main_KriSTer` (`kv260-hps-daemon` / `kv260-menu`), providing your own legally obtained ROMs on `/media/fat/games`.

## License & Media Policy

This repository contains **source code only**. No copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here. Upstream RTL retains its original open-source license from `https://github.com/MiSTer-devel/PSX_MiSTer`.
