VLSI DESIGN INTERNSHIP — TASK 01 Digital Controller: README / Short
Report

1.  Objective Specify the logic of a fictional digital controller using
    the supplied practice-data.csv. The main deliverable is the truth
    table, supported by documented clock/reset assumptions and
    validation.

2.  Input data The supplied CSV contains 16 cases with the fields:
    case_id, reset, enable, input_a, input_b, expected_output. The four
    binary input fields produce 16 possible combinations.

3.  Logic derived from the supplied data The expected output is 1 only
    when reset=0, enable=1, input_a=1, and input_b=1. Boolean
    expression: Y = NOT(reset) AND enable AND input_a AND input_b.

4.  Clock and reset assumptions The CSV does not define clock or reset
    timing. For this implementation, the following assumptions were
    selected:

-   Clock: positive-edge-triggered (posedge clk).
-   Reset: synchronous, active-high.
-   When reset is high at a rising clock edge, output_y is set to 0.
-   Otherwise, output_y is registered as enable AND input_a AND input_b.
    These are implementation assumptions, not requirements stated in the
    CSV.

5.  Implementation and setup The design was written in Verilog as module
    digital_controller. The testbench generates a clock, applies the
    input combinations, and prints the output for each case. The
    simulation was run in EDA Playground using Icarus Verilog.

6.  Validation evidence The following three cases are visible in the
    submitted simulation transcript screenshot. Observed values below
    are transcribed from that screenshot:

Note: The transcript screenshot showed cases 6 through 16, including
cases 8, 9, and 16. Keep the screenshot as validation evidence. If a
complete 16-case validation record is required, save the full transcript
showing cases 1 through 16.

7.  Original-to-output workflow practice-data.csv (original input) ->
    inspect input fields and expected outputs -> derive Boolean
    condition and truth table -> implement digital_controller.v -> run
    testbench in EDA Playground -> capture transcript and waveform
    screenshots -> prepare truth table workbook and this README.

8.  Limitations The assignment data defines expected outputs for the 16
    combinations but does not specify clock frequency, reset timing,
    output latency, or a required simulator. The clock/reset behavior
    documented here is an explicit design choice. The simulation
    evidence should be retained with the submission.

9.  Submission files

-   practice-data.csv
-   digital_controller.sv (or digital_controller.v)
-   testbench.sv
-   VLSI_Task01_Truth_Table.xlsx
-   Simulation_Results.png
-   Simulation_Waveform.png
-   README.txt
