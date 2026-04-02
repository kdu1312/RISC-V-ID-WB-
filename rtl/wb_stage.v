module writeback_cycle (
    input wire [1:0] result_src_w,
    input wire [31:0] alu_result_w, read_data_w, pc_plus_4_w,
    output  [31:0] result_w
);
    // Result source MUX
    // 00: ALU result
    // 01: Memory read data
    // 10: PC + 4 (for JAL/JALR)
    mux_3_1 result_mux (
        .a(alu_result_w),
        .b(read_data_w),
        .c(pc_plus_4_w),
        .s(result_src_w),
        .d(result_w)
    );
endmodule

module mux_3_1 (
    input  [31:0] a, b, c,
    input  [1:0] s,
    output  [31:0] d 
);
    // s = 00: select a
    // s = 01: select b
    // s = 10: select c
    assign d = (s == 2'b00) ? a : 
               (s == 2'b01) ? b : 
               (s == 2'b10) ? c : 
               32'h00000000;
endmodule