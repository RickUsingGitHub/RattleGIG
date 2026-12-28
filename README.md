# RattleGIG — SOLARIS RIFT (Rattle Edition (v0.1.0-prev.4))

**[▶ Play Live in Browser](https://rickusinggithub.github.io/RattleGIG/)** · **All Editions:** [CGIG](https://rickusinggithub.github.io/CGIG/) · [RustGIG](https://rickusinggithub.github.io/RustGIG/) · [BloodGIG](https://rickusinggithub.github.io/BloodGIG/) · [RattleGIG](https://rickusinggithub.github.io/RattleGIG/)

![SOLARIS RIFT Ultra Sweat Preview](preview_ultra.png)

A **100% from-scratch 3D SDF raymarched canyon flight-shooter** running entirely on CPU inside WebAssembly. Zero external libraries, zero crates/packages, zero images, zero fonts, zero audio files, zero CDNs.

## What Makes the Browser Sweat
- **Resolution:** `480×270` RGBA8888 software framebuffer (`129,600` pixels/frame), upscaled crisp to `960×540`.
- **Three Quality Tiers (`Q` or buttons):**
  - `FAST`: `240×135` internal (2×2 blocks), 20 canyon SDF raymarch steps.
  - `HIGH`: `480×270`, 28 canyon SDF steps, analytical obsidian grid sea + entity reflections.
  - `ULTRA SWEAT`: `480×270`, 42 canyon SDF steps + 10-step soft shadows + **16-step secondary raymarched reflection bounce** off the rippling obsidian sea.
- **Full 3D Scene:** Swept-wing player interceptor SDF with canted tail fins & twin ion thrusters, terraced canyon walls with glowing cyan/amber veins, periodic Rift Arches, alternating crystal pylons, synthwave segmented solar disc, rotating golden Chrono-Gates (`×1`→`×8` combo), Scout/Prism drones, **Rift Titan Core** boss every 1,500m, dynamic point-light explosions, ACES filmic tone mapping, ordered 4×4 Bayer dithering, embedded `5×7` bitmap HUD, and procedural WebAudio SFX events.

## Controls
- **Move:** `WASD` / Arrow Keys (or click-drag on canvas)
- **Fire Twin Plasma:** `Space` (or Left Mouse)
- **Phase-Boost (ram drones!):** `Shift` (or Right Mouse)
- **Cycle Quality:** `Q` (`FAST` → `HIGH` → `ULTRA SWEAT`)
- **Pause / Restart:** `P` / `R`

## Cross-Language Benchmark & Token Estimate (Node 24.18.0)

| Edition | Language | Lines / SLOC | Src Bytes | Raw WASM | Gzip | Brotli | Sim/tick | 3D High (28s) | 3D Ultra Sweat | Sim Hash | Build | Est. Tokens |
| :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: | ---: | ---: |
| **CGIG** | C11 (freestanding) | 1,488 / 1,258 | 62,276 B | 70,315 B | 21,313 B | 16,112 B | 0.21 µs | 70.55 ms (14.2 FPS) | 100.11 ms (10.0 FPS) | `0x031d8f2e` | 0.48s | ~33,688 |
| **RustGIG** | Rust 1.101.0 (no_std) | 1,219 / 1,137 | 64,072 B | 84,097 B | 23,671 B | 18,367 B | 0.20 µs | 67.14 ms (14.9 FPS) | 101.36 ms (9.9 FPS) | `0x031d8f2e` | 0.93s | ~22,861 |
| **BloodGIG** | Blood v0.0.25 (zero unsafe) | 1,722 / 1,563 | 67,225 B | 74,609 B | 23,040 B | 18,500 B | 0.22 µs | 73.65 ms (13.6 FPS) | 115.94 ms (8.6 FPS) | `0x031d8f2e` | 1.73s | ~26,291 |
| **RattleGIG** | Rattle + ygg-rattle-wasm | 1,243 / 1,152 | 63,520 B | 38,929 B | 15,531 B | 13,392 B | 0.22 µs | 82.21 ms (12.2 FPS) | 119.61 ms (8.4 FPS) | `0x031d8f2e` | 0.90s | ~22,716 |

> **Note on Token Estimates:** Source tokens are measured as `source_bytes ÷ 3.8`. Total estimated tokens add measured edit/diagnostic churn plus estimated per-language planning/turn overhead (C designed the entire game & fixed visual polish first; Rust/Blood/Rattle ported from that locked spec). All 4 editions produce **bit-exact simulation state (`0x031d8f2e`)** and pixel-identical renders (except edition badge text/color).

## This Edition (RattleGIG)
- **Toolchain:** `rattle.exe mir + ygg-rattle-wasm + wasm-opt -O3`
- **Compile Iterations:** 2 (contracts.rt AnTT brace syntax fix)
- **Safety / Architecture Notes:** SyncCell globals; AnTT contracts parsed (proofs require Linux)
- **Source Files:** `src/main.rt`, `src/contracts.rt`, `src/font.rt`

## Part of the `*GIG` (Gemini Invented Game) Series
- [CGIG](https://github.com/RickUsingGitHub/CGIG) — freestanding C11
- [RustGIG](https://github.com/RickUsingGitHub/RustGIG) — `#![no_std]` Rust
- [BloodGIG](https://github.com/RickUsingGitHub/BloodGIG) — zero-`unsafe` Blood Lang v0.0.25
- [RattleGIG](https://github.com/RickUsingGitHub/RattleGIG) — Rattle + `ygg-rattle-wasm` + `wasm-opt -O3`
