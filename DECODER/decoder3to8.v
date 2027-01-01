module decoder3to8(
    input [2:0] A,
    output [7:0] Y
);

wire NA2,NA1,NA0;
wire P0,P1,P2,P3;

// NOT gates
not n1(NA2,A[2]);
not n2(NA1,A[1]);
not n3(NA0,A[0]);

// Stage 1
and g1(P0,NA2,NA1);
and g2(P1,NA2,A[1]);
and g3(P2,A[2],NA1);
and g4(P3,A[2],A[1]);

// Stage 2
and g5(Y[0],P0,NA0);
and g6(Y[1],P0,A[0]);

and g7(Y[2],P1,NA0);
and g8(Y[3],P1,A[0]);

and g9(Y[4],P2,NA0);
and g10(Y[5],P2,A[0]);

and g11(Y[6],P3,NA0);
and g12(Y[7],P3,A[0]);

endmodule