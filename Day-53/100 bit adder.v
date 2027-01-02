/*To implement 100 bit adder. I used the same method as the 3-bit adder but in order to assign the value for 100 bit loop is used.
Platform: HDLBits*/

module top_module( 
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum );
    wire [99:0]c;
    genvar i;
    generate
        for (i = 0; i <=99; i = i + 1) begin: adder_loop
        if (i==0)
        	fa m1(a[0],b[0],cin,sum[0],c[0]);
        else
        	fa m1(a[i],b[i],c[i-1],sum[i],c[i]);
  end
    endgenerate
    assign cout=c[99];
endmodule
module fa(input x, input y, input cin, output sum, output cout);
    assign sum=x^y^cin;
    assign cout=x&y|y&cin|cin&x;
endmodule
