/*Overflow detction of sum of two 8-bit signed binary numbers
Platform: HDLBits
Found out that the sum of two postive number or sum of two negative numbers gave an overflow, but sum of a positive and negative number never gave an overflow.
So I check if both the numbers are postive or if both are negative using the sign bit matching (a[7]==b[7]).
Secondly if they match I checked if the sign bit of sum is not equal to the sign bit of the number used for adding a[7]!=s[7]. 

11111111
11111111
11111110 overflow =0

01111111
01111111
11111110 overflow = 1

00000000
00000000
00000000 overflow = 0

10000000
10000000
00000000 overflow = 1*/

module top_module (
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] s,
    output reg overflow
); 
    always@(*)begin
        s=a+b;
        if((a[7]==b[7])&& a[7]!=s[7])
        overflow=1'b1;    	
    else
        overflow=1'b0;
    	end
endmodule
