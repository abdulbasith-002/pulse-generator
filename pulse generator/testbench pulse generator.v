`timescale 1ns/1ps


module tb_pulse_generator;

reg clk;
reg rst_n;

wire pulse1;
wire pulse2;
wire pulse3;

// First test
pulse_generator #(
.PULSE_DURATION(3),
.PULSE_PERIOD(8)
)
DUT1 (
.clk(clk),
.rst_n(rst_n),
.pulse_out(pulse1)
);

// Second test
pulse_generator #(
.PULSE_DURATION(5),
.PULSE_PERIOD(12)
)
DUT2 (
.clk(clk),
.rst_n(rst_n),
.pulse_out(pulse2)
);

// Third test
pulse_generator #(
.PULSE_DURATION(5),
.PULSE_PERIOD(10)
)
DUT3 (
.clk(clk),
.rst_n(rst_n),
.pulse_out(pulse3)
);

// Clock generation
initial clk = 0;

always #5 clk = ~clk;

// Reset generation
initial
begin
rst_n = 0;
#20 rst_n = 1;

#300 $finish;
end

endmodule
