/*BUILT USING 2 SIMPLE CIRCUITS
Platform: HDLBits*/
module top_module (input x, input y, output z);
    wire z1,z2,z3,z4,y1,y2;
    A m1(.x(x),.y(y),.z(z1));
    B m2(.x(x),.y(y),.z(z2));
    A m3(.x(x),.y(y),.z(z3));
    B m4(.x(x),.y(y),.z(z4));
    assign y1=z1|z2;
    assign y2=z3&z4;
    assign z= y1^y2;
endmodule

module A (
    input x,
    input y,
    output z
);
    assign z = (x ^ y) & x;
endmodule

module B (
    input x,
    input y,
    output z
);
    assign z = ~(x ^ y);
endmodule
