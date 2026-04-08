module systolicArray#(
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 32,
    parameter ARRAY_SIZE = 2
)(
    input logic clk,
    input logic reset_n,
    input logic en,
    input logic [DATA_WIDTH-1:0] matrix_a_in [ARRAY_SIZE][ARRAY_SIZE],
    input logic [DATA_WIDTH-1:0] matrix_b_in [ARRAY_SIZE][ARRAY_SIZE],
    output logic [DATA_WIDTH-1:0] matrix_out [ARRAY_SIZE][ARRAY_SIZE]
);

logic [DATA_WIDTH-1:0] x_wire [ARRAY_SIZE+1][ARRAY_SIZE+1];
logic [DATA_WIDTH-1:0] y_wire [ARRAY_SIZE+1][ARRAY_SIZE+1];

logic [DATA_WIDTH-1:0] x_edge [ARRAY_SIZE];
logic [DATA_WIDTH-1:0] y_edge [ARRAY_SIZE];

int count;

generate
    for (genvar i = 0; i < ARRAY_SIZE; i++) begin
        for (genvar j = 0; j < ARRAY_SIZE; j++) begin
            multiplyAccumulate#(
                .DATA_WIDTH(DATA_WIDTH),
                .ACCUM_WIDTH(ACCUM_WIDTH)
            ) 
            multiplyAccumulate_inst(
                .clk(clk),
                .reset_n(reset_n),
                .en(en),
                .x_in(x_wire[i][j]),
                .y_in(y_wire[i][j]),
                .x_out(x_wire[i+1][j]),
                .y_out(y_wire[i][j+1]),
                .accum_out(matrix_out[i][j])
            );
        end
    end
endgenerate

always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
        count <= 0;
        for (int j = 0; j < ARRAY_SIZE; j++) begin
            y_edge[j] <= 0;
            x_edge[j]   <= 0;
        end
    end 
    else if (en) begin
        for (int j = 0; j < ARRAY_SIZE; j++) begin
            if ((count - j >= 0) && (count - j < ARRAY_SIZE)) begin
                y_edge[j] <= matrix_a_in[j][count - j];
                x_edge[j] <= matrix_b_in[count - j][j];
            end else begin
                y_edge[j] <= 0;
                x_edge[j] <= 0;
            end
        end
        count <= count + 1;
    end
end

always_comb begin
    for(int i = 0; i < ARRAY_SIZE; i++) begin
        x_wire[i][0] = x_edge[i];
        y_wire[0][i] = y_edge[i];
    end
end

endmodule