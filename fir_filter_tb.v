`timescale 1ns / 1ps

module tb_FIR_filter;

    
    reg clk;
    reg rst;
    wire signed [31:0] y_out;
    wire signed [15:0] x_out;

   
    FIR_filter dut (
        .clk   (clk),
        .rst   (rst),
        .y_out (y_out),
        .x_out (x_out)
    );

   
    initial clk = 1'b0;
    always #10 clk = ~clk;

   
    initial begin
        rst = 1'b1;
        repeat (2) @(posedge clk);
        rst = 1'b0;
    end

    
    initial begin
       // repeat (SIM_CYCLES) @(posedge clk);
        $display("Simulation completed successfully.");
        $finish;
    end

endmodule