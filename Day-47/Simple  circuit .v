/*Implement a circuit from a given waveform
Platform: HDLBits*/
module top_module ( input x, input y, output z );
    always@(*)begin
        z= ~(x^y);
    end
endmodule
