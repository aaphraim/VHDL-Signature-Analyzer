
# VHDL Signature Analyzer

A VHDL-based digital signature analyzer inspired by the **HP 5004A Signature Analyzer**.

The system samples a digital data stream and compresses it into a 16-bit signature using a Linear Feedback Shift Register (LFSR). START, STOP, and CLOCK signals control when data is collected, while the completed signature is stored and sent to a four-digit seven-segment display.

The project was originally implemented and tested on programmable logic hardware as part of a Digital System Design laboratory. The VHDL design was later reconstructed, cleaned, and reverified through functional simulation.

## System Architecture

<p align="center">
  <img src="docs/architecture.png" alt="Signature Analyzer Architecture" width="900">
</p>

The system is divided into four main parts:

1. **Edge Selection** – Detects the selected rising or falling edges of the START, STOP, and CLOCK signals.
2. **Measurement Control** – Controls when a measurement begins and ends.
3. **Signature Generation** – Processes the sampled data using a 16-bit LFSR.
4. **Display System** – Stores the completed signature and displays it using four multiplexed seven-segment digits.

More details about the design are available in [`docs/design-notes.md`](docs/design-notes.md).

## How It Works

The START and STOP inputs define the measurement window.

Each START, STOP, and CLOCK input has an edge-selection control that determines whether a rising or falling edge should be detected.

When the selected START edge is detected, the measurement gate opens.

While the gate is active, DATA is sampled whenever the selected CLOCK edge occurs. Each sampled bit updates the 16-bit LFSR.

At the end of the measurement gate:

- the completed signature is stored in a buffer
- the LFSR is cleared for the next measurement
- the buffered signature remains available for display

The LFSR is based on the polynomial:

**x^16 + x^12 + x^9 + x^7 + 1**

## VHDL Modules

### Edge Detection & Control

| Module | Purpose |
| --- | --- |
| `select_edge.vhd` | Detects the selected rising or falling edge |
| `gate_gen.vhd` | FSM that controls the measurement window and buffer loading |

### Signature Generation

| Module | Purpose |
| --- | --- |
| `hp5004a_lfsr.vhd` | Generates the 16-bit signature |
| `buffer_reg.vhd` | Stores the completed signature |

### Display System

| Module | Purpose |
| --- | --- |
| `prescalar.vhd` | Generates a slower enable signal for the display |
| `digit_counter.vhd` | Cycles through the four display digits |
| `mux_4x_4to1.vhd` | Selects one 4-bit portion of the signature |
| `decoder_1of4.vhd` | Selects the active display digit |
| `funny_hex_seven.vhd` | Converts a 4-bit value into the HP-style seven-segment representation |
| `multiplexed_display_driver.vhd` | Controls the multiplexed four-digit display |

### Top Level

`hp5004a.vhd` connects the control, signature-generation, buffering, and display modules into the complete system.

## Verification

The reconstructed design was compiled and functionally simulated using **Active-HDL**.

### LFSR Unit Test

A self-checking testbench was created for the LFSR using the 16-bit test stream:

```text
1000000000000000
```

Expected signature:

```text
814A
```

The testbench confirmed that:

- the expected `814A` signature was generated
- the LFSR correctly cleared back to `0000`

<p align="center">
  <img src="simulation/lfsr_unit_test.png" alt="LFSR Unit Test Waveform" width="900">
</p>

### Full-System Integration Test

The complete `hp5004a` design was also simulated using an integration testbench.

The waveform below demonstrates the full measurement process, including:

- START and STOP detection
- CLOCK edge detection
- measurement gate generation
- data sampling
- signature generation
- signature buffering
- LFSR clearing
- repeated measurements

<p align="center">
  <img src="simulation/integration_test.png" alt="Full-System Integration Test Waveform" width="900">
</p>

Additional verification details are available in [`simulation/README.md`](simulation/README.md).

## Hardware Implementation

The original design was implemented and tested on programmable logic hardware during the course laboratory.

The original programming files and laboratory hardware are no longer available. The source code in this repository is a cleaned and reconstructed version of the design and has been reverified through functional simulation.

See [`hardware/README.md`](hardware/README.md) for additional information.

## Repository Structure

```text
VHDL-Signature-Analyzer/
│
├── src/
│   ├── control/
│   ├── signature/
│   ├── display/
│   └── top/
│
├── testbench/
│   ├── unit/
│   └── integration/
│
├── simulation/
│   ├── README.md
│   ├── lfsr_unit_test.png
│   └── integration_test.png
│
├── docs/
│   ├── architecture.png
│   └── design-notes.md
│
├── hardware/
│   └── README.md
│
├── .gitignore
└── README.md
```

## Tools & Technologies

- VHDL
- Active-HDL
- Programmable Logic Design
- Digital System Design
- Finite State Machines (FSMs)
- Linear Feedback Shift Registers (LFSRs)
- CRC-Based Signature Analysis
- Functional Simulation & Verification
- Multiplexed Seven-Segment Displays

## Author

**Ann Aphraim**

Computer Engineering & Applied Mathematics and Statistics
