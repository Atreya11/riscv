`timescale 1ns / 1ps

module risctest;

    reg clk;
    reg reset;

  
    riscfinal DUT (
        .clk(clk),
        .reset(reset)
    );

  
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
      
        #20
        

        #20 reset = 0;  
        #50 $stop;     
    end

endmodule
