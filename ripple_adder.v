
module ripple_add(A0,A1,A2,A3,B0,B1,B2,B3,S0,S1,S2,S3,C);

    input A0,A1,A2,A3,B0,B1,B2,B3;
    output S0,S1,S2,S3,C;
    wire [3:0] cout;
    assign S0=A0^B0;
    assign cout[0] = A0&B0;
    assign S1=A1^B1^cout[0];
    assign cout[1] = A1&B1 | (A1^B1)&cout[0] ;
    assign S2=A2^B2^cout[1];
    assign cout[2] = A2&B2 | (A2^B2)&cout[1];
    assign S3=A3^B3^cout[2];
    assign C = A3&B3 | (A3^B3)&cout[2];
  
endmodule
