/*Implementation of a circuit using full adder module
Platform: HDLBits*/

module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
    wire [2:0]c;
    fa m1(x[0],y[0],1'b0,sum[0],c[0]);
    fa m2(x[1],y[1],c[0],sum[1],c[1]);
    fa m3(x[2],y[2],c[1],sum[2],c[2]);
    fa m4(x[3],y[3],c[2],sum[3],sum[4]);
endmodule
module fa(input a, input b, input cin, output s, output c);
    assign s=a^b^cin;
    assign c=a&b|b&cin|cin&a;
endmodule
