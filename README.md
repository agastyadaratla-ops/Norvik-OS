# Norvik OS

> A clean, powerful OS built for everyday users — combining Linux's 
> openness, Windows compatibility, and Mac-level optimization.

---
Current Version: Norvik 0.0.1 — it boots. Someday it will run on its own hardware.*

## Vision

Most operating systems were built for engineers.
Norvik is built for everyone else — while still giving engineers 
everything they need underneath.

The best tool is the one you never think about. You think about 
your work, your music, your people. Norvik handles the rest quietly.

---

## Core Principles

- **Calm** — no noise, no clutter, no interruptions
- **Powerful** — full control for those who want it
- **Compatible** — Windows apps run seamlessly
- **Fast** — lean kernel, nothing wasted
- **Yours** — open source, every setting accessible

---

## Current Status

> Version 0.0.1 — Kernel boots and prints to screen

---

## Roadmap

### Phase 1 — Foundation (in progress)
- [x] Cross compiler toolchain
- [x] Kernel boots
- [x] VGA text output
- [ ] Keyboard input
- [ ] Memory management
- [ ] Basic filesystem

### Phase 2 — Usability
- [ ] Working shell
- [ ] Process management
- [ ] Network stack
- [ ] Basic driver support

### Phase 3 — Compatibility
- [ ] Windows app micro-VM layer
- [ ] Migration tool from Windows/Mac
- [ ] App store

### Phase 4 — Experience
- [ ] GUI
- [ ] Premium visual design
- [ ] Zero friction installer
- [ ] Cloud offloading for heavy apps

### Phase 5 — Hardware
- [ ] Own CPU architecture
- [ ] Own GPU architecture  
- [ ] Norvik native hardware

---

## Building Norvik

### Requirements
- WSL2 Ubuntu or any Linux distro
- i686-elf cross compiler
- NASM
- QEMU
- GRUB

### Build and run
```bash
make
qemu-system-i386 -cdrom norvik.iso
```

---

## Contributing

Norvik is in its earliest stages. If you believe the status quo 
deserves a challenge, contributions are welcome.

---

## About

Built from scratch by a 15 year old who wanted an OS that felt 
like a luxury item and worked for everyone.

Named after nothing. Means everything.

---

Norvik 0.0.1 — it boots. Someday it will run on its own hardware.*
