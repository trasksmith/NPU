class systolic_monitor extends uvm_monitor;
    `uvm_component_info(systolic_monitor);

    function new(string name = "systolic_monitor", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual systolic_if vif;

    uvm_analysis_port#(trans_item) systolic_monitor_port;

    virtual function void build_phase(phase)
        super.build_phase(phase);
        if(!uvm_config_db#(virtual systolic_if)::get(this, "", "vif", vif))
            `uvm_fatal("MON", "Could not get vif");
        systolic_monitor_port = new ("systolic_monitor_port", this);
    endfunction

    virtual task run_phase(phase);
        super.run_phase(phase);
        forever begin
            @(posedge clock)
            if()
        end
    endtask
endclass