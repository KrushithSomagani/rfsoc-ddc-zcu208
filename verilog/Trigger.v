module Trigger_tvalid(
    input wire Clk_in,
    input wire WE_Strobe,
    input wire reset,
    output reg trigger);
      
    always @ (posedge Clk_in or posedge reset) begin
    
    if (reset)
    
        trigger <= 1'b0;
        
    else if (WE_Strobe)
    
        trigger <= 1'b1;
        
    end

 endmodule
