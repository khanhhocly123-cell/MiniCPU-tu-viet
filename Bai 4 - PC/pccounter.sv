module pc_counter
(
input logic Clock, Resetn, Incr, Load, 
input logic [8:0] D,
output logic [8:0] Q

);

always_ff@(posedge Clock or negedge Resetn)
if (Resetn == 0) Q<=0;
else if ({Load, Incr} ==2'b00) Q<= Q;
else if ({Load, Incr} ==2'b01) Q<= Q+1;
else if ({Load, Incr} ==2'b10) Q<= D;
else if ({Load, Incr} ==2'b11) Q<= D;
endmodule

