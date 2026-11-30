// Same Boolean function, different implementation descriptions.
// FPGA: truth-table model. ASIC: structural gate-level model.
// Actual mapping is performed by the target synthesis tool. Neither
// description forces the use of a particular physical resource or cell.
// The FPGA model requires 01_generic_lut.v.
module ch03_fpga_vs_asic (
    input wire a, b, c,
    output wire y_fpga, y_asic
);
    wire ab;
    ch03_generic_lut #(.K(3), .INIT(8'hEA)) lut_inst (
        .addr({a,b,c}), .y(y_fpga)
    );
    and g_and(ab, a, b);
    or  g_or(y_asic, ab, c);
    // An ASIC library could map the expression to a single AO21 cell.
    // FPGA programmability requires configuration storage and selectable
    // routing. ASICs generally avoid much of that overhead for fixed logic.
    // Actual power, timing and area depend on mapping, process and workload.
endmodule
