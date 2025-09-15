`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"

class environment;
    generator gen;//generator object handle
    driver drv;//driver object handle
    mailbox mbox;//mailbox for communication
    virtual mux_intf vif;//virtual interface

    function new(virtual mux_intf vif);
        this.vif = vif;
        mbox = new();
        gen = new(mbox);
        drv = new(vif, mbox);
    endfunction

  task run();//runs the all tasks parallel 
        fork
            gen.run();
            drv.run();
        join
    endtask
endclass
