class generator;
    transaction tr;//tansaction object handle
    mailbox mbox;//mailbox for communication

    function new(mailbox mbox);
        this.mbox = mbox;
    endfunction

    task run();
        tr = new();
        tr.in1 =  $random();
        tr.in2 = $random();
        tr.sel= $random();
      
      $display("in1=%d, in2=%d,sel=%d", tr.in1, tr.in2, tr.sel);
      mbox.put(tr);
      #10;//wait for a clock cycle
    endtask
endclass