`timescale 1ns/1ps

module mux_2to1_tb;

reg A;
reg B;
reg Sel;

wire Y;

// Instantiate the MUX
mux_2to1 uut (
    .A(A),
    .B(B),
    .Sel(Sel),
    .Y(Y)
);

initial begin
    $dumpfile("mux_2to1.vcd");
    $dumpvars(0, mux_2to1_tb);

    $monitor("Time=%0t A=%b B=%b Sel=%b Y=%b",
              $time, A, B, Sel, Y);

    A = 0; B = 0; Sel = 0; #10;
    A = 0; B = 1; Sel = 0; #10;
    A = 1; B = 0; Sel = 0; #10;
    A = 1; B = 1; Sel = 0; #10;

    A = 0; B = 0; Sel = 1; #10;
    A = 0; B = 1; Sel = 1; #10;
    A = 1; B = 0; Sel = 1; #10;
    A = 1; B = 1; Sel = 1; #10;

    $finish;
end

endmodule