interface systolic_if(input logic clk, input logic reset_n, input en);
    import systolic_types::*;
    
    matrix_t matrix_a_in;
    matrix_t matrix_b_in;
    matrix_t matrix_out;
endinterface