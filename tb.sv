`include "interface.sv"
`include "test.sv"

module testbench;
  mux_intf pif();//instantiate the interface
  test tb(pif);//pass the physical interface to the test
//instantiate the mux design
  mux u_mux (.in1(pif.in1), .in2(pif.in2),.sel(pif.sel),.f(pif.f));
  // Ensure proper instance name

    initial begin
      $dumpfile("mux_21.vcd");
      $dumpvars(0,testbench);
    end
endmodule


