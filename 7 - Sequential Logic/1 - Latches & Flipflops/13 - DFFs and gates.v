module top_module (
    input clk,
    input x,
    output z
); 
    wire D1;
    wire Q1;
    wire D2;
    wire Q2;
    wire Q2_bar;
    wire D3;
    wire Q3;
    wire Q3_bar;
    
    assign D1 = x ^ Q1;
    assign D2 = x & Q2_bar;
    assign D3 = x | Q3_bar;
       
    D_FF dff1(.clk(clk), .d(D1), .q(Q1), .q_bar());
    D_FF dff2(.clk(clk), .d(D2), .q(Q2), .q_bar(Q2_bar));
    D_FF dff3(.clk(clk), .d(D3), .q(Q3), .q_bar(Q3_bar));
        
    assign z = ~(Q1 | Q2 | Q3);
endmodule

module D_FF (
    input clk,
    input d,
    output reg q,
    output q_bar);
    
    initial begin
       q <= 0; 
    end
    
    always@(posedge clk) begin
       q <= d;
       
    end
    assign q_bar = ~q;
    
endmodule