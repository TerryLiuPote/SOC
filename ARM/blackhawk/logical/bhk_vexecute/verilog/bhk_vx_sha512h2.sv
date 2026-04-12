//-----------------------------------------------------------------------------
// The confidential and proprietary information contained in this file may
// only be used by a person authorised under and to the extent permitted
// by a subsisting licensing agreement from Arm Limited or its affiliates.
//
//            (C) COPYRIGHT 2015-2023 Arm Limited or its affiliates.
//                ALL RIGHTS RESERVED
//
// This entire notice must be reproduced on all copies of this file
// and copies of this file may only be made by a person if such person is
// permitted to do so under the terms of a subsisting license agreement
// from Arm Limited or its affiliates.
//
//            Release Information : BLACKHAWK-MP211-r0p1-00eac0
//
//-----------------------------------------------------------------------------
// SystemVerilog-2017 (IEEE Std 1800-2017)
//-----------------------------------------------------------------------------



`include "bhk_header.sv"


module bhk_vx_sha512h2
(


  
  input wire  [63:0]   Vin1,
  input wire  [63:0]   Vin2,
  input wire  [63:0]   Vin3,
  input wire  [63:0]   Vd,
  input wire  [63:0]    add_3input,
  output wire [63:0]    sum_3to2,
  output wire [63:0]    carry_3to2,

  output wire [63:0]   Vout

);







  wire [63:0]                            majority;
  wire [63:0]                            sigma;
 
    assign sigma[63:0] = {Vin1[27:0], Vin1[63:28]}   
                       ^ {Vin1[33:0], Vin1[63:34]}   
                       ^ {Vin1[38:0], Vin1[63:39]};  

    assign majority[63:0] = (Vin2[63:0] & Vin3[63:0]) ^ 
                            (Vin2[63:0] & Vin1[63:0]) ^ 
                            (Vin3[63:0] & Vin1[63:0]);

  assign sum_3to2[63:0] = Vd[63:0] ^ majority[63:0] ^ sigma[63:0];
  assign carry_3to2[63:0] = {Vd[62:0]    & majority[62:0] |
                             sigma[62:0] & majority[62:0]  |
                             Vd[62:0]    & sigma[62:0], 1'b0};


  assign Vout[63:0] = add_3input[63:0];

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
