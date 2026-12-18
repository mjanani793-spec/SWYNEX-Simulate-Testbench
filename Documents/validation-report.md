# Validation Report

## Project Title

SWYNEX Digital Controller – Task 3: Simulate Testbench

## Objective

The objective is to simulate the Verilog testbench cases and compare the observed outputs with the expected outputs using the supplied synthetic practice dataset.

## Design Under Test

The Digital Controller developed in Task 2 is used as the Design Under Test (DUT).

**Boolean Expression:**

`output_y = ~reset & enable & input_a & input_b`

## Simulation Environment

| Parameter | Details |
|---|---|
| Hardware Description Language | Verilog HDL |
| Code Editor | Visual Studio Code |
| Simulator | Icarus Verilog |
| Waveform Viewer | GTKWave (Optional) |
| Design Type | Combinational Logic |

## Validation Test Cases

| Test ID | Test Condition | Expected Output |
|---|---|---|
| T01 | Normal input operation | 0 or 1 as specified in practice data |
| T02 | Missing or unknown input | To be verified in simulation |
| T03 | Constraint violation | To be verified in simulation |

## Practice Dataset Verification

The supplied practice dataset contains 16 records and six fields.

| Parameter | Details |
|---|---|
| Total test records | 16 |
| Input signals | 4 |
| Expected output signal | 1 |
| Dataset type | Synthetic practice data |

All 16 records will be simulated and compared against their expected outputs.

## Validation Procedure

- Load the Digital Controller design.
- Run the Verilog testbench.
- Apply the supplied practice-data inputs.
- Observe the simulated output.
- Compare expected and observed results.
- Record PASS or FAIL status.
- Capture simulation output screenshots.

## Validation Results

| Test ID | Expected | Observed | Status | Evidence |
|---|---:|---:|---|---|
| T01 | Pending | Pending | Pending | Pending |
| T02 | Pending | Pending | Pending | Pending |
| T03 | Pending | Pending | Pending | Pending |

## Acceptance Criteria

| No. | Requirement | Status |
|---|---|---|
| 1 | Verilog testbench is available | Pending |
| 2 | Testbench simulation executes successfully | Pending |
| 3 | Expected and observed outputs are compared | Pending |
| 4 | At least three validation cases are recorded | Pending |
| 5 | Simulation evidence is captured | Pending |
| 6 | Validation results are documented | Pending |

## Limitations

- Verification is performed using simulation.
- No physical FPGA or ASIC implementation is included.
- Unknown input conditions are evaluated separately from normal binary operation.
- The validation is limited to the supplied synthetic practice data and documented additional test cases.

## Conclusion

The validation report will be finalized after completing testbench simulation and comparing the expected and observed outputs.

**Current Status:** Simulation and validation in progress.
