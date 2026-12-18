# Testbench Design Notes

## Project Title

SWYNEX Digital Controller – Testbench Simulation

## Objective

The objective of this task is to simulate Verilog testbench cases and compare the observed outputs with the expected outputs.

## Design Under Test

The Digital Controller developed in Task 2 is used as the Design Under Test (DUT).

## Input Signals

| Signal | Width | Description |
|---|---|---|
| reset | 1 bit | Active-high reset |
| enable | 1 bit | Controller enable |
| input_a | 1 bit | First input |
| input_b | 1 bit | Second input |

## Output Signal

| Signal | Width | Description |
|---|---|---|
| output_y | 1 bit | Controller output |

## Boolean Expression

`output_y = ~reset & enable & input_a & input_b`

## Testbench Approach

A Verilog testbench is used to apply input combinations to the Digital Controller and observe its output.

The testbench verifies:
- Normal input operation.
- Missing or unknown input condition.
- Constraint violation condition.
- All 16 supplied practice-data records.

## Simulation Method

- Initialize the input signals.
- Apply the selected test conditions.
- Allow simulation time for output evaluation.
- Capture the observed output.
- Compare expected and observed values.
- Record PASS or FAIL results.

## Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave (optional)

## Assumptions

- The design is combinational.
- Reset is active-high.
- Enable is active-high.
- Normal inputs are single-bit binary values.
- Additional unknown-input test cases are synthetic.

## Design Status

Testbench development and simulation verification in progress.
