//testbench cho Alu: test truong hop va kiem thu

module testbenchalu;
 logic [8:0] A, B;
 logic Addsub;
 logic [8:0] S;

addsub noidaydut (.A(A), .B(B), .Addsub(Addsub), .S(S));


initial begin


A=9'd3; B=9'd60; Addsub = 1'b0; #1
if (S !== 9'd63) $display("sai"); 

A=9'd13; B=9'd3; Addsub = 1'b1; #1
if (S !== 9'd10) $display("sai"); 

A=9'd511; B=9'd1; Addsub = 1'b0; #1
if (S !== 9'd0) $display("sai"); 

A=9'd0; B=9'd1; Addsub = 1'b1; #1
if (S !== 9'd511) $display("sai"); 




$finish;
end

endmodule
