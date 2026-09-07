
# Design Notes

This document provides a simple breakdown of the main parts of the Signature Analyzer and how they work together.

## System Overview

The Signature Analyzer uses four main signals from the device being tested:

- **START** – identifies the beginning of a measurement
- **STOP** – identifies the end of a measurement
- **CLOCK** – determines when data is sampled
- **DATA** – the digital data stream being analyzed

The sampled data is processed by a 16-bit LFSR to produce a compact hexadecimal signature.

## 1. Edge Selection

Three `select_edge` modules are used for:

- START
- STOP
- CLOCK

Each module can detect either a rising or falling edge.

The `starte`, `stope`, and `clocke` inputs determine which edge is selected.

This allows the analyzer to control exactly which transitions define the measurement and sampling events.

## 2. Measurement Control

The `gate_gen` module controls the measurement window.

It is implemented using a four-state Moore finite state machine.

The selected START edge begins the measurement by opening the internal gate.

The selected STOP edge ends the measurement.

The controller also generates the signal used to store the completed signature in the buffer.

## 3. Signature Generation

The `hp5004a_lfsr` module generates the 16-bit signature.

While the measurement gate is active, DATA is sampled when the selected CLOCK edge is detected.

Each sampled bit updates the LFSR.

The LFSR is based on the polynomial:

**x^16 + x^12 + x^9 + x^7 + 1**

After the complete data stream has been processed, the LFSR contains the resulting signature.

## 4. Buffer Register

The `buffer_reg` stores the completed LFSR signature at the end of the measurement gate.

Without the buffer, the displayed value would continue changing as new measurements are performed.

The buffer keeps the completed result stable while the LFSR is cleared and prepared for another measurement.

## 5. Display System

The completed 16-bit signature represents four hexadecimal characters.

For example:

```text
814A