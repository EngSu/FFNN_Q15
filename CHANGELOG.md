# Changelog

## v0.1.0

### Repository Initialization

- Created project structure
- Added documentation
- Added data directory
- Added floating-point reference model

## v1-baseline
- Q1.15 RTL pipeline: multiplier, MAC, two-PE datapath, ROM + controller, Q30 to Q4.12, sigmoid LUT, output layer, top level.

## v1.0-sim-2115
- End-to-end RTL regression on all 2,115 images matches the C reference at every intermediate value.
- Vivado out-of-context build script added (not run yet).
