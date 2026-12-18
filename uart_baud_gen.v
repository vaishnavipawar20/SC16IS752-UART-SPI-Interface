// ============================================================
// uart_baud_gen : 16x baud-rate tick generator (SC16IS752 compatible)
//   baud16 = XTAL1 / (prescaler * divisor)
//   divisor = DLH:DLL, prescaler = 1 (MCR[7]=0) or 4 (MCR[7]=1)
//   50 MHz / (1 * 27) = 1.8519 MHz -> 115741 baud (0.47 % error)
// ============================================================
module uart_baud_gen (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] divisor,     // DLH:DLL
    input  wire        prescale4,   // MCR[7]
    output reg         tick16       // one clk wide pulse, 16x baud
);
    reg  [17:0] cnt = 18'd0;
    wire [17:0] period = prescale4 ? {divisor, 2'b00} : {2'b00, divisor};
 
    always @(posedge clk) begin
        tick16 <= 1'b0;
        if (rst || divisor == 16'd0) begin
            cnt <= 18'd0;                    // divisor 0 = UART disabled
        end else if (cnt >= period - 18'd1) begin
            cnt    <= 18'd0;
            tick16 <= 1'b1;
        end else begin
            cnt <= cnt + 18'd1;
        end
    end
endmodule