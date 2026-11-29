# HDLBits – Lemmings 3 & 4

Verilog implementations of the **Lemmings 3** and **Lemmings 4** challenges from [HDLBits](https://hdlbits.01xz.net/wiki/Main_Page).

A small digital logic project exploring finite state machines (FSMs), sequential logic, state transitions, and Verilog design.

## Challenges

Lemmings 3

- Six-state finite state machine.
- Walking, falling and digging behaviours.
- Direction changes based on collision detection.
- Asynchronous active-high reset.

Lemmings 4

- Seven-state finite state machine, including a terminal SPLAT state.
- Extends Lemmings 3 with fall-duration tracking.
- Implements a 5-bit counter to detect fatal falls exceeding the specified threshold.
- Saturating counter to prevent rollover.

## Tools & Languages

- **Language:** Verilog HDL
- **Platform:** HDLBits
- **Simulation:** Icarus Verilog
- **Waveform Viewer:** GTKWave

## Repository Structure

```text
hdlbits-lemmings/
├── README.md
├── lemmings3/
│   ├── lemmings3.v
│   └── testbench.v
└── lemmings4/
    ├── lemmings4.v
    └── testbench.v
```

## Purpose

A fun personal project to revisit digital design concepts and practise Verilog through HDLBits challenges.


*Inspired by the Lemmings problem series on HDLBits.*
