module uart_tx (
    input clk,          
    input reset,        // reset to idle state
    input start,        // pulse this high to begin sending
    input [7:0] data,   // the byte you want to send
    output reg tx,      // the serial output wire
    output reg busy     // high while transmitting
);

// Define states
parameter IDLE  = 2'b00;
parameter START = 2'b01;
parameter DATA  = 2'b10;
parameter STOP  = 2'b11;

reg [1:0] state;        // current state
reg [2:0] bit_index;    // tracks which of the 8 bits we're sending
reg [7:0] data_reg;     // stores the data while we send it

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state     <= IDLE; 
        busy      <= 0;
        bit_index <= 0;
    end
    else begin
        case (state)

            IDLE: begin
                tx   <= 1;
                busy <= 0;
                if (start) begin
                    data_reg <= data;   
                    state    <= START;
                end
            end

            START: begin
                tx    <= 0;           /
                busy  <= 1;
                state <= DATA;
                bit_index <= 0;
            end

            DATA: begin
                tx <= data_reg[bit_index];   
                if (bit_index == 7)
                    state <= STOP;
                else
                    bit_index <= bit_index + 1;
            end

            STOP: begin
                tx    <= 1;           
                state <= IDLE;
            end

        endcase
    end
end

endmodule