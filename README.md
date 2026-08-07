<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:0a0a0a,50:1a1a1a,100:2d2d2d&height=140&section=header&text=NyxOS-Ada&fontSize=44&fontColor=825AD2&animation=fadeIn&fontAlignY=55" />
</div>

<p align="center"><strong>NyxOS, rebuilt from scratch in Ada — a freestanding Multiboot kernel that boots on bare metal</strong></p>

<p align="center">
  <img src="https://img.shields.io/badge/language-Ada-825AD2?style=flat" />
  &nbsp;
  <img src="https://img.shields.io/badge/arch-x86-825AD2?style=flat" />
  &nbsp;
  <img src="https://img.shields.io/badge/boots-yes-2ea44f?style=flat" />
  &nbsp;
  <a href="https://github.com/kazah-png/nyx-os"><img src="https://img.shields.io/badge/family-NyxOS-800080?style=flat" /></a>
</p>

---

## About

Part of the **[NyxOS](https://github.com/kazah-png/nyx-os) family** — the same OS, rebuilt from zero in a different language each time. This is the **Ada** cut, compiled with every check suppressed (`-gnatp`) and **no GNAT runtime** — the object has zero runtime dependencies. A Multiboot assembly stub calls `Kmain`, which overlays the VGA text buffer as an imported array at `0xB8000` and paints the banner.

<div align="center">
  <img src="screenshot.png" alt="NyxOS-Ada booting in QEMU" width="640" />
  <p><em>NyxOS-Ada booting in QEMU — Ada writing to a memory-mapped VGA array</em></p>
</div>

**Why Ada:** strong typing, representation clauses (memory-mapped arrays at a fixed `Address`), and a heritage of high-assurance systems. Proven in the wild by Ironclad.

## Build & run

Needs `gnat` (14) + `gcc-14`, `nasm`, `ld`, and `qemu`.

```bash
make        # -> nyxos-ada.elf  (verified Multiboot with grub-file)
make run    # boot it in QEMU
```

## Layout

- `boot.asm` — Multiboot header + entry stub that calls `kmain`
- `kmain.ads` / `kmain.adb` — the C-visible spec and the freestanding Ada body
- `linker.ld` — links the kernel at 1 MiB, Multiboot header first
- `Makefile` — build and boot

## Status

Early — it boots and paints the screen. Next up: a GDT, interrupts, and a VGA console package.
