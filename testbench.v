//testbench for seq_1101
module testbench;
 // tb signals
 reg in;
 reg clk;
 reg rst_n;
 wire out;
 wire [2:0] state;
 
 // instantiate seq_1101
 seq_1101 dut (
   .out(out),
   .state(state),
   .in(in),
   .clk(clk),
   .rst_n(rst_n)
	);
 
 // apply stimuli
 initial clk = 0;
 always #1 clk = ~clk;
 
 initial begin
	rst_n = 1;
	in=1; @(negedge clk); 
	in=1; @(negedge clk); 
	in=0; @(negedge clk); 
	in=1; @(negedge clk); 
	in=1; @(negedge clk);
	in=0; @(negedge clk);
	in=1; @(negedge clk);
	in=0; @(negedge clk);
 
 end
 
endmodule 
