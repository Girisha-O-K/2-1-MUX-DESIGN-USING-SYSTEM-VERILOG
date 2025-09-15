class driver;
    virtual mux_intf vif;//virtual interface vif is pointing to the actual interface 
    mailbox mbox;
    transaction tr; 

    function new(virtual mux_intf vif, mailbox mbox);
        this.vif = vif;//corresponds to the current class property 
        this.mbox = mbox;
    endfunction

    task run();
        forever begin
          mbox.get(tr);//recieve transaction
            vif.in1 = tr.in1;//drive the data from driver to the interface
            vif.in2 = tr.in2;
            vif.sel = tr.sel;
            #5;//small delay
            tr.f = vif.f;//recieve the output
          $display("f = %d", tr.f);//log results
        end
    endtask
endclass
