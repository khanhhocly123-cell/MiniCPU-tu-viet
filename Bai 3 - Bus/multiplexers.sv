module bus
(
input logic [8:0] R0,R1,R2,R3,R4,R5,R6,R7,G,Din,
input logic [7:0] Rout,
input logic Dout,Gout,
output logic [8:0] buswires
);

always_comb begin
case ({Dout,Gout,Rout})
10'd0: buswires = 9'd0;
10'd1: buswires = R0;
10'd2: buswires = R1;
10'd4: buswires = R2;
10'd8: buswires = R3;
10'd16: buswires = R4;
10'd32: buswires = R5;
10'd64: buswires = R6;
10'd128: buswires = R7;
10'd256: buswires = G;
10'd512: buswires = Din;
default: buswires = 9'd0;
endcase
end
endmodule
