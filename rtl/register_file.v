module register_file (
    input wire clk, rst, write_en_3,
    input wire [4:0] addr_1, addr_2, addr_3,
    input wire [31:0] write_data_3,
    output  [31:0] read_data_1, read_data_2
);

    reg [31:0] register [31:0];
    integer i;

    // Initialize ALL registers to zero
    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            register[i] = 32'h00000000;
        end
    end

    // CRITICAL FIX: Internal bypassing for same-cycle read-after-write
    // If we're writing to a register that's being read, bypass the write data
    assign read_data_1 = (rst == 1'b0) ? 32'd0 : 
                         ((write_en_3 && (addr_1 == addr_3) && (addr_1 != 5'h00)) ? write_data_3 : register[addr_1]);
    
    assign read_data_2 = (rst == 1'b0) ? 32'd0 : 
                         ((write_en_3 && (addr_2 == addr_3) && (addr_2 != 5'h00)) ? write_data_3 : register[addr_2]);

    // Write on positive edge
    always @ (posedge clk) begin
        if (write_en_3 & (addr_3 != 5'h00)) begin
            register[addr_3] <= write_data_3; 
        end    
    end

endmodule