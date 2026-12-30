//testbench cho Alu: test truong hop va kiem thu

module testbenchalu;
 logic [8:0] A, B;
 logic AddSub;
 logic [8:0] Result;

addsub noidaydut (.A(A), .B(B), .AddSub(AddSub), .Result(Result));


initial begin

A=9'd3; B=9'd60; AddSub = 1'b0; #1
if (Result !== 9'd63) $display("sai ca 1");

A=9'd13; B=9'd3; AddSub = 1'b1; #1
if (Result !== 9'd10) $display("sai ca 2");

A=9'd511; B=9'd1; AddSub = 1'b0; #1
if (Result !== 9'd0) $display("sai ca 3");

A=9'd0; B=9'd1; AddSub = 1'b1; #1
if (Result !== 9'd511) $display("sai ca 4");

$display("xong");
$finish;
end

endmodule