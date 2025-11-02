
module two_bit(A0,A1,B0,B1,S0,S1,S2,C2);
    
       input A0,A1,B1,B0;
       output S0,S1,S2,C2;
       
       wire C1;
       
       assign S0 = A0&B0;
       assign S1 = (A0&B1)^(A1&B0);
       assign C1 = (A0&B1)&(A1&B0);
       assign S2 = C1^(A1&B1);
       assign C2 = C1&(A1&B1);
        

endmodule
