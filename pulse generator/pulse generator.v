
`timescale 1ns/1ps

module pulse_generator #(
    parameter PULSE_DURATION = 3 ,
    parameter PULSE_PERIOD = 8
)
(
    input clk,
    input rst_n,
    output reg pulse_out
);

reg [31:0] count;

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n)
    begin
        count <= 0;
        pulse_out <= 0;
    end
    else
    begin
        if (count == PULSE_PERIOD - 1)
            count <= 0;
        else
            count <= count + 1;

        if (count < PULSE_DURATION)
            pulse_out <= 1;
        else
            pulse_out <= 0;
    end
end

endmodule
