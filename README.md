# EPD: Adaptive Elasto-Plastic Decomposition for Nonlinear SSI Analysis

This repository provides the executable implementation, OpenSees model files, input data, and representative output files used for the numerical examples in:

**An Adaptive Elasto-Plastic Decomposition Framework for Efficient Nonlinear Dynamic Analysis of Soil-Structure Interaction Systems**

The repository is intended to support reproduction of the numerical results reported in the manuscript.

## Repository contents

```text
EPD/
├─ example1/   # 2D plane-strain layered soil example
└─ example2/   # 3D pile-soil-structure interaction example
```

### Example 1: 2D layered soil model

Main analysis files:

- `main.tcl` — full Newton-Raphson analysis
- `main_initial.tcl` — initial-stiffness modified Newton-Raphson analysis
- `main_sub.tcl` — fully converged EPD analysis
- `main_sub_limited.tcl` — limited-iteration EPD analysis
- `OpenSees.exe` — executable containing the EPD implementation
- `elements.tcl`, `node.tcl` — supporting model files
- `elcentro.txt` — input ground-motion file used by the supplied scripts
- `results.m`, `results_main_sub.m` — MATLAB post-processing scripts

Representative response files (`*.out`) are also included for comparison with reproduced results.

### Example 2: 3D pile-soil-structure interaction model

Main analysis files:

- `main.tcl` — full Newton-Raphson analysis
- `main_sub.tcl` — fully converged EPD analysis
- `main_sub_limited.tcl` — limited-iteration EPD analysis
- `OpenSees.exe` — executable containing the EPD implementation
- `Node.tcl`, `Elements.tcl`, `Sections.tcl`, `RCRectSection.tcl` — supporting model files
- `tabasFN.txt` — input ground-motion file
- `results.m` — MATLAB post-processing script
- `plot_replacement_states_left.m` — plotting script for the adaptive replacement states

Representative structural and soil response files (`*.out`) are included.

## Requirements

- 64-bit Windows
- The supplied `OpenSees.exe`
- MATLAB is optional and is only required for the provided post-processing scripts.


## Running the examples

Run each analysis from its own example directory so that all relative file paths are resolved correctly.

For example, in Windows Command Prompt:

```bat
cd example1
OpenSees.exe main_sub.tcl
```

The other analyses can be run in the same way:

```bat
OpenSees.exe main.tcl
OpenSees.exe main_initial.tcl
OpenSees.exe main_sub.tcl
OpenSees.exe main_sub_limited.tcl
```

For the 3D example:

```bat
cd example2
OpenSees.exe main.tcl
OpenSees.exe main_sub.tcl
OpenSees.exe main_sub_limited.tcl
```

The analysis may take substantial time depending on the computer used.

## Analysis variants

The supplied scripts reproduce the principal solution strategies compared in the manuscript:

| Example | Script | Solution strategy |
|---|---|---|
| 2D | `main.tcl` | Full Newton-Raphson |
| 2D | `main_initial.tcl` | Initial-stiffness modified Newton-Raphson |
| 2D | `main_sub.tcl` | Fully converged EPD |
| 2D | `main_sub_limited.tcl` | Limited-iteration EPD |
| 3D | `main.tcl` | Full Newton-Raphson |
| 3D | `main_sub.tcl` | Fully converged EPD |
| 3D | `main_sub_limited.tcl` | Limited-iteration EPD |

The EPD analyses use the `LinearSubstructure` algorithm implemented in the supplied executable. Detailed numerical settings, convergence criteria, thresholds, time steps, and recorders are defined directly in the corresponding Tcl files.

## Output and post-processing

Running the analyses generates response files in the corresponding example directory. The supplied MATLAB scripts can be used to reproduce representative comparisons of:

- displacement, velocity, and acceleration histories;
- soil stress-strain responses;
- structural force/deformation responses; and
- adaptive nonlinear stiffness-replacement states.

Existing output files are provided as reference results. If an analysis is rerun, newly generated files may replace files with the same names.

## Reproducibility note

All model definitions, loading records, analysis scripts, the executable implementation of the proposed EPD framework, and representative result files required for the two numerical examples are included in this repository.

For questions regarding the implementation or numerical examples, please contact the corresponding author of the manuscript.
