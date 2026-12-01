# FFNN_Q15

## Fixed-point (Q1.15) feed-forward neural network in Verilog, verified in simulation

FFNN_Q15 is a 784 → 2 → 2 feed-forward network for two-class MNIST classification, built as a C reference model plus a Verilog RTL datapath. It targets the Xilinx Zynq-7000 (ZedBoard) as a *future* platform.

> **Status: simulation only.** Nothing in this repository has been synthesized, implemented, or run on a ZedBoard.
> **Not a systolic array.** The datapath is two processing elements (one per hidden neuron) fed by a broadcast input stream, output-stationary. Data does not pass from PE to PE. This project was renamed from *SystolicNN-Zynq* for that reason. My separate GEMM project covers systolic arrays.

## What exists

| Part | State |
| --- | --- |
| Floating-point C reference | done |
| Fixed-point (Q1.15) integer C model, 32-entry sigmoid LUT | done |
| Signed Q1.15 multiplier, 64-bit MAC (RTL) | simulated |
| Two-PE output-stationary hidden-layer datapath (RTL) | simulated |
| Synchronous ROM + hidden-layer controller (784 reads/MACs per image) | simulated |
| RTL activation, output layer, full inference | **not done** |
| Vivado synthesis / timing, board, AXI, drivers | **not done** |

## Network

- Topology 784 → 2 (sigmoid) → 2; class = argmax of the two output scores (no softmax needed for the class).
- Inputs and weights: signed Q1.15, 16-bit. Products: signed 32-bit (30 fractional bits). Accumulators: signed 64-bit.
- Hidden pre-activation: signed Q4.12, 16-bit. Sigmoid output: signed Q1.15 from a 32-entry LUT.

## Verification

C model (2,115 MNIST images):

- Integer C model vs floating-point reference: zero prediction mismatches.
- Integer C model vs existing C LUT path: zero prediction mismatches.
- Sigmoid LUT checked exhaustively over all 65,536 Q4.12 inputs: zero mismatches.
- Agreement between models is not accuracy against MNIST labels.

RTL (simulation, Icarus Verilog):

- Multiplier: directed arithmetic and boundary tests.
- MAC: cycle-by-cycle accumulation checks.
- Two-PE datapath: checked against the integer C reference.
- ROM-backed hidden layer: exact hidden-accumulator agreement with C on **two** MNIST images, including accumulations beyond the signed 32-bit range.

These results show functional correctness for the tested cases only. They say nothing about timing closure or hardware behavior.

## Layout

```text
rtl/{mac,pe,memory,control,hidden}   tb/{mac,pe,hidden}
simulator/{reference_c,fixed_point}  data/test_vectors/q15_baseline
docs/verification
```

## Next (if continued)

RTL Q30→Q4.12 conversion, RTL sigmoid LUT, output layer and classification, wider regression (more than two images in RTL).

## Related work

A newer 8-bit SIMD variant of this network is developed separately in SIMD-NN-Zynq.
