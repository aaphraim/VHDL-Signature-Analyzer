
# Simulation & Verification

This directory contains simulation results used to verify the reconstructed VHDL implementation of the Signature Analyzer.

The design was tested in **Active-HDL** at both the unit and system levels. The goal was to verify the core LFSR logic independently and then confirm that the complete design operates correctly as an integrated system.

## Verification Approach

Two main simulations were performed:

| Test | Purpose |
| --- | --- |
| **LFSR Unit Test** | Verify signature generation and clear behavior |
| **Full-System Integration Test** | Verify the complete measurement sequence and interaction between modules |

---

## 1. LFSR Unit Test

The first test focuses only on the `hp5004a_lfsr` module.

A self-checking testbench applies a known 16-bit data stream:

```text
1000000000000000
```

For this input, the expected signature is:

```text
814A
```

The testbench automatically checks the generated signature using a VHDL assertion.

It also tests the LFSR `clear` input to confirm that the register returns to:

```text
0000
```

### Results

Both checks passed:

```text
PASS: LFSR produced expected signature 814A
PASS: LFSR cleared successfully
```

### Waveform

![LFSR Unit Test](lfsr_unit_test.png)

The waveform shows the LFSR updating as the input stream is processed. The signature progresses through several intermediate values before reaching the expected final result.

Near the end of the measurement:

```text
... → 1029 → 2052 → 40A5 → 814A
```

After `clear` is asserted:

```text
814A → 0000
```

This test verifies that the core signature-generation logic produces the expected result and can be reset for another measurement.

---

## 2. Full-System Integration Test

The second simulation tests the complete `hp5004a` design rather than an individual module.

The integration test includes:

- START edge detection
- STOP edge detection
- CLOCK edge detection
- measurement gate generation
- DATA sampling
- LFSR signature generation
- buffer loading
- LFSR clearing
- repeated measurements

### Measurement Sequence

The testbench simulates signals that would normally come from a device under test (DUT).

The overall sequence is:

```text
Selected START edge detected
            ↓
     Measurement gate opens
            ↓
 Selected CLOCK edges sample DATA
            ↓
      LFSR updates signature
            ↓
 Selected STOP edge detected
            ↓
     Measurement gate closes
            ↓
 Final signature stored in buffer
            ↓
         LFSR cleared
            ↓
   Ready for another measurement
```

### Test Pattern

The same known data stream is used:

```text
1000000000000000
```

which produces:

```text
814A
```

The measurement is then repeated to verify that the system can complete one measurement, preserve the result, clear the LFSR, and successfully begin another measurement.

### Waveform

![Full-System Integration Test](integration_test.png)

The integration waveform shows the internal control and data signals working together.

During each measurement:

- `start_edge_sig` detects the selected START event
- `gate_sig` becomes active during the measurement window
- `clock_edge_sig` enables the LFSR at the selected CLOCK edges
- `lfsr_sig` changes as DATA is processed
- `stop_edge_sig` detects the end of the measurement
- `buff_ld_en_sig` loads the completed result into the buffer
- `buffer_sig` holds the completed `814A` signature
- `lfsr_sig` clears to `0000` before the next measurement

The buffered signature remains stable while the LFSR begins processing the next measurement.

---

## Verification Results

| Verification | Expected Result | Status |
| --- | --- | :---: |
| Known 16-bit test stream | Signature = `814A` | **PASS** |
| LFSR clear | Signature returns to `0000` | **PASS** |
| START edge detection | Opens measurement window | **PASS** |
| STOP edge detection | Ends measurement window | **PASS** |
| CLOCK edge sampling | LFSR updates on selected events | **PASS** |
| Buffer operation | Completed signature remains stored | **PASS** |
| Repeated measurement | LFSR clears and processes another stream | **PASS** |

## Testbenches

The VHDL testbenches used for verification are located in:

```text
testbench/
├── unit/
│   └── hp5004a_lfsr_tb.vhd
│
└── integration/
    └── hp5004a_tb.vhd
```

Additional unit testbenches for individual display components are also available in the `testbench/unit/` directory.

## Summary

The simulation results confirm that the reconstructed design correctly generates the expected signature, stores the completed result, clears the LFSR between measurements, and performs consecutive measurement cycles.

These simulations provide the current functional verification of the VHDL implementation.