module addsub #(parameter int n = 9)
(
input logic [n-1:0] A, B,
input logic Addsub,
output logic [n-1:0] result
);


logic c[n:0];

assign c[0] = Addsub;

genvar i;
generate
for (i = 0; i < n; i++)
begin: congtru
FA noiday (.A(A[i]) ,.B(B[i] ^ Addsub) ,.C(c[i]), .S(result[i]), .Cout(c[i+1]));
end
endgenerate
endmodule




module FA
(input logic A,B,C, output logic S,Cout);
always_comb begin
S = A ^ B ^ C;
Cout = A & B | C & (A | B);
end
endmodule
