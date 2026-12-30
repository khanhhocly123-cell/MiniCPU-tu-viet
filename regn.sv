// viết thanh ghi register 9 bit



module regn #(parameter int n = 9)
(
input logic [n-1:0]R, input logic Rin, input logic Clock,
output logic [n-1:0]Q
);

logic [n-1:0] k;

genvar i;
generate
for (i=0;i<n;i++) begin:lapbit
MUX2to1 m (.D({R[i] , Q[i]}), .S(Rin), .F(k[i]));
DFF f (.Clock(Clock) , .D(k[i]), .Q(Q[i]));
end
endgenerate

endmodule

module MUX2to1
(input logic [1:0]D, input logic S, output logic F);

always_comb
case (S)
	1'b0: F = D[0];
	1'b1: F = D[1];
	default: F = D[0];
endcase
endmodule

module DFF
(input logic Clock, input logic D, output logic Q);


always_ff @(posedge Clock)
Q<=D;
endmodule
