
# Hardware Implementation

The original Signature Analyzer was implemented and tested on programmable logic hardware during the course laboratory.

## Original Implementation

After the VHDL design was completed and simulated, it was prepared for implementation on the laboratory hardware.

The implementation process included:

1. Synthesizing the VHDL design
2. Performing the required implementation steps for the target programmable logic device
3. Generating the programming file
4. Programming the target hardware
5. Testing the completed design using the laboratory setup

This allowed the Signature Analyzer to be tested on physical hardware in addition to simulation.

## Current Repository

The original laboratory hardware and programming file are no longer available.

The source code in this repository is a cleaned and reconstructed version of the original VHDL design.

Because the original hardware setup is no longer accessible, the reconstructed design has been reverified through functional simulation in Active-HDL.

Current verification includes:

- START and STOP measurement control
- Selectable CLOCK-based data sampling
- 16-bit LFSR signature generation
- Signature buffering
- LFSR clearing between measurements
- Repeated measurements

For the known test stream:

```text
1000000000000000
```

the reconstructed design produces the expected signature:

```text
814A
```

See the [`simulation`](../simulation/) folder for the current verification results.
```
