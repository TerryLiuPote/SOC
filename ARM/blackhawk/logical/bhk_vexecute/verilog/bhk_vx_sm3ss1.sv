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


module bhk_vx_sm3ss1
(


  
  input wire  [127:96]    Vm,
  input wire  [127:96]    Vn,
  input wire  [127:96]    Va,
  input wire  [31:0]      sum_3input, 
  output wire [31:0]      sum_3to2, 
  output wire [31:0]      carry_3to2, 
  output wire [127:0]     Vdout

);







  wire [31:0]                            rol7;
  wire [31:0]                            rol12;
    assign rol12[31:0] = {Vn[115:96], Vn[127:116]}; 

  assign sum_3to2[31:0] = (Va[127:96] ^ Vm[127:96]) ^ rol12[31:0];
  assign carry_3to2[31:0] = {Va[126:96] & Vm[126:96] | 
                             Va[126:96] & rol12[30:0] | 
                             Vm[126:96] & rol12[30:0], 1'b0};


    assign rol7[31:0] = {sum_3input[24:0], sum_3input[31:25]};
    assign Vdout[127:0] = {rol7[31:0],96'b0};

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
