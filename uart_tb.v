module uart_tx_tb;

reg clk, reset, start;
reg [7:0] data;
wire tx, busy;

uart_tx uut (
    .clk(clk),
    .reset(reset),
    .start(start),
    .data(data),
    .tx(tx),
    .busy(busy)
);

always #5 clk = ~clk;

initial begin
    
    clk   = 0;
    reset = 1;
    start = 0;
    data  = 8'b0;

    #10 reset = 0;

    // Send the A (ASCII 65 = 01000001)
    #10 data = 8'h41; start = 1;
    #10 start = 0;

    #200;

    $finish;
end

initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0, uart_tx_tb);
end

endmodule