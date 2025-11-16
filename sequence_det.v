module sequence_det(in,clk,rst,x,y);
	input clk,rst,in;
	output x,y;
	reg [2:0] present_state, next_state;
	
	parameter	s0 = 3'b000, // idle state
				s1 = 3'b001, // detects 1
				s2 = 3'b010, // detects 10
				s3 = 3'b011, // detects 11
				s4 = 3'b100, //detects 101
				s5 = 3'b101; //detects 111
	always@(posedge clk)
	begin
		if (rst==1)
			present_state <= s0;
		else
			present_state <= next_state;
	end
	
	always@(*)
	begin
	next_state = s0;
	case(present_state)
		s0	: if(in)
				next_state = s1;
			  else
				next_state = s0;
		s1	: if(in)
				next_state = s3;
			  else
				next_state = s2;
		s2	: if(in)
				next_state = s4;
			  else
				next_state = s0;
		s3	: if(in)
				next_state = s5;
			  else
				next_state = s2;
		s4	: if(in)
				next_state = s3;
			  else
				next_state = s2;
		s5	: if(in)
				next_state = s5;
			  else
				next_state = s2;
	endcase
	end
	assign x = (present_state==s4);
	assign y = (present_state==s5);
	
endmodule