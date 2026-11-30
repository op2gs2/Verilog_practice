# Chapter 3 — Boolean Algebra and the Look-up Table

Learning examples for *Getting Started with FPGAs*, with extensions from the related study discussion. All HDL uses Verilog-2001, not SystemVerilog. All comments and documentation are in English. The package is a study archive, not a production IP or automated build project.

## Contents and reading order

| Directory | Examples | Main concepts |
| --- | --- | --- |
| 01_boolean_logic | Basic gates; Boolean identities | Multi-input gates, complex logic cells, absorption, complement, De Morgan, factoring |
| 02_lut | Generic LUT; MUX tree; decomposition; FPGA vs. ASIC | Truth-table indexing, INIT bits, programmable logic, structural gates, technology mapping |
| 03_logic_minimization | K-map; Quine–McCluskey; approximate logic | Minterms, prime implicants, exact vs. approximate optimization |
| 04_neural_network_hardware | MAC and ReLU; threshold neuron | Signed arithmetic, deterministic inference, conversion of a small neuron to Boolean logic |
| 05_ai_for_eda | Resource sharing; balanced logic tree | Example RTL rewrite candidates, design-space exploration, equivalence and PPA trade-offs |
| 06_application_layer_security | Stream pattern matcher; HTTP policy checker | Ordered plaintext stream inspection and metadata-based request validation |
| 07_verification | Optional combinational testbench | Exhaustive binary checks for small combinational examples |

## Key distinctions

- A K-input, single-output LUT represents a Boolean function of K inputs using 2^K truth-table bits. Physical FPGA LUT resources and mathematical truth tables are related but not identical concepts.
- Standard-cell ASICs and FPGA LUT fabric can implement the same function. Their physical area, power and timing depend on mapping, device/process and workload. None of these files claims measured PPA.
- Quine–McCluskey is an exact tabulation and cover-selection method, not a statistical learning algorithm. The file contains a worked example and its RTL result, not a general minimization program.
- AI on hardware implements a model on a device. AI for EDA uses an external model to propose or select hardware optimizations. The EDA examples illustrate possible rewrites, not an AI training or inference system. A candidate must be checked for functional equivalence and assessed with a target synthesis flow.
- The security examples illustrate defensive building blocks. A complete WAF or inline IPS requires authorized TLS termination where relevant, transport reassembly, protocol parsing and normalization, buffering, flow handling, safe forwarding and availability testing. These examples do not provide such a system.

## Dependencies and verification

`02_lut/03_lut_decomposition.v` and `02_lut/04_fpga_vs_asic.v` require `02_lut/01_generic_lut.v`. The optional testbench uses the design modules named in its source. No execution scripts are included.

Binary truth-table constants and selected mathematical equivalences were independently checked in Python during preparation. No HDL compiler or simulator was available in the preparation environment, so HDL compilation, testbench execution, synthesis and physical resource usage remain unverified. All examples are written for educational review.
