/*Module is supposed to implement the function z = (x^y) & x. Implement the module.
Platform: HDLBits*/

module top_module (input x, input y, output z);
    assign z= (x^y) & x;
endmodule
