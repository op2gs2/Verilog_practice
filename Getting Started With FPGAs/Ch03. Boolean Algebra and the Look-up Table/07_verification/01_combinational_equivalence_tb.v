`timescale 1ns/1ps
// Optional learning testbench, not synthesizable hardware.
// Compile together with the design modules referenced below.
// Exhaustive binary checking of small input spaces is a useful introduction
// to equivalence checking, but not a substitute for general formal proofs.
module ch03_combinational_equivalence_tb;
    reg [4:0] inputs;
    reg [3:0] a4, b4, c4;
    reg sel;
    reg [7:0] reduction_data;
    wire [5:0] identities_before, identities_after;
    wire lut_y, expr_y, mux_y, decomposed_y, reference_y;
    wire fpga_y, asic_y, sop_y, kmap_y, table_y, qm_y;
    wire [2:0] weighted_sum;
    wire neuron_y, neuron_logic, neuron_lut;
    wire [3:0] original_sum, shared_sum;
    wire chain_y, tree_y;
    integer i;

    ch03_boolean_algebra identities(inputs[4], inputs[3], inputs[2],
                                    identities_before, identities_after);
    ch03_lut_truth_table truth_lut(inputs[4], inputs[3], inputs[2], lut_y, expr_y);
    ch03_lut_mux_tree mux_tree(8'hEA, inputs[4:2], mux_y);
    ch03_lut_decomposition decomposition(inputs[4], inputs[3], inputs[2],
                                          inputs[1], inputs[0], decomposed_y, reference_y);
    ch03_fpga_vs_asic implementation(inputs[4], inputs[3], inputs[2], fpga_y, asic_y);
    ch03_karnaugh_map kmap(inputs[4], inputs[3], inputs[2], sop_y, kmap_y);
    ch03_quine_mccluskey qm(inputs[4], inputs[3], inputs[2], table_y, qm_y);
    ch03_threshold_neuron neuron(inputs[4], inputs[3], inputs[2],
                                weighted_sum, neuron_y, neuron_logic, neuron_lut);
    ch03_resource_sharing #(.WIDTH(4)) sharing(a4, b4, c4, sel, original_sum, shared_sum);
    ch03_logic_depth_balance balance(reduction_data, chain_y, tree_y);

    initial begin
        inputs = 0;
        a4 = 0; b4 = 0; c4 = 0; sel = 0; reduction_data = 0;
        for (i = 0; i < 32; i = i + 1) begin
            inputs = i[4:0];
            #1; // Wait for combinational simulation updates.
            if ((identities_before !== identities_after) ||
                (lut_y !== expr_y) || (mux_y !== expr_y) ||
                (decomposed_y !== reference_y) || (fpga_y !== asic_y) ||
                (sop_y !== kmap_y) || (table_y !== qm_y) ||
                (qm_y !== kmap_y) || (neuron_y !== neuron_logic) ||
                (neuron_y !== neuron_lut)) begin
                $display("FAIL: Boolean/LUT equivalence at %b", inputs);
                $finish;
            end
        end
        // Exhaust all 4-bit operands and both selector values.
        for (i = 0; i < 8192; i = i + 1) begin
            {sel,a4,b4,c4} = i[12:0];
            #1;
            if (original_sum !== shared_sum) begin
                $display("FAIL: resource sharing at %h", i);
                $finish;
            end
        end
        for (i = 0; i < 256; i = i + 1) begin
            reduction_data = i[7:0];
            #1;
            if (chain_y !== tree_y) begin
                $display("FAIL: reduction balance at %h", i);
                $finish;
            end
        end
        $display("PASS: all binary equivalence checks");
        $finish;
    end
endmodule
