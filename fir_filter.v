`timescale 1ns / 1ps

(* use_dsp = "yes" *)
module FIR_filter (
    input  wire clk,              
    input  wire rst,                 
    output wire signed [31:0] y_out, 
    output wire signed [15:0] x_out 
);

    parameter CLK_FREQ = 50_000_000;
    parameter SAMPLE_RATE = 200;
    localparam DIV_COUNT = CLK_FREQ / SAMPLE_RATE; // 1,000,000 cycles

    reg [31:0] clk_div_counter = 0;
    reg sample_en = 0;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            clk_div_counter <= 0;
            sample_en <= 0;
        end else begin
            if (clk_div_counter >= DIV_COUNT - 1) begin
                clk_div_counter <= 0;
                sample_en <= 1;  // One pulse every 1,000,000 cycles
            end else begin
                clk_div_counter <= clk_div_counter + 1;
                sample_en <= 0;
            end
        end
    end

   
    wire signed [15:0] ecg_sample;

    ecg_rom rom_inst (
        .clk       (clk),
        .rst       (rst),
        .sample_en (sample_en),
        .ecg_out   (ecg_sample)
    );

    FIR_filter_block fir_inst (
        .clk       (clk),
        .rst       (rst),
        .sample_en (sample_en),
        .x         (ecg_sample),
        .y         (y_out)
    );

    assign x_out = ecg_sample;

endmodule


module FIR_filter_block(
    input  wire               clk,
    input  wire               rst,
    input  wire               sample_en,
    input  wire signed [15:0] x,
    output reg  signed [31:0] y
);


    function signed [15:0] coeff;
        input integer idx;
        begin
            case (idx)
                0  : coeff =  -16'sd1366;
                1  : coeff =  16'sd0;
                2  : coeff = 16'sd2281;
                3  : coeff =  16'sd4837;
                4  : coeff =  16'sd6839;
                5  : coeff =  16'sd7596;
                6  : coeff =  16'sd6816;
                7  : coeff =  16'sd4837;
                8  : coeff = -16'sd2281;
                9  : coeff =  16'sd0;
                10 : coeff =  16'sd1366;
                default: coeff = 16'sd0;
            endcase
        end
    endfunction


    reg signed [31:0] mult [0:10];

   
    reg signed [31:0] acc  [0:10];

  
    always @(posedge clk) begin
        if (rst) begin
            mult[0]  <= 0;  mult[1]  <= 0;  mult[2]  <= 0;
            mult[3]  <= 0;  mult[4]  <= 0;  mult[5]  <= 0;
            mult[6]  <= 0;  mult[7]  <= 0;  mult[8]  <= 0;
            mult[9]  <= 0;  mult[10] <= 0;
        end else if(sample_en) begin
            mult[0]  <= x * coeff(0);
            mult[1]  <= x * coeff(1);
            mult[2]  <= x * coeff(2);
            mult[3]  <= x * coeff(3);
            mult[4]  <= x * coeff(4);
            mult[5]  <= x * coeff(5);
            mult[6]  <= x * coeff(6);
            mult[7]  <= x * coeff(7);
            mult[8]  <= x * coeff(8);
            mult[9]  <= x * coeff(9);
            mult[10] <= x * coeff(10);
        end
    end
    

    
    
   
    always @(posedge clk) begin
        if (rst) begin
            acc[10] <= 0;
            acc[9]  <= 0;
            acc[8]  <= 0;
            acc[7]  <= 0;
            acc[6]  <= 0;
            acc[5]  <= 0;
            acc[4]  <= 0;
            acc[3]  <= 0;
            acc[2]  <= 0;
            acc[1]  <= 0;
            acc[0]  <= 0;
        end else if(sample_en) begin
            acc[10] <= mult[10];
            acc[9]  <= mult[9]  + acc[10];
            acc[8]  <= mult[8]  + acc[9];
            acc[7]  <= mult[7]  + acc[8];
            acc[6]  <= mult[6]  + acc[7];
            acc[5]  <= mult[5]  + acc[6];
            acc[4]  <= mult[4]  + acc[5];
            acc[3]  <= mult[3]  + acc[4];
            acc[2]  <= mult[2]  + acc[3];
            acc[1]  <= mult[1]  + acc[2];
            acc[0]  <= mult[0]  + acc[1];
        end
    end


   
    always @(posedge clk) begin
        if (rst)
            y <= 0;
        else
            y <= acc[0];
    end

endmodule

module ecg_rom (
    input  wire clk,
    input  wire rst,
    input  wire sample_en,
    output reg signed [15:0] ecg_out
);

    reg [10:0] addr;

    (* ram_style = "block" *)
    reg signed [15:0] rom [0:1500];

    initial begin
        $readmemh("ecg_samples.hex", rom);
    end

    always @(posedge clk) begin
        if (rst) begin
            addr <= 0;
            ecg_out <= 0;
        end else if (sample_en) begin
            ecg_out <= rom[addr];
            if (addr < 1500)
                addr <= addr + 1;
            else
                addr <= 0;
        end
    end

endmodule
