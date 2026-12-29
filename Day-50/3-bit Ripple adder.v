/*To implement 3-bit ripple carry adder
Platform: HDLBits*/
module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum );
    fa m1(a[0],b[0],cin,sum[0],cout[0]);
    fa m2(a[1],b[1],cout[0],sum[1],cout[1]);
    fa m3(a[2],b[2],cout[1],sum[2],cout[2]);
endmodule
module fa(input x, input y, input cin, output sum, output cout);
    assign sum=x^y^cin;
    assign cout=x&y|y&cin|cin&x;
endmodule
