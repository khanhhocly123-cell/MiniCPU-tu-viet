module flipflop
(input logic D, input logic Clock, input logic Resetn, output logic Q);


always_ff @(posedge Clock or negedge Resetn)
if (Resetn == 0) Q <= 1'b0;
else Q <= D;

endmodule