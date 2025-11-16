module sequence_det_tb();

	reg clk,rst,seq;
	wire x,y;
	
	sequence_det DUT (seq,clk,rst,x,y);
	
	initial
	begin
		clk = 1'b0;
		forever #5 clk = ~clk;
	end
	
	task initialisation;
	begin
		rst = 1'b0;
		seq = 1'b0;
	end
	endtask
	task seq_input(input in);
	begin
		@(negedge clk)
			seq = in;
	end
	endtask
	task reset;
	begin
		@(negedge clk)
			rst = 1'b1;
		@(negedge clk)
			rst = 1'b0;
	end
	endtask
	initial
	begin
		initialisation;
		reset;
		seq_input(0);
		seq_input(1);
		seq_input(0);
		seq_input(1);
		seq_input(1);
		seq_input(1);
	end
	initial
		$monitor("present input is %b, output x is %b,output y is %b",seq,x,y);
	initial #100 $finish();
endmodule