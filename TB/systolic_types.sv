package systolic_types;
    parameter DATA_WIDTH = 8;
    parameter ARRAY_SIZE = 2;
    typedef logic [DATA_WIDTH-1:0] matrix_t [ARRAY_SIZE][ARRAY_SIZE];
endpackage