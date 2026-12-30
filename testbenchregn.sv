//testbench cho thanh ghi: test truong hop va kiem thu

module testbenchregn;
 logic Clock=0, Rin= 0;
 logic[8:0]R;
 logic [8:0]Q;


regn noidaydut (.Clock(Clock) , .Rin(Rin), .R(R), .Q(Q));

always #5 Clock = ~Clock;

initial begin

R=9'd7; Rin = 1;
@(negedge Clock); if (Q !== 9'd7) $display("sai");
R=9'd3; Rin = 0;
@(negedge Clock); if (Q !== 9'd7) $display("sai r");


$finish;
end

endmodule
