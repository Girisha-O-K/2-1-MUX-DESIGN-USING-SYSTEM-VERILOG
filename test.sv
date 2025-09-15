`include "environment.sv"
program test(mux_intf vif);
  environment env;
    initial begin
        env = new(vif);
        env.run();
    end
endprogram
