//testbench cho mtlpx: test truong hop va kiem thu

module testbenchmultiplexers;



 logic [8:0] R0,R1,R2,R3,R4,R5,R6,R7,G,Din;
 logic [7:0] Rout;
 logic Dout,Gout;
 logic [8:0] buswires;
 
 
multiplexers noidaydut (.R0(R0),.R1(R1),.R2(R2),.R3(R3),.R4(R4),.R5(R5),.R6(R6)
,.R7(R7),.G(G),.Din(Din),.Rout(Rout),.Dout(Dout),.Gout(Gout),.buswires(buswires));




initial begin
integer k;
for (k=0; k<14; k++) begin
R0 = 101; R1 = 102; R2=103; R3=104; R4=105;
R5=106;R6=107;R7=108;G=109;Din=110;
{Dout,Gout,Rout} = 1<<k; #1
if (k< 10 && buswires !== 101+k) $display("sai");
else  if ( k >= 10 && buswires !== 0) $display("sai");
end
{Dout,Gout,Rout} = 6; #1;
if (buswires !== 0) $display("sai: bat 2 dua");

$display("xong");
$finish;
end

endmodule