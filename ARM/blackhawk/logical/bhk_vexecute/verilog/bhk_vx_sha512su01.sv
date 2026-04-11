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


module bhk_vx_sha512su01
(


  input wire            sha512su0_i,
  input wire            sha512su1_i,

  input wire [127:0]    x,
  input wire [127:0]    y,
  input wire [127:0]    w,

  input wire  [127:0]    din,
  output wire [127:0]    sum,
  output wire [127:0]    carry,

  output wire [127:0]   d 
);







  wire [127:0]                           addend1;
  wire [127:0]                           addend2;
  wire [63:0]                            dhigh;
  wire [63:0]                            dlow;
  wire [127:0]                           sig;
  wire [127:0]                           xor_in1;
  wire [127:0]                           xor_in2;
  wire [127:0]                           xor_in3;


assign addend1[127:0] = {128{sha512su0_i}} & y[127:0] |
                        {128{sha512su1_i}} & w[127:0];
assign addend2[127:0] = {128{sha512su1_i}} & x[127:0];
assign xor_in1[127:0] = {128{sha512su0_i}} & {x[0], x[63:1], y[64], y[127:65]} |          
                        {128{sha512su1_i}} & {y[82:64], y[127:83], y[18:0], y[63:19]};    
assign xor_in2[127:0] = {128{sha512su0_i}} & {x[7:0], x[63:8], y[71:64], y[127:72]} |     
                        {128{sha512su1_i}} & {y[124:64], y[127:125], y[60:0], y[63:61]};  
assign xor_in3[127:0] = {128{sha512su0_i}} & {{7{1'b0}}, x[63:7], {7{1'b0}}, y[127:71]} | 
                        {128{sha512su1_i}} & {{6{1'b0}}, y[127:70], {6{1'b0}}, y[63:6]};  

assign sig[127:0] = xor_in1[127:0] ^ xor_in2[127:0] ^ xor_in3[127:0];

assign sum[127:0] = (addend1[127:0] ^ addend2[127:0]) ^ sig[127:0];
assign carry[127:64] = {addend1[126:64] & addend2[126:64] | 
                       addend1[126:64] & sig[126:64]      | 
                       addend2[126:64] & sig[126:64]      , 1'b0};
assign carry[63:0]  = {addend1[62:0] & addend2[62:0]  | 
                       addend1[62:0] & sig[62:0]      | 
                       addend2[62:0] & sig[62:0]      , 1'b0};

assign dhigh[63:0] = din[127:64];
assign dlow[63:0]  = din[63:0];

assign d[127:0] = {dhigh[63:0], dlow[63:0]};

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
