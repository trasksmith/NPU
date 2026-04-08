class matrix_trans extends uvm_sequence_item;
    import systolic_types::*;

    `uvm_object_utils(matrix_trans);

    rand matrix_t a;    //Input
    rand matrix_t b;    //Input
    rand matrix_t c;    //Result

    function new(string name = "matrix_trans");
        super.new(name);
    endfunction

endclass