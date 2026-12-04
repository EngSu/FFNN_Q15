# FFNN_Q15

## Fixed-point (Q1.15) feed-forward neural network in Verilog

FFNN_Q15 is a 784 → 2 → 2 feed-forward network for two-class MNIST classification: a C reference model plus a complete Verilog RTL inference pipeline, verified in simulation against the C model. The target platform is the Zynq-7000 (ZedBoard). Formerly named SystolicNN-Zynq.

Built as a hardware/software co-design exercise: a C golden model defines the fixed-point behaviour (formats, rounding, saturation, LUT indexing), and the Verilog RTL is verified bit-exactly against it on 2,115 MNIST images (labels 0 and 1), checking every intermediate value, not just the final class.

**Status:** complete RTL inference, verified in simulation on all 2,115 images. Synthesis, timing, board bring-up, AXI and drivers are not done yet (see the table).

## Architecture

```text
image ROM ─┐
           ├─> PE0 (acc0) ─> Q30→Q4.12 ─> sigmoid LUT ─┐
weight ROM ┤                                            ├─> output layer ─> compare ─> class
           └─> PE1 (acc1) ─> Q30→Q4.12 ─> sigmoid LUT ─┘
```

Both PEs receive the same input stream; each has its own weights and accumulator.

- **Hidden layer:** two processing elements (one per hidden neuron), output-stationary: each PE keeps its own accumulator while the 784 inputs stream through. Each input and weight pair is read from a synchronous ROM, multiplied (signed Q1.15 × Q1.15 → 32-bit), and accumulated in a signed 64-bit register (30 fractional bits).
- **Activation:** Q30 → Q4.12 (round-to-nearest-even, saturating), then a 32-entry sigmoid LUT (Q4.12 → Q1.15).
- **Output layer:** Q1.15 × Q1.15 → Q30 scores. **Prediction:** class 0 if score0 ≥ score1, else class 1.
- **Control:** `start` is ignored while busy; `done` pulses for one cycle when `prediction` and all debug results are valid.

| Quantity | Format |
| --- | --- |
| Input pixels, weights | signed Q1.15, 16-bit |
| Products | signed 32-bit (30 fractional bits) |
| Hidden accumulators | signed 64-bit (30 fractional bits) |
| Hidden pre-activations | signed Q4.12, 16-bit |
| Sigmoid outputs | signed Q1.15, 16-bit (32-entry LUT) |
| Scores | signed 64-bit (30 fractional bits) |

## Status

| Part | State |
| --- | --- |
| Floating-point C reference, fixed-point C model, sigmoid LUT | done |
| Multiplier, 64-bit MAC, two-PE datapath, ROM + controller | simulated |
| Q30→Q4.12, sigmoid LUT, output layer, top level | simulated |
| Full inference, all 2,115 images, every intermediate value vs C | simulated (see below) |
| Vivado synthesis, timing, utilization | script written (`scripts/vivado/build_top.tcl`), **not run yet** |
| Image-load interface (currently one image is baked into the ROM) | not done |
| ZedBoard bring-up, AXI, Linux driver | not done |

## Verification

C model (2,115 MNIST images): the integer model agrees with the floating-point reference on every prediction; the sigmoid LUT matches exhaustively over all 65,536 Q4.12 inputs. Agreement between models is not accuracy against the MNIST labels: against the labels the integer model makes 6 errors on 2,115 images (about 99.7% accuracy). This is a two-class task, far easier than 10-class MNIST.

RTL (Icarus Verilog), against `expected_inference_all_2115.csv` from the C model:

- Unit tests: multiplier, MAC, two-PE array, Q30→Q4.12, sigmoid LUT (exhaustive).
- End-to-end top: all 2,115 images, comparing hidden sums, Q4.12 pre-activations, sigmoid outputs, scores and prediction; one `done` pulse per image; a stray `start` while busy is ignored; asynchronous reset clears the results.
- A deliberate mutant that swaps the two activations is caught by the regression.

**Known gaps:** no image in this dataset produces equal scores, so the tie rule (score0 == score1 → class 0) is not exercised; a mutant that changes `>=` to `>` survives. No image reaches sigmoid saturation (covered only by the exhaustive LUT test). Results are simulation only: no timing closure or hardware behavior is implied.

## Limitations

- One image is baked into the ROM; there is no image loader yet.
- Simulation only: no synthesis, timing or board result exists.
- The tie rule and sigmoid saturation are not exercised through the full network (see Known gaps).

## Reproduce

```text
python3 scripts/gen_q15_images.py          # writes build/q15_images (also re-checks the 5 committed files)
iverilog -g2012 -o build/top rtl/mac/multiplier_q15.v rtl/mac/mac_q15.v rtl/pe/pe_output_stationary.v \
  rtl/pe/two_pe_array.v rtl/memory/rom_q15_sync.v rtl/control/hidden_layer_controller.v \
  rtl/hidden/hidden_layer_rom_top.v rtl/activation/q30_to_q412.v rtl/activation/sigmoid_lut32.v \
  rtl/output/output_layer_q15.v rtl/top/nn_inference_top.v tb/top/tb_nn_inference_top.sv
vvp build/top      # 5 committed images
vvp build/top +ALL # all 2,115 images (about 12 s)
```

Run from the repository root. Logs are in `docs/verification/`.

## Layout

```text
rtl/{mac,pe,memory,control,hidden,activation,output,top}
tb/{mac,pe,hidden,activation,top}
simulator/{reference_c,fixed_point,cpp}   golden/   scripts/   scripts/vivado/
data/test_vectors/q15_baseline            docs/
```

## Next

1. Run `scripts/vivado/build_top.tcl` (Vivado 2025.2, XC7Z020) and record utilization and timing.
2. Replace the baked-in image ROM with a loadable interface, then AXI-Lite control, then the ZedBoard.
