class systolic_driver extends uvm_driver #(matrix_trans);

    `uvm_component_utils(systolic_driver);

    virtual systolic_if vif;

    function new(string name = "driver", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(phase)
        super.build_phase(phase);
        if (!uvm_config_db#(virtual systolic_if)::get(this, "", "systolic_vif", vif))
            `uvm_fatal("DRV", "Could not get vif")
    endfunction

    virtual task run_phase(phase);
        super.run_phase(phase);
        forever begin
            matrix_trans trans_item;
            seq_item_port.get_next_item(trans_item);
            drive_item(trans_item);
            seq_item_port.item_done();
        end
    endtask

    virtual task drive_item(trans_item);
        vif.valid <= 1;
        vif.matrix_a_in <= trans_item.a;
        vif.matrix_b_in <= trans_item.b;
        @(posedge vif.clock)
        while(!vif.ready)begin
            `uvm_info("DRV", "Wait until ready is high", UVM_LOW)
            @(posedge vif.clk);
        end

        vif.valid <= 0;

    endtask

endclass