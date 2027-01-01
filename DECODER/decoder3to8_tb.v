`timescale 1ns/1ps

module decoder3to8_tb;

reg [2:0] A;
wire [7:0] Y;

integer i;

decoder3to8 uut(
    .A(A),
    .Y(Y)
);

initial begin

    $dumpfile("decoder3to8.vcd");
    $dumpvars(0,decoder3to8_tb);

    for(i=0; i<8; i=i+1) begin

        A = i[2:0];

        #10;

        if(Y === (8'b00000001 << A))
            $display("A=%b Y=%b PASS",A,Y);
        else
            $display("A=%b Y=%b FAIL",A,Y);

    end

    $finish;

end

endmodule