module multiplyAccumulate#(
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 32
)(
    input logic clk,
    input logic reset_n,
    input logic en,
    input logic [DATA_WIDTH-1:0] x_in,
    input logic [DATA_WIDTH-1:0] y_in,
    output logic [DATA_WIDTH-1:0] x_out,
    output logic [DATA_WIDTH-1:0] y_out,
    output logic [ACCUM_WIDTH-1:0] accum_out
);

always_ff@(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
        x_out <= 0;
        y_out <= 0;
        accum_out <= 0;
    end 
    else if(en)begin
        x_out <= x_in;
        y_out <= y_in;
        accum_out <= accum_out + x_in * y_in;
    end
    else begin
        x_out <= x_out;
        y_out <= y_out;
        accum_out <= accum_out;
    end
end

endmodule