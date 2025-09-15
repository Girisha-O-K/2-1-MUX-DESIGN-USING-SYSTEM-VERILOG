module mux(in1, in2, sel,f);
input in1,in2,sel;
output f;
    assign f = sel?in1:in2;
endmodule