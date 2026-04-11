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


module bhk_vx_sm4
(


  input wire  [31:0]   opa,
  input wire  [31:0]   opb,
  input wire  [31:0]   intval_i,
  output wire [31:0]   sm4e_result,
  output wire [31:0]   sm4ekey_result
);







  wire [31:0]                            intval;
  wire [31:0]                            intval_sbox;
  wire [31:0]                            intval_sbox_sm4e;
  wire [31:0]                            intval_sbox_sm4ekey;

  assign intval[31:0] = intval_i[31:0] ^ opb[31:0];

  bhk_vx_sm4_sbox u_sbox0 (.sboxin (intval[7:0]),   .sboxout(intval_sbox[7:0]));
  bhk_vx_sm4_sbox u_sbox1 (.sboxin (intval[15:8]),  .sboxout(intval_sbox[15:8]));
  bhk_vx_sm4_sbox u_sbox2 (.sboxin (intval[23:16]), .sboxout(intval_sbox[23:16]));
  bhk_vx_sm4_sbox u_sbox3 (.sboxin (intval[31:24]), .sboxout(intval_sbox[31:24]));
 
  assign intval_sbox_sm4e[31:0] = intval_sbox[31:0]
                               ^ {intval_sbox[29:0], intval_sbox[31:30]} 
                               ^ {intval_sbox[21:0], intval_sbox[31:22]}
                               ^ {intval_sbox[13:0], intval_sbox[31:14]} 
                               ^ {intval_sbox[7:0],  intval_sbox[31:8]};

  assign intval_sbox_sm4ekey[31:0] = intval_sbox[31:0]
                                  ^ {intval_sbox[18:0], intval_sbox[31:19]} 
                                  ^ {intval_sbox[8:0],  intval_sbox[31:9]};

  assign sm4ekey_result[31:0] = intval_sbox_sm4ekey[31:0] ^ opa[31:0];

  assign sm4e_result[31:0]    = intval_sbox_sm4e[31:0] ^ opa[31:0];

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
