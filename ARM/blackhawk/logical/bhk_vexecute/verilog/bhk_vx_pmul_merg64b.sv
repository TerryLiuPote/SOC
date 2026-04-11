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


module bhk_vx_pmul_merg64b
(


input wire [63:0]    c0,
input wire [63:0]    c1,
input wire [63:0]    c2,

output wire  [127:0] c 
);









  assign c[31:0]   = c0[31:0];
  assign c[63:32]  = c0[63:32] ^ c0[31:0]  ^ c1[31:0]  ^ c2[31:0];
  assign c[95:64]  = c0[63:32] ^ c1[63:32] ^ c2[63:32] ^ c1[31:0];
  assign c[127:96] = c1[63:32];

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
