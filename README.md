# Clocked AND Logic Circuit Using Verilog

## 1. Project Overview

This project implements a clocked AND logic circuit using Verilog HDL. The circuit takes two data inputs (`a` and `b`), an enable signal, and a reset signal. The output is updated on the rising edge of the clock.

The output becomes HIGH only when both data inputs and the enable signal are HIGH, provided that reset is not asserted.

## 2. Project Objectives

- Design a simple synchronous digital logic circuit using Verilog HDL.
- Understand clock-driven sequential logic.
- Implement synchronous reset functionality.
- Use an enable signal to control the output.
- Verify the design using a Verilog testbench.

## 3. Design Description

The design is implemented in the module named `counter`.

### Inputs and output

| Signal | Direction | Description |
|---|---|---|
| `clk` | Input | Clock signal; the circuit updates on its rising edge |
| `reset` | Input | Active-HIGH synchronous reset |
| `a` | Input | First data input |
| `b` | Input | Second data input |
| `enable` | Input | Enable input |
| `expected_output` | Output | Registered output of the AND operation |

### Boolean expression

When reset is LOW, the output is:

`expected_output = a & b & enable`

When reset is HIGH at a rising clock edge:

`expected_output = 0`

The reset is synchronous because it is checked inside the `always @(posedge clk)` block.

## 4. Working Principle

1. The circuit waits for the rising edge of the clock.
2. At each rising edge, it checks the reset input.
3. If `reset = 1`, the output is cleared to `0`.
4. If `reset = 0`, the circuit evaluates `a & b & enable`.
5. The calculated value is stored in `expected_output` until the next rising clock edge.

The output is therefore registered and does not change immediately when an input changes; it updates at the next rising edge of the clock.

## 5. Truth Table

The following table shows the expected output when reset is LOW.

| a | b | enable | expected_output |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 |

When reset is HIGH at the active clock edge, the output is `0` for every combination of `a`, `b`, and `enable`.

## 6. Testbench Description

The testbench is defined in `testbench.v` using the module name `counter_tb`.

It performs the following operations:

- Generates a clock with a 10 ns period using `always #5 clk = ~clk`.
- Initializes the inputs and asserts reset.
- Applies different combinations of `a`, `b`, and `enable`.
- Tests the reset operation again.
- Uses `$monitor` to display the simulation time, inputs, and output.
- Uses `$finish` to stop the simulation.

The testbench checks different input combinations, including the case where all three logic inputs are HIGH and the case where enable is LOW.

## 7. Project File Structure

```text
Clocked-AND-Logic/
├── program counter.v   # Design module: counter
├── testbench.v         # Simulation testbench
└── README.md            # Project documentation
```

The uploaded ZIP archive also contains CSV practice files (`practice-data.csv`, `data-dictionary.csv`, and `validation-template.csv`). These are supplementary data files and are not required to compile or simulate the Verilog design.

## 8. Simulation Procedure

1. Open your Verilog simulation tool (for example, ModelSim or QuestaSim).
2. Create a project and add `program counter.v` and `testbench.v`.
3. Compile the design module first.
4. Compile the testbench.
5. Set `counter_tb` as the simulation top-level module.
6. Run the simulation until it reaches `$finish`.
7. Observe the waveform or transcript output.
8. Verify that the output is `1` only when `reset = 0`, `a = 1`, `b = 1`, and `enable = 1` at a rising clock edge. Verify that reset clears the output at a rising edge.

## 9. Expected Result

The simulation should show that:

- The output becomes `0` when reset is asserted at a rising clock edge.
- The output becomes `0` when any one of `a`, `b`, or `enable` is LOW.
- The output becomes `1` when all three inputs are HIGH and reset is LOW at a rising clock edge.
- The output holds its previous value between rising clock edges.

## 10. Applications

This small design demonstrates concepts used in synchronous digital systems, including:

- Clocked logic
- Registered outputs
- Synchronous reset
- Enable control
- Functional verification using a testbench

## 11. Conclusion

The project demonstrates the design and simulation of a synchronous three-input AND function using Verilog HDL. The testbench applies different input combinations and reset conditions to verify the expected registered output.

---

**Note:** The filename `program counter.v` contains a module named `counter`; it does not implement a conventional program counter. The module and testbench names are kept as they appear in the uploaded source files.
