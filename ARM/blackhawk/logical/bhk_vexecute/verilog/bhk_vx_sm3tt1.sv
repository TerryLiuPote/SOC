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


module bhk_vx_sm3tt1
(


  
  input wire  [127:0]    Vm,
  input wire  [127:96]   Vn,
  input wire  [127:0]    Vd,
  input wire  [1:0]      imm2,
  input wire             sm3tt1a,
  input wire             sm3tt1b,
  input wire  [31:0]      sum_4input, 
  output wire [31:0]      sum_4to2, 
  output wire [31:0]      carry_4to2, 
  output wire [127:0]    Vdout

);







  wire [31:0]                            SS2;
  wire [31:0]                            TT1;
  wire [31:0]                            Wj;
  wire [63:0]                            Wj_mx2;
  wire [31:0]                            carry_3to2;
  wire [31:0]                            eor3;
  wire [31:0]                            majority;
  wire [31:0]                            sum_3to2;

  assign Wj_mx2[63:0] = imm2[1] ? Vm[127:64] : Vm[63:0];
  assign Wj[31:0]     = imm2[0] ? Wj_mx2[63:32] : Wj_mx2[31:0];

  assign SS2[31:0] = Vn[127:96] ^ {Vd[115:96],Vd[127:116]}; 

  assign eor3[31:0]     = Vd[63:32] ^ Vd[127:96] ^ Vd[95:64];
  assign majority[31:0] = (Vd[127:96] & Vd[63:32]) | (Vd[127:96] & Vd[95:64]) | (Vd[63:32] & Vd[95:64]);
  assign TT1[31:0] = ({32{sm3tt1a}} & eor3[31:0]) | 
                     ({32{sm3tt1b}} & majority[31:0]);

  assign sum_3to2[31:0] = (Vd[31:0] ^ SS2[31:0]) ^ Wj[31:0];
  assign carry_3to2[31:0] = {Vd[30:0]  & SS2[30:0] | 
                             Vd[30:0]  & Wj[30:0] | 
                             SS2[30:0] & Wj[30:0], 1'b0};
  assign sum_4to2[31:0] = (sum_3to2[31:0] ^ carry_3to2[31:0]) ^ TT1[31:0];
  assign carry_4to2[31:0] = {sum_3to2[30:0]   & carry_3to2[30:0] | 
                             sum_3to2[30:0]   & TT1[30:0] | 
                             carry_3to2[30:0] & TT1[30:0], 1'b0};


    assign Vdout[31:0]   =  Vd[63:32];
    assign Vdout[63:32]  =  {Vd[86:64], Vd[95:87]}; 
    assign Vdout[95:64]  =  Vd[127:96];
    assign Vdout[127:96] =  sum_4input[31:0];

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
