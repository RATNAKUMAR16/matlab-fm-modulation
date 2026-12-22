# MATLAB FM Modulation and Demodulation

Simulate complex-baseband FM and estimate the normalized message from phase increments.

## Objective
Relate message amplitude to instantaneous frequency deviation.

## Technologies Used
MATLAB-compatible base complex arithmetic.

## Requirements
MATLAB or GNU Octave. Runtime validation was unavailable in this session.

## Working Principle
Phase integrates `2*pi*deviation*m/fs`; demodulation uses angle differences of adjacent complex samples. One initial sample is lost in differential decoding.

## Implementation
`src/fm_modem.m` produces the complex sequence and decoded estimates; tests check output size and recovered samples.

## Execution Instructions
Add `src` to path; run `examples/demo.m` and `tests/test_fm_modem.m`.

## Circuit Diagram
Not applicable: complex-baseband simulation only, not RF transmission.

## Results and Output
Values are computed from synthetic messages; no RF or hardware result is claimed.

## Applications
FM phase/frequency concepts and modulation study.

## Future Improvements
Add noise, carrier offset, and BER/error plots.
